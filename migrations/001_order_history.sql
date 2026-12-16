-- RD-6: Migrate order history database (demo migration for ReleaseGuard).
-- Moves order history into a partitioned table. Not for production use.
CREATE TABLE order_history_v2 (
  order_id    BIGINT       NOT NULL,
  customer_id BIGINT       NOT NULL,
  status      VARCHAR(32)  NOT NULL,
  created_at  TIMESTAMP    NOT NULL,
  PRIMARY KEY (order_id, created_at)
);

INSERT INTO order_history_v2 (order_id, customer_id, status, created_at)
SELECT order_id, customer_id, status, created_at FROM order_history;
