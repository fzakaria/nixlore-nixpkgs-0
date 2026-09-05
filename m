From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.mlir: fix patch list
Date: Sat, 05 Sep 2026 01:21:13 +0000
Message-ID: <560071.patch.2fafb4e4198f@nixpkgs.nixlore.dev>
In-Reply-To: <560071@nixpkgs.nixlore.dev>
References: <560071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560071/commits/2fafb4e4198f63342058fe8e3312a04aa72aaa9a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit fd7ab9664f8e enabled structured attrs, rendering `patches` empty
because of a now invalid nested list in `patches`.
---
 pkgs/development/compilers/llvm/common/mlir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index 83fb20a3f0d3..7882f10cf5c5 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream issue: https://github.com/llvm/llvm-project/issues/150986
     ./mlir-tablegen-imported-target.patch
   ]
-  ++ lib.optional (lib.versionOlder release_version "20") [
+  ++ lib.optionals (lib.versionOlder release_version "20") [
     # Fix build with gcc15
     # https://github.com/llvm/llvm-project/commit/41eb186fbb024898bacc2577fa3b88db0510ba1f
     # https://github.com/llvm/llvm-project/commit/101109fc5460d5bb9bb597c6ec77f998093a6687
