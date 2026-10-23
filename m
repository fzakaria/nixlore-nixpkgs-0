From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-rust: update webpki-roots
Date: Fri, 23 Oct 2026 20:54:02 +0000
Message-ID: <578046.patch.90cfebc99075@nixpkgs.nixlore.dev>
In-Reply-To: <578046@nixpkgs.nixlore.dev>
References: <578046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578046/commits/90cfebc99075bf0a1e008ff3a6fb715859dcc2cd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb0cc2bde80e3266db262a9dc2e13099fa8b97b5)
---
 pkgs/by-name/sh/shadowsocks-rust/package.nix  |  6 +-
 .../update-webpki-roots.patch                 | 61 +++++++++++++++++++
 2 files changed, 66 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch

diff --git a/pkgs/by-name/sh/shadowsocks-rust/package.nix b/pkgs/by-name/sh/shadowsocks-rust/package.nix
index 24de0dc82bf7..6eeaff2a1644 100644
--- a/pkgs/by-name/sh/shadowsocks-rust/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-rust/package.nix
@@ -18,7 +18,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-wqZh+JQDUbH7ZYT4vNzSI3JwRRYDgS5/RjrDaKCxgLc=";
   };
 
-  cargoHash = "sha256-ZLgHDJ4kP+Ohw1OgC/0wHAPnTEc5bN0JQMmgms1Gih4=";
+  cargoPatches = [
+    ./update-webpki-roots.patch
+  ];
+
+  cargoHash = "sha256-tpW/yJb/qxoS1nM7d0GI/9FOJCA3UlslNOKCJ/zXWcM=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
diff --git a/pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch b/pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch
new file mode 100644
index 000000000000..a2584ab5388f
--- /dev/null
+++ b/pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch
@@ -0,0 +1,61 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 28e85c9..43a4285 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1433,7 +1433,7 @@ dependencies = [
+  "tokio",
+  "tokio-rustls",
+  "tower-service",
+- "webpki-roots 1.0.4",
++ "webpki-roots 1.0.11",
+ ]
+ 
+ [[package]]
+@@ -2646,7 +2646,7 @@ dependencies = [
+  "wasm-bindgen",
+  "wasm-bindgen-futures",
+  "web-sys",
+- "webpki-roots 1.0.4",
++ "webpki-roots 1.0.11",
+ ]
+ 
+ [[package]]
+@@ -2800,9 +2800,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rustls-webpki"
+-version = "0.103.8"
++version = "0.103.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2ffdfa2f5286e2247234e03f680868ac2815974dc39e00ea15adc445d0aafe52"
++checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
+ dependencies = [
+  "ring",
+  "rustls-pki-types",
+@@ -3162,7 +3162,7 @@ dependencies = [
+  "tokio-rustls",
+  "trait-variant",
+  "tun",
+- "webpki-roots 1.0.4",
++ "webpki-roots 1.0.11",
+  "windows-sys 0.61.2",
+  "zstd",
+ ]
+@@ -4020,14 +4020,14 @@ version = "0.26.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "521bc38abb08001b01866da9f51eb7c5d647a19260e00054a8c7fd5f9e57f7a9"
+ dependencies = [
+- "webpki-roots 1.0.4",
++ "webpki-roots 1.0.11",
+ ]
+ 
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.4"
++version = "1.0.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b2878ef029c47c6e8cf779119f20fcf52bde7ad42a731b2a304bc221df17571e"
++checksum = "f5f280bbb2b287bc8e7de7e3852945a0ff50d1bbcb5ed42b6c7a568c546df171"
+ dependencies = [
+  "rustls-pki-types",
+ ]
