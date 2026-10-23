From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-rust: update webpki-roots
Date: Fri, 23 Oct 2026 12:42:23 +0000
Message-ID: <577835.patch.cb0cc2bde80e@nixpkgs.nixlore.dev>
In-Reply-To: <577835@nixpkgs.nixlore.dev>
References: <577835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577835/commits/cb0cc2bde80e3266db262a9dc2e13099fa8b97b5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadowsocks-rust/package.nix  |  8 +++++-
 .../update-webpki-roots.patch                 | 25 +++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch

diff --git a/pkgs/by-name/sh/shadowsocks-rust/package.nix b/pkgs/by-name/sh/shadowsocks-rust/package.nix
index be62706b9847..b367336ff35b 100644
--- a/pkgs/by-name/sh/shadowsocks-rust/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-rust/package.nix
@@ -18,7 +18,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-BS6tc/ac7zewfzYvGWf+OkYjNjBwOWYTumVtQpjWHdg=";
   };
 
-  cargoHash = "sha256-Qx5l6LC2KBLX9I4R/spZyPo61GzDilkgH5LBjGgVCFA=";
+  cargoPatches = [
+    # TODO: remove once this is merged upstream and released
+    # https://github.com/shadowsocks/shadowsocks-rust/pull/2203
+    ./update-webpki-roots.patch
+  ];
+
+  cargoHash = "sha256-Lwc/TYs4cfN3W/Wc74lL0nqD6LCbwDWfMnPyhiXoR+k=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
diff --git a/pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch b/pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch
new file mode 100644
index 000000000000..3f6857686f63
--- /dev/null
+++ b/pkgs/by-name/sh/shadowsocks-rust/update-webpki-roots.patch
@@ -0,0 +1,25 @@
+From 223cd67eb3070279f51f8080f69505a64706305a Mon Sep 17 00:00:00 2001
+From: "renovate[bot]" <29139614+renovate[bot]@users.noreply.github.com>
+Date: Fri, 23 Oct 2026 08:45:51 +0000
+Subject: [PATCH] chore(deps): update rust crate webpki-roots to v1.0.11
+
+---
+ Cargo.lock | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index 869be8f0fa6f..e9e4f8a5e688 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -4102,9 +4102,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.9"
++version = "1.0.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
++checksum = "f5f280bbb2b287bc8e7de7e3852945a0ff50d1bbcb5ed42b6c7a568c546df171"
+ dependencies = [
+  "rustls-pki-types",
+ ]
