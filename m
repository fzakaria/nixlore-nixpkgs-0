From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] solana-cli: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:16 +0000
Message-ID: <537105.patch.5b44692fdfd0@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/5b44692fdfd01407f2803ce606fffc5e6cd85fea
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/so/solana-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index 7a76280783b9..2a70eb684091 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -14,7 +14,7 @@
   clang,
   libclang,
   libusb1,
-  rocksdb,
+  rocksdb_10_10,
   # Taken from https://github.com/anza-xyz/agave/blob/master/scripts/agave-build-lists.sh
   solanaPkgs ? [
     "solana"
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage rec {
 
     # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
     # try to build RocksDB from source.
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
 
     # Require this on darwin otherwise the compiler starts rambling about missing
     # cmath functions
