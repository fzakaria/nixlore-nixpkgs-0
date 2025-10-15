From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.{ghc94,ghc96,ghc98}.haskell-language-server: disallow inconsistent dependencies
Date: Wed, 15 Oct 2025 10:44:36 +0000
Message-ID: <452213.patch.4b3b8a14565b@nixpkgs.nixlore.dev>
In-Reply-To: <452213@nixpkgs.nixlore.dev>
References: <452213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452213/commits/4b3b8a14565b2cf0555554551ac6c54bf1ac9ddb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff is bigger than it needs to be, because I felt the urge to sort
things as well.

Key changes:
- For GHC 9.8, fix `super` -> `lself` for `extensions`.
- Add the `hls_overlay` to `apply-refact` as well.
- Remove `allowInconsistentDependencies`.
---
 .../configuration-ghc-9.4.x.nix               | 22 ++++++++-------
 .../configuration-ghc-9.6.x.nix               | 26 +++++++++--------
 .../configuration-ghc-9.8.x.nix               | 28 ++++++++++---------
 3 files changed, 41 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index a22017cbca7f..347cf2dee573 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -134,7 +134,6 @@ self: super: {
   relude = dontCheck super.relude;
 
   haddock-library = doJailbreak super.haddock-library;
-  apply-refact = addBuildDepend self.data-default-class super.apply-refact;
   path = self.path_0_9_5;
   inherit
     (
@@ -146,23 +145,26 @@ self: super: {
         };
       in
       lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
-        haskell-language-server = allowInconsistentDependencies (
-          addBuildDepends [ self.retrie self.floskell ] super.haskell-language-server
-        );
+        apply-refact = addBuildDepend self.data-default-class super.apply-refact;
+        floskell = doJailbreak super.floskell;
         fourmolu = doJailbreak (dontCheck self.fourmolu_0_14_0_0); # ansi-terminal, Diff
-        ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
+        haskell-language-server = addBuildDepends [
+          self.retrie
+          self.floskell
+        ] super.haskell-language-server;
         hlint = self.hlint_3_6_1;
-        stylish-haskell = self.stylish-haskell_0_14_5_0;
+        ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
         retrie = doJailbreak (unmarkBroken super.retrie);
-        floskell = doJailbreak super.floskell;
+        stylish-haskell = self.stylish-haskell_0_14_5_0;
       }
     )
-    retrie
+    apply-refact
     floskell
-    haskell-language-server
     fourmolu
-    ormolu
+    haskell-language-server
     hlint
+    ormolu
+    retrie
     stylish-haskell
     ;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 7c948c42ba36..4e479de6d087 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -203,7 +203,6 @@ in
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_8_5_20250214;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_8_0_2;
   haddock-library = doJailbreak super.haddock-library;
-  apply-refact = addBuildDepend self.data-default-class super.apply-refact;
   inherit
     (
       let
@@ -214,23 +213,26 @@ in
         };
       in
       lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
-        haskell-language-server = allowInconsistentDependencies (
-          addBuildDepends [ self.retrie self.floskell ] super.haskell-language-server
-        );
-        ormolu = doDistribute self.ormolu_0_7_4_0;
-        fourmolu = doDistribute (dontCheck (doJailbreak self.fourmolu_0_15_0_0));
-        hlint = doDistribute self.hlint_3_8;
-        stylish-haskell = self.stylish-haskell_0_14_6_0;
-        retrie = doJailbreak (unmarkBroken super.retrie);
+        apply-refact = addBuildDepend self.data-default-class super.apply-refact;
         floskell = doJailbreak super.floskell;
+        fourmolu = dontCheck (doJailbreak self.fourmolu_0_15_0_0);
+        haskell-language-server = addBuildDepends [
+          self.retrie
+          self.floskell
+        ] super.haskell-language-server;
+        hlint = self.hlint_3_8;
+        ormolu = self.ormolu_0_7_4_0;
+        retrie = doJailbreak (unmarkBroken super.retrie);
+        stylish-haskell = self.stylish-haskell_0_14_6_0;
       }
     )
-    retrie
+    apply-refact
     floskell
-    haskell-language-server
     fourmolu
-    ormolu
+    haskell-language-server
     hlint
+    ormolu
+    retrie
     stylish-haskell
     ;
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index f739c9ddea64..82e1aa15642e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -105,7 +105,6 @@ in
   ghc-exactprint = doDistribute super.ghc-exactprint_1_8_0_0;
 
   haddock-library = doJailbreak super.haddock-library;
-  apply-refact = addBuildDepend self.data-default-class super.apply-refact;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_8_5_20250214;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_8_0_2;
   inherit
@@ -114,27 +113,30 @@ in
         hls_overlay = lself: lsuper: {
           Cabal-syntax = lself.Cabal-syntax_3_10_3_0;
           Cabal = lself.Cabal_3_10_3_0;
-          extensions = dontCheck (doJailbreak super.extensions_0_1_0_1);
+          extensions = dontCheck (doJailbreak lself.extensions_0_1_0_1);
         };
       in
       lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
-        haskell-language-server = allowInconsistentDependencies (
-          addBuildDepends [ self.retrie self.floskell ] super.haskell-language-server
-        );
-        ormolu = doDistribute self.ormolu_0_7_4_0;
-        fourmolu = doDistribute (dontCheck (doJailbreak self.fourmolu_0_15_0_0));
-        hlint = doDistribute self.hlint_3_8;
-        stylish-haskell = self.stylish-haskell_0_14_6_0;
-        retrie = doJailbreak (unmarkBroken super.retrie);
+        apply-refact = addBuildDepend self.data-default-class super.apply-refact;
         floskell = doJailbreak super.floskell;
+        fourmolu = dontCheck (doJailbreak self.fourmolu_0_15_0_0);
+        haskell-language-server = addBuildDepends [
+          self.retrie
+          self.floskell
+        ] super.haskell-language-server;
+        hlint = self.hlint_3_8;
+        ormolu = self.ormolu_0_7_4_0;
+        retrie = doJailbreak (unmarkBroken super.retrie);
+        stylish-haskell = self.stylish-haskell_0_14_6_0;
       }
     )
-    retrie
+    apply-refact
     floskell
-    haskell-language-server
     fourmolu
-    ormolu
+    haskell-language-server
     hlint
+    ormolu
+    retrie
     stylish-haskell
     ;
 }
