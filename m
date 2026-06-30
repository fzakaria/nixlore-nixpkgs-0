From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] solana-agave: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:23 +0000
Message-ID: <537105.patch.45ecb147e8ec@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/45ecb147e8ec384ed21ab1a4cb63e1311d0d7789
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/so/solana-agave/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
index c77197951cc4..ccba0e668622 100644
--- a/pkgs/by-name/so/solana-agave/package.nix
+++ b/pkgs/by-name/so/solana-agave/package.nix
@@ -17,7 +17,7 @@
   clang,
   llvm,
   llvmPackages,
-  rocksdb,
+  rocksdb_10_10,
   nix-update-script,
 }:
 
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUSTFLAGS = "--cap-lints warn";
     # Use the pre-built rocksdb from nixpkgs instead of compiling from source.
     # This avoids GCC 13+ compatibility issues with missing <cstdint> includes.
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+    ROCKSDB_LIB_DIR = "${rocksdb_10_10}/lib";
   };
 
   # Disabling tests because:
