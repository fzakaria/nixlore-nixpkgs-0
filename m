From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] garage: drop unused patches
Date: Mon, 02 Nov 2026 00:03:25 +0000
Message-ID: <582016.patch.7f050bc1fc5c@nixpkgs.nixlore.dev>
In-Reply-To: <582016@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016/commits/7f050bc1fc5cb86924f9e0c15bc2e69cca88b89e
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/garage/update-time-0.8.patch  | 111 ------------------
 .../filesystems/garage/update-time.patch      |  28 -----
 2 files changed, 139 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/garage/update-time-0.8.patch
 delete mode 100644 pkgs/tools/filesystems/garage/update-time.patch

diff --git a/pkgs/tools/filesystems/garage/update-time-0.8.patch b/pkgs/tools/filesystems/garage/update-time-0.8.patch
deleted file mode 100644
index 30d3a2207837..000000000000
--- a/pkgs/tools/filesystems/garage/update-time-0.8.patch
+++ /dev/null
@@ -1,111 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 23604c99e5..58355d867e 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -223,7 +223,7 @@
-  "http",
-  "hyper",
-  "ring",
-- "time 0.3.28",
-+ "time 0.3.36",
-  "tokio",
-  "tower",
-  "tracing",
-@@ -393,7 +393,7 @@
-  "percent-encoding",
-  "regex",
-  "sha2",
-- "time 0.3.28",
-+ "time 0.3.36",
-  "tracing",
- ]
- 
-@@ -533,7 +533,7 @@
-  "itoa",
-  "num-integer",
-  "ryu",
-- "time 0.3.28",
-+ "time 0.3.36",
- ]
- 
- [[package]]
-@@ -932,9 +932,12 @@
- 
- [[package]]
- name = "deranged"
--version = "0.3.8"
-+version = "0.3.11"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f2696e8a945f658fd14dc3b87242e6b80cd0f36ff04ea560fa39082368847946"
-+checksum = "b42b6fa04a440b495c8b04d0e71b707c585f83cb9cb28cf8cd0d976c315e31b4"
-+dependencies = [
-+ "powerfmt",
-+]
- 
- [[package]]
- name = "derivative"
-@@ -2410,6 +2413,12 @@
- ]
- 
- [[package]]
-+name = "num-conv"
-+version = "0.1.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
-+
-+[[package]]
- name = "num-integer"
- version = "0.1.45"
- source = "registry+https://github.com/rust-lang/crates.io-index"
-@@ -2747,6 +2756,12 @@
- ]
- 
- [[package]]
-+name = "powerfmt"
-+version = "0.2.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "439ee305def115ba05938db6eb1644ff94165c5ab5e9420d1c1bcedbba909391"
-+
-+[[package]]
- name = "ppv-lite86"
- version = "0.2.17"
- source = "registry+https://github.com/rust-lang/crates.io-index"
-@@ -3666,11 +3681,13 @@
- 
- [[package]]
- name = "time"
--version = "0.3.28"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "17f6bb557fd245c28e6411aa56b6403c689ad95061f50e4be16c274e70a17e48"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-+ "num-conv",
-+ "powerfmt",
-  "serde",
-  "time-core",
-  "time-macros",
-@@ -3678,16 +3695,17 @@
- 
- [[package]]
- name = "time-core"
--version = "0.1.1"
-+version = "0.1.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7300fbefb4dadc1af235a9cef3737cea692a9d97e1b9cbcd4ebdae6f8868e6fb"
-+checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
- 
- [[package]]
- name = "time-macros"
--version = "0.2.14"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1a942f44339478ef67935ab2bbaec2fb0322496cf3cbe84b261e06ac3814c572"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-+ "num-conv",
-  "time-core",
- ]
- 
-
diff --git a/pkgs/tools/filesystems/garage/update-time.patch b/pkgs/tools/filesystems/garage/update-time.patch
deleted file mode 100644
index 405fc5fef282..000000000000
--- a/pkgs/tools/filesystems/garage/update-time.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 9cb4b57ee5..b23da31151 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -4082,9 +4082,9 @@
- 
- [[package]]
- name = "time"
--version = "0.3.34"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c8248b6521bb14bc45b4067159b9b6ad792e2d6d754d6c41fb50e29fefe38749"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-  "num-conv",
-@@ -4102,9 +4102,9 @@
- 
- [[package]]
- name = "time-macros"
--version = "0.2.17"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7ba3a3ef41e6672a2f0f001392bb5dcd3ff0a9992d618ca761a11c3121547774"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-  "num-conv",
-  "time-core",
