From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler: elaborate error when cross compiling hadrian ghcs
Date: Mon, 21 Jul 2025 12:35:49 +0000
Message-ID: <427133.patch.79c46ceb3467@nixpkgs.nixlore.dev>
In-Reply-To: <427133@nixpkgs.nixlore.dev>
References: <427133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427133/commits/79c46ceb3467a0853e4ffd4f5ffa0f0bc57eec24
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People seem to frequently expect pkgsCross.*.haskell.compiler.* /
pkgsStatic.haskell.compiler.* to contain cross compilers and are greeted
with a failing assert instead. We can help them out a little bit, by
hinting the may have meant to use buildPackages.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 1240dc3e158a..4e400da2ccc8 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -346,7 +346,8 @@ assert !enableNativeBignum -> gmp != null;
 assert stdenv.buildPlatform == stdenv.hostPlatform || stdenv.hostPlatform == stdenv.targetPlatform;
 
 # It is currently impossible to cross-compile GHC with Hadrian.
-assert stdenv.buildPlatform == stdenv.hostPlatform;
+assert lib.assertMsg (stdenv.buildPlatform == stdenv.hostPlatform)
+  "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
