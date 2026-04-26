use ql_ban_hang;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL CHECK (stock >= 0)
);
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(12,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);
-- them khach hang
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van An', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi Binh', '0902222222', 'Hai Phong', 'Normal'),
('Le Hoang Nam', '0903333333', 'Da Nang', 'VIP'),
('Pham Thu Ha', '0904444444', 'Hue', 'Normal'),
('Vo Quoc Huy', '0905555555', 'Can Tho', 'Normal'),
('Do Minh Chau', '0906666666', 'Nha Trang', 'Normal'),
('Bui Thanh Tam', '0907777777', 'Vung Tau', 'Normal');

-- them san pham
INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 18000000, 10),
('iPhone 15', 'Electronics', 25000000, 15),
('Tai nghe Bluetooth', 'Electronics', 1200000, 25),
('Ao thun nam', 'Fashion', 250000, 50),
('Quan jean nu', 'Fashion', 450000, 40),
('Giay sneaker', 'Fashion', 1200000, 30),
('Den ban hoc', 'Home', 350000, 20),
('Noi chien khong dau', 'Home', 2200000, 12),
('May xay sinh to', 'Home', 950000, 18),
('Ban phim co', 'Electronics', 1500000, 0);

-- them dơn dang
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-03', 'completed'),
(3, '2026-04-05', 'cancelled'),
(1, '2026-04-08', 'completed'),
(5, '2026-04-10', 'completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 18000000),
(1, 4, 2, 500000),
(1, 7, 1, 350000),
(2, 2, 1, 25000000),
(2, 3, 2, 2400000),
(3, 5, 1, 450000),
(3, 6, 1, 1200000),
(4, 8, 1, 2200000),
(4, 9, 2, 1900000),
(4, 4, 3, 750000),
(5, 1, 2, 36000000),
(5, 6, 1, 1200000); 

-- update sản phầm id = 1 
UPDATE products
SET stock = stock - 5
WHERE id = 1;

-- Bài 2 
-- lấy sản phẩm 
SELECT id, product_name, category, price, stock
FROM products
WHERE category = 'Nước giải khát'
	AND price BETWEEN 10000 AND 50000
	AND stock > 0;
    
-- lấy khách hàng họ Nguyễn hoặc ở Hà Nội
SELECT *
FROM customers
WHERE full_name LIKE 'Nguyễn%' OR address = 'Hà Nội';

-- Lấy danh sách tổng quan đơn hàng
SELECT o.id 'Mã đơn hàng',
       o.order_date 'Ngày đặt',
       o.status 'Trạng thái',
       c.full_name 'Tên khách hàng'
FROM orders o
JOIN customers c 
ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- Lấy chi tiết hóa đơn
SELECT c.full_name 'Tên khách hàng',
       o.order_date 'Ngày đặt',
       p.product_name 'Tên sản phẩm',
       od.quantity 'Số lượng mua',
       (od.total_price / od.quantity) 'Đơn giá 1 sản phẩm'
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id
WHERE o.id = ?; -- Lấy khách hàng cụ thể nếu muốn

-- Lấy khách hàng chưa từng mua hàng
SELECT c.*
FROM customers c
LEFT JOIN orders o 
ON c.id = o.customer_id
WHERE o.id IS NULL;