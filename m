From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.packages.ghc902Binary: don't expose
Date: Thu, 11 Dec 2025 10:05:26 +0000
Message-ID: <469851.patch.33a0e1ff4258@nixpkgs.nixlore.dev>
In-Reply-To: <469851@nixpkgs.nixlore.dev>
References: <469851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469851/commits/33a0e1ff4258378b1e0231cb2de4825847a52816
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No point in exposing the package set for the binary bootstrap compiler -
we don't want to use that for anything else anyway.
---
 pkgs/top-level/haskell-packages.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6cf6be084b43..44a91d7be051 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -79,6 +79,13 @@ in
   compiler = pkgs.lib.recurseIntoAttrs (
     let
       bb = pkgsBuildBuild.haskell;
+
+      ghc902BinaryPackages = callPackage ../development/haskell-modules {
+        buildHaskellPackages = ghc902BinaryPackages;
+        ghc = bb.compiler.ghc902Binary;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
+        packageSetConfig = bootstrapPackageSet;
+      };
     in
     {
       # Required to bootstrap 9.4.8.
@@ -92,7 +99,7 @@ in
         bootPkgs =
           # Building with 9.2 is broken due to
           # https://gitlab.haskell.org/ghc/ghc/-/issues/21914 krank:ignore-line
-          bb.packages.ghc902Binary;
+          ghc902BinaryPackages;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
@@ -174,12 +181,6 @@ in
       bh = buildPackages.haskell;
     in
     {
-      ghc902Binary = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc902Binary;
-        ghc = bh.compiler.ghc902Binary;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
-        packageSetConfig = bootstrapPackageSet;
-      };
       ghc984Binary = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc984Binary;
         ghc = bh.compiler.ghc984Binary;
