From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] zenoh-backend-rocksdb: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:21 +0000
Message-ID: <537105.patch.de96107bf078@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/de96107bf0780d4b8d1f9db13199c125544964a9
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix b/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix
index 88eb2ece2348..2cb1cc82e55e 100644
--- a/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix
+++ b/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   bzip2,
   zstd,
-  rocksdb,
+  rocksdb_10_10,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,8 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_10_10}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
