From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] surrealdb: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:19 +0000
Message-ID: <537105.patch.41e1e80686ea@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/41e1e80686ea9ce0e743c9b9566a706f6603ef6d
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/su/surrealdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 2b72bd39f5d6..7a8d6a25eef7 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
-  rocksdb,
+  rocksdb_10_10,
   testers,
   protobuf,
   backend ? "rocksdb",
@@ -57,8 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     PROTOC_INCLUDE = "${protobuf}/include";
   }
   // lib.optionalAttrs hasRocksDB {
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_10_10}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
   };
 
   nativeBuildInputs = [
