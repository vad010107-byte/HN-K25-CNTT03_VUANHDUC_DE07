-- Phần 1
create database Hackathon;
USE Hackathon;
create table Customers ( 
    customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);
create table Brands (
    brand_id VARCHAR(5) PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL UNIQUE
);
create table Products (
    product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    brand_id VARCHAR(5) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id)
);
create table  Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(5) NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers VALUES
('C01','Nguyễn Văn An','an.nv@gmail.com','0911111111'),
('C02','Nguyễn Thị Mai','mai.nt@gmail.com','0922222222'),
('C03','Trần Quang Hải','hai.tq@gmail.com','0933333333'),
('C04','Phạm Bảo Ngọc','ngoc.pb@gmail.com','0944444444'),
('C05','Vũ Đức Đam','dam.vd@gmail.com','0955555555');
INSERT INTO Brands VALUES
('B01','Apple'),
('B02','Samsung'),
('B03','Sony'),
('B04','Dell');
INSERT INTO Products VALUES
('P01','iPhone 15 Pro Max','B01',30000000,10),
('P02','MacBook Pro M3','B01',45000000,5),
('P03','Galaxy S24 Ultra','B02',25000000,20),
('P04','PlayStation 5','B03',15000000,8),
('P05','Dell XPS 15','B04',35000000,15);
INSERT INTO Orders (order_id, customer_id, product_id, status, order_date) VALUES
(1,'C01','P01','Pending','2025-10-01'),
(2,'C02','P03','Completed','2025-10-02'),
(3,'C01','P02','Completed','2025-10-03'),
(4,'C04','P05','Cancelled','2025-10-04'),
(5,'C05','P01','Pending','2025-10-05');
-- Phần 2
UPDATE Products
SET stock = stock + 10,
    price = price * 1.05
WHERE product_name = 'Dell XPS 15';
UPDATE Customers
SET phone = '0999999999'
WHERE customer_id = 'C03';
DELETE FROM Orders
WHERE status = 'Completed'
AND order_date < '2025-10-03';
-- PHẦN 3
SELECT product_id, product_name, price
FROM Products
WHERE price BETWEEN 15000000 AND 30000000
AND stock > 0;
SELECT full_name, email
FROM Customers
WHERE full_name LIKE 'Nguyễn%';
SELECT order_id, customer_id, order_date
FROM Orders
ORDER BY order_date DESC;
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 3;
SELECT  product_name,stock
FROM Products
LIMIT 2	;




