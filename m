From: "Alex Tunstall" <alex@tunstall.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] top-level/release-haskell.nix: test GHC boot pkgs
Date: Wed, 12 Nov 2025 03:58:45 +0000
Message-ID: <460845.patch.437109b91a00@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845/commits/437109b91a000a645d55a919bec24cb8a55ee99c
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test the GHC boot packages that are known to work with MicroHs and mark
those that don't work as broken.
---
 .../haskell-modules/configuration-microhs.nix | 12 +++---
 pkgs/top-level/release-haskell.nix            | 43 ++++++++++++++++---
 2 files changed, 44 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-microhs.nix b/pkgs/development/haskell-modules/configuration-microhs.nix
index bdf91c6423ed..afeb84ac4217 100644
--- a/pkgs/development/haskell-modules/configuration-microhs.nix
+++ b/pkgs/development/haskell-modules/configuration-microhs.nix
@@ -33,7 +33,7 @@ self: super: {
   };
 
   # hackage-packages does not include GHC core libraries
-  binary = self.binary_0_8_9_3;
+  binary = markBroken self.binary_0_8_9_3;
   Cabal = self.Cabal_3_16_1_0;
   Cabal-syntax = self.Cabal-syntax_3_16_1_0;
   containers = self.containers_0_8;
@@ -49,13 +49,13 @@ self: super: {
   ghc-prim = null;
   ghci = null;
   haskeline = self.haskeline_0_8_4_1;
-  hpc = self.hpc_0_7_0_2;
-  integer-gmp = self.integer-gmp_1_1;
+  hpc = markBroken self.hpc_0_7_0_2;
+  integer-gmp = markBroken self.integer-gmp_1_1;
   libiserv = null;
   mtl = self.mtl_2_3_2;
   os-string = self.os-string_2_0_10;
   parsec = self.parsec_3_1_18_0;
-  pretty = self.pretty_1_1_3_6;
+  pretty = markBroken self.pretty_1_1_3_6;
   rts = null;
   semaphore-compat = null;
   stm = null;
@@ -64,8 +64,8 @@ self: super: {
   terminfo = self.terminfo_0_4_1_7;
   time = self.time_1_15;
   transformers = self.transformers_0_6_3_0;
-  unix = self.unix_2_8_8_0;
-  xhtml = self.xhtml_3000_4_0_0;
+  unix = markBroken self.unix_2_8_8_0;
+  xhtml = markBroken self.xhtml_3000_4_0_0;
 
   # MicroHs replacements for widely used libraries
   array = self.array-mhs;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index fab634c34802..58e574927fa0 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -575,22 +575,55 @@ let
         compilerNames.ghc9123
       ] released;
 
-      # MicroHs
-      array = [
+      # MicroHs core packages
+      ghc-compat = [
         compilerNames.microhs
       ];
-      ghc-compat = [
+      MicroCabal = [
         compilerNames.microhs
       ];
-      hscolour = [
+
+      # GHC boot packages known to be compatible with MicroHs
+      containers = [
         compilerNames.microhs
       ];
-      MicroCabal = [
+      exceptions = [
+        compilerNames.microhs
+      ];
+      filepath = [
+        compilerNames.microhs
+      ];
+      mtl = [
+        compilerNames.microhs
+      ];
+      os-string = [
+        compilerNames.microhs
+      ];
+      parsec = [
+        compilerNames.microhs
+      ];
+      terminfo = [
+        compilerNames.microhs
+      ];
+      time = [
+        compilerNames.microhs
+      ];
+      transformers = [
+        compilerNames.microhs
+      ];
+
+      # MicroHs-specific replacement packages
+      array = [
         compilerNames.microhs
       ];
       random = [
         compilerNames.microhs
       ];
+
+      # MicroHs upstream tested
+      hscolour = [
+        compilerNames.microhs
+      ];
     })
     {
       mergeable = pkgs.releaseTools.aggregate {
