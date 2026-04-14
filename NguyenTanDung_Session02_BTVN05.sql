use homework;

-- CÁC KỊCH BẢN RỦI RO
-- 1. Số tiền âm hoặc bằng 0
-- User cố tình gửi request: nạp -100.000 hoặc giao dịch 0
-- 2. 1 user có nhiều ví
-- Do bug hoặc race condition tạo nhiều record wallet cho 1 user
-- 3. Giao dịch không có trạng thái hợp lệ
-- status = "doneeee" hoặc "abc"
-- 4. Số dư âm
-- Withdraw > balance
-- 5. Transaction không gắn với ví hợp lệ
-- wallet_id không tồn tại
-- 6. Loại giao dịch không hợp lệ
-- type = "hack_money" - Phải giới hạn enum: deposit / withdraw / payment



CREATE TABLE users2 (
    user_id INT PRIMARY KEY
);

CREATE TABLE wallets (
    wallet_id INT PRIMARY KEY AUTO_INCREMENT,
    
    user_id INT NOT NULL UNIQUE,
    
    balance DECIMAL(19,4) NOT NULL DEFAULT 0,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_wallet_user
        FOREIGN KEY (user_id) REFERENCES users2(user_id),

    CONSTRAINT chk_wallet_balance
        CHECK (balance >= 0)
);

CREATE TABLE wallet_transactions (
    wallet_transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    
    wallet_id INT NOT NULL,
    
    `type` VARCHAR(20) NOT NULL,
    
    amount DECIMAL(19,4) NOT NULL,
    
    `status` VARCHAR(20) NOT NULL DEFAULT 'pending',
    
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_tx_wallet
        FOREIGN KEY (wallet_id) REFERENCES wallets(wallet_id),

    CONSTRAINT chk_tx_type
        CHECK (`type` IN ('deposit', 'withdraw', 'payment')),

    CONSTRAINT chk_tx_amount
        CHECK (amount > 0),

    CONSTRAINT chk_tx_status
        CHECK (`status` IN ('pending', 'success', 'failed')),

    INDEX idx_wallet_id (wallet_id)
);