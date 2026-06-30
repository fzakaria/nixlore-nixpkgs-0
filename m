From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] matrix-conduit: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:15 +0000
Message-ID: <537105.patch.e4e6f97ee888@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/e4e6f97ee888baca1a51654a188704d4b4e805c5
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/ma/matrix-conduit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
index c108a821edec..5b79de8ff978 100644
--- a/pkgs/by-name/ma/matrix-conduit/package.nix
+++ b/pkgs/by-name/ma/matrix-conduit/package.nix
@@ -6,7 +6,7 @@
   sqlite,
   stdenv,
   nixosTests,
-  rocksdb,
+  rocksdb_10_10,
   rust-jemalloc-sys,
 }:
 
@@ -37,12 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     sqlite
     rust-jemalloc-sys
-    rocksdb
+    rocksdb_10_10
   ];
 
   env = {
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_10_10}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
   };
 
   # tests failed on x86_64-darwin with SIGILL: illegal instruction
