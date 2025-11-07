-- Database: `pulseplates_db`
CREATE DATABASE IF NOT EXISTS `pulseplates_db`;
USE `pulseplates_db`;

-- Table: tbl_booking
CREATE TABLE `tbl_booking` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `booking_id` INT(11) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `emailid` VARCHAR(255) NOT NULL,
  `mobile` VARCHAR(10) NOT NULL,
  `booking_date` DATE NOT NULL,
  `booking_time` TIME NOT NULL,
  `adults` SMALLINT(6) NOT NULL,
  `childrens` SMALLINT(6) NOT NULL,
  `booking_status` TINYINT(4) NOT NULL DEFAULT '0' COMMENT '0=New Booking; 1=Confirmed; 2=Rejected;',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Table: tbl_booking_status
CREATE TABLE `tbl_booking_status` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `booking_id` INT(11) NOT NULL,
  `table_no` VARCHAR(255) NOT NULL,
  `booking_status` VARCHAR(255) NOT NULL COMMENT '1=Confirmed; 2=Rejected;',
  `remarks` TEXT NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Table: tbl_contact
CREATE TABLE `tbl_contact` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `subject` VARCHAR(255) NOT NULL,
  `message` TEXT NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Table: tbl_table
CREATE TABLE `tbl_table` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `table_no` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Table: users
CREATE TABLE `users` (
  `id` INT(21) NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(21) NOT NULL,
  `firstName` VARCHAR(21) NOT NULL,
  `lastName` VARCHAR(21) NOT NULL,
  `email` VARCHAR(35) NOT NULL,
  `phone` BIGINT(20) NOT NULL,
  `userType` ENUM('0','1') NOT NULL DEFAULT '0' COMMENT '0=user, 1=admin',
  `password` VARCHAR(255) NOT NULL,
  `joinDate` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert default admin user
INSERT INTO `users` (`id`, `username`, `firstName`, `lastName`, `email`, `phone`, `userType`, `password`, `joinDate`) VALUES
(1, 'admin', 'admin', 'admin', 'admin@gmail.com', 9990105028, '1', 'group8', '2024-02-20 11:40:58');
