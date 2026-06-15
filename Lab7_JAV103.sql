CREATE DATABASE Lab7DB;
GO

USE Lab7DB;
GO

CREATE TABLE Users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    fullname NVARCHAR(100) NOT NULL,
    admin BIT NOT NULL DEFAULT 0
);
GO

INSERT INTO Users (username, password, fullname, admin) VALUES 
('admin', '123', N'Quản trị viên', 1),
('user', '123', N'Nguyễn Văn A', 0),
('test', '123', N'Trần Thị B', 0);
GO

CREATE PROCEDURE sp_AuthenticateUser
    @username NVARCHAR(50),
    @password NVARCHAR(255)
AS
BEGIN
    SELECT id, username, fullname, admin 
    FROM Users 
    WHERE username = @username AND password = @password;
END;
GO

CREATE TABLE AccessLog (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50),
    uri NVARCHAR(255),
    ip NVARCHAR(50),
    access_time DATETIME DEFAULT GETDATE()
);
GO

CREATE PROCEDURE sp_LogAccess
    @username NVARCHAR(50),
    @uri NVARCHAR(255),
    @ip NVARCHAR(50)
AS
BEGIN
    INSERT INTO AccessLog (username, uri, ip) VALUES (@username, @uri, @ip);
END;
GO