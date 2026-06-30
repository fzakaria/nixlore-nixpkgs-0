From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] stalwart_0_15: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:17 +0000
Message-ID: <537105.patch.52207870cb01@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/52207870cb0175cf3ae9c243eb52070d90ff0e5b
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/st/stalwart_0_15/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_15/package.nix b/pkgs/by-name/st/stalwart_0_15/package.nix
index 398c13f09d14..abe0e1aa9621 100644
--- a/pkgs/by-name/st/stalwart_0_15/package.nix
+++ b/pkgs/by-name/st/stalwart_0_15/package.nix
@@ -12,7 +12,7 @@
   stdenv,
   nix-update-script,
   nixosTests,
-  rocksdb,
+  rocksdb_10_10,
   callPackage,
   withFoundationdb ? false,
   stalwartEnterprise ? false,
@@ -73,8 +73,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     OPENSSL_NO_VENDOR = true;
     ZSTD_SYS_USE_PKG_CONFIG = true;
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_10_10}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
   }
   //
     lib.optionalAttrs
@@ -182,7 +182,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
-    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
+    inherit rocksdb_10_10; # make used rocksdb version available (e.g., for backup scripts)
     webadmin = buildPackages.callPackage ./webadmin.nix { };
     spam-filter = callPackage ./spam-filter.nix { };
     updateScript = nix-update-script { };
