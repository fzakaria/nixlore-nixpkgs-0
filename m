From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] blockstream-electrs: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:22 +0000
Message-ID: <537105.patch.15bd330e04e7@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/15bd330e04e7f5e87519bca6dc0860e6898d7fbe
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/bl/blockstream-electrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
index 1db509d16d2a..a13f4854451d 100644
--- a/pkgs/by-name/bl/blockstream-electrs/package.nix
+++ b/pkgs/by-name/bl/blockstream-electrs/package.nix
@@ -3,7 +3,7 @@
   electrum,
   fetchFromGitHub,
   lib,
-  rocksdb,
+  rocksdb_10_10,
   rust-jemalloc-sys,
   rustPlatform,
   stdenv,
@@ -34,8 +34,8 @@ rustPlatform.buildRustPackage rec {
 
   env = {
     # Dynamically link rocksdb
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_10_10}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
 
     # External binaries for integration tests are provided via nixpkgs. Skip
     # trying to download them.
