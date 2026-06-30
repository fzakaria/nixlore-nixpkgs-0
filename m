From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] stalwart_0_16: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:18 +0000
Message-ID: <537105.patch.8b2eb71610ea@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/8b2eb71610ea1bda9a2ca90e6cdf7a3bd94c8a5c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 311ba8536bb2..8a28c74fe268 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -11,7 +11,7 @@
   zstd,
   stdenv,
   nix-update-script,
-  rocksdb,
+  rocksdb_10_10,
   callPackage,
   python3Packages,
   cacert,
@@ -69,8 +69,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     OPENSSL_DIR = lib.getDev openssl;
     OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
     ZSTD_SYS_USE_PKG_CONFIG = true;
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_10_10}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
   }
   //
     lib.optionalAttrs
@@ -268,7 +268,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
-    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
+    inherit rocksdb_10_10; # make used rocksdb version available (e.g., for backup scripts)
     webui = callPackage ./webui.nix { };
     spam-filter = callPackage ./spam-filter.nix { };
     updateScript = nix-update-script { };
