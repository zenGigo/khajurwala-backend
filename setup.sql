-- KHAJUR WALA — D1 schema (free tier)
CREATE TABLE IF NOT EXISTS site_content (key TEXT PRIMARY KEY, value TEXT NOT NULL DEFAULT '');
CREATE TABLE IF NOT EXISTS items (
  id TEXT PRIMARY KEY, category TEXT NOT NULL, title TEXT NOT NULL,
  subtitle TEXT NOT NULL DEFAULT '', description TEXT NOT NULL DEFAULT '',
  image_url TEXT NOT NULL DEFAULT '', link TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0);
CREATE TABLE IF NOT EXISTS messages (
  id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL,
  phone TEXT NOT NULL DEFAULT '', email TEXT NOT NULL DEFAULT '',
  message TEXT NOT NULL, created_at TEXT NOT NULL DEFAULT (datetime('now')));

-- KHAJUR WALA — seed: settings + 12 products + 3 combos (price jaan-boojh kar khaali/default, Admin se asli price dalega)
INSERT OR IGNORE INTO site_content (key, value) VALUES ('shop_name', 'KHAJUR WALA');
INSERT OR IGNORE INTO site_content (key, value) VALUES ('tagline', 'Fresh • Soft • Best Quality');
INSERT OR IGNORE INTO site_content (key, value) VALUES ('whatsapp', '7549666780');
INSERT OR IGNORE INTO site_content (key, value) VALUES ('phone', '');
INSERT OR IGNORE INTO site_content (key, value) VALUES ('address', '');
INSERT OR IGNORE INTO site_content (key, value) VALUES ('about_text', '');
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('ajwa', 'product', 'Ajwa Khajur', 'Price WhatsApp par puchein', 'Kaala, soft aur premium — sabse khaas khajur.', 'images/ajwa.jpg', '', 1);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('medjool', 'product', 'Medjool Khajur', 'Price WhatsApp par puchein', 'Bada, naram aur meetha — king size khajur.', 'images/medjool.jpg', '', 2);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('safawi', 'product', 'Safawi Khajur', 'Price WhatsApp par puchein', 'Gehra kaala, soft aur bharpur swaad.', 'images/safawi.jpg', '', 3);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('mabroom', 'product', 'Mabroom Khajur', 'Price WhatsApp par puchein', 'Lamba, chewy aur halka meetha.', 'images/mabroom.jpg', '', 4);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('sukkari', 'product', 'Sukkari Khajur', 'Price WhatsApp par puchein', 'Sunehra, crunchy-meetha aur soft andar se.', 'images/sukkari.jpg', '', 5);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('kimia', 'product', 'Kimia Khajur', 'Price WhatsApp par puchein', 'Soft, ras-bhara aur roz khane ke liye best.', 'images/kimia.jpg', '', 6);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('anbara', 'product', 'Anbara Khajur', 'Price WhatsApp par puchein', 'Bada size, soft aur premium quality.', 'images/anbara.jpg', '', 7);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('zahidi', 'product', 'Zahidi Khajur', 'Price WhatsApp par puchein', 'Halka sunehra, halki mithaas wala.', 'images/zahidi.jpg', '', 8);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('deglet-noor', 'product', 'Deglet Noor Khajur', 'Price WhatsApp par puchein', 'Halka sunehra, soft aur saaf swaad.', 'images/deglet-noor.jpg', '', 9);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('khudri', 'product', 'Khudri Khajur', 'Price WhatsApp par puchein', 'Brown, medium soft aur roz ke liye sahi.', 'images/khudri.jpg', '', 10);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('safri', 'product', 'Safri Khajur', 'Price WhatsApp par puchein', 'Gehra brown, soft aur meetha.', 'images/safri.jpg', '', 11);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('barhi', 'product', 'Barhi Khajur', 'Price WhatsApp par puchein', 'Peela-sunehra, naram aur caramel jaisa meetha.', 'images/barhi.jpg', '', 12);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('family-combo', 'combo', 'Family Combo Pack', 'Price WhatsApp par puchein', 'Ghar bhar ke liye mix khajur ka combo pack.', 'images/combo-family.jpg', '', 1);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('premium-combo', 'combo', 'Premium Combo Pack', 'Price WhatsApp par puchein', 'Ajwa, Medjool jaise premium khajur ek saath.', 'images/combo-premium.jpg', '', 2);
INSERT OR IGNORE INTO items (id, category, title, subtitle, description, image_url, link, sort_order) VALUES ('ramzan-combo', 'combo', 'Ramzan Special Combo', 'Price WhatsApp par puchein', 'Ramzan ke liye khaas combo — iftar ke liye best.', 'images/combo-ramzan.jpg', '', 3);

-- Setup code ka hash (code khud yahan nahi hai; plain code sirf SETUP-CODE.txt me hai, repo se bahar)
INSERT INTO site_content (key, value) VALUES ('admin_setup_hash', 'c1c794a0fb3e051b0f90e4b50394146d463f5fceb2b4a30b9efb1a31599a57d3')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
