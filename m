From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc984Binary: don't expose
Date: Thu, 11 Dec 2025 10:05:27 +0000
Message-ID: <469851.patch.2b6bfcccdd60@nixpkgs.nixlore.dev>
In-Reply-To: <469851@nixpkgs.nixlore.dev>
References: <469851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469851/commits/2b6bfcccdd604cf40a3bfbd59a58239c01e04b0a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No point in exposing the package set for the binary bootstrap compiler -
we don't want to use that for anything else anyway.
---
 pkgs/top-level/haskell-packages.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 44a91d7be051..43b5815e55dc 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -86,6 +86,13 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
         packageSetConfig = bootstrapPackageSet;
       };
+
+      ghc984BinaryPackages = callPackage ../development/haskell-modules {
+        buildHaskellPackages = ghc984BinaryPackages;
+        ghc = bb.compiler.ghc984Binary;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
+        packageSetConfig = bootstrapPackageSet;
+      };
     in
     {
       # Required to bootstrap 9.4.8.
@@ -113,20 +120,20 @@ in
       };
       ghc96 = compiler.ghc967;
       ghc984 = callPackage ../development/compilers/ghc/9.8.4.nix {
-        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc948 else bb.packages.ghc984Binary;
+        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc948 else ghc984BinaryPackages;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
       ghc98 = compiler.ghc984;
       ghc9102 = callPackage ../development/compilers/ghc/9.10.2.nix {
-        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc967 else bb.packages.ghc984Binary;
+        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc967 else ghc984BinaryPackages;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
       ghc9103 = callPackage ../development/compilers/ghc/9.10.3.nix {
-        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc967 else bb.packages.ghc984Binary;
+        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc967 else ghc984BinaryPackages;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
@@ -142,7 +149,7 @@ in
       };
       ghc912 = compiler.ghc9122;
       ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
-        bootPkgs = bb.packages.ghc984Binary;
+        bootPkgs = ghc984BinaryPackages;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
@@ -181,12 +188,6 @@ in
       bh = buildPackages.haskell;
     in
     {
-      ghc984Binary = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc984Binary;
-        ghc = bh.compiler.ghc984Binary;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
-        packageSetConfig = bootstrapPackageSet;
-      };
       ghc948 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc948;
         ghc = bh.compiler.ghc948;
