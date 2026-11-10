From: "Philipp David" <pd@3b.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_15: use unprefixed jemalloc
Date: Tue, 10 Nov 2026 09:59:53 +0000
Message-ID: <586026.patch.6828b76e69a7@nixpkgs.nixlore.dev>
In-Reply-To: <586026@nixpkgs.nixlore.dev>
References: <586026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586026/commits/6828b76e69a71295a8cf259cf0e8b524a4d66887
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_0_15/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stalwart_0_15/package.nix b/pkgs/by-name/st/stalwart_0_15/package.nix
index 74aec8c81988..c0bcdf6e530b 100644
--- a/pkgs/by-name/st/stalwart_0_15/package.nix
+++ b/pkgs/by-name/st/stalwart_0_15/package.nix
@@ -13,6 +13,7 @@
   nix-update-script,
   nixosTests,
   rocksdb,
+  rust-jemalloc-sys-unprefixed,
   callPackage,
   withFoundationdb ? false,
   stalwartEnterprise ? false,
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bzip2
     openssl
+    rust-jemalloc-sys-unprefixed
     sqlite
     zstd
   ]
@@ -67,6 +69,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "redis"
     "azure"
     "nats"
+    # Needed for rust-jemalloc-sys-unprefixed.
+    "jemallocator/unprefixed_malloc_on_supported_platforms"
   ]
   ++ lib.optionals withFoundationdb [ "foundationdb" ]
   ++ lib.optionals stalwartEnterprise [ "enterprise" ];
