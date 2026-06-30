From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] zenoh-backend-filesystem: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:20 +0000
Message-ID: <537105.patch.b45d15ed3b5f@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/b45d15ed3b5f4c8280d10e4e27f6bad5d2d0ec31
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdbn to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/ze/zenoh-backend-filesystem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix b/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix
index 4498f7fa457b..6afe9b0a3db8 100644
--- a/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix
+++ b/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix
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
 
