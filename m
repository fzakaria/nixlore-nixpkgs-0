From: "llamato" <tguessbacher@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added patches needed for fourmolu 0.21 to not fail builds
Date: Thu, 03 Dec 2026 22:52:40 +0000
Message-ID: <597242.patch.b1192bc9f5f1@nixpkgs.nixlore.dev>
In-Reply-To: <597242@nixpkgs.nixlore.dev>
References: <597242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597242/commits/b1192bc9f5f140d454c5346b9fec7267e0768d6b
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 61 +++++++++++++++----
 1 file changed, 49 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index caa54f773199..6fd38e500298 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -219,7 +219,7 @@ with haskellLib;
     super.extensions.override {
       Cabal-syntax =
         if versionOlder self.ghc.version "9.12" then
-          self.Cabal-syntax_3_14_2_0
+          self.Cabal-syntax_3_16_1_0
         else
           # use GHC bundled version
           null;
@@ -254,9 +254,38 @@ with haskellLib;
     (
       let
         hls_overlay = lself: lsuper: {
-          Cabal-syntax = lself.Cabal-syntax_3_14_2_0;
-          Cabal = lself.Cabal_3_14_2_0;
-          cabal-install = lself.cabal-install_3_14_2_0;
+          # fourmolu 0.21 and ormolu 0.9.0.0 need Cabal-syntax >= 3.16
+          # and ghc-lib-parser >= 9.14, so the whole HLS toolchain has to
+          # agree on those versions to keep the package db coherent.
+          # hlint and stylish-haskell don't support ghc-lib-parser 9.14
+          # yet, which is why the corresponding HLS plugins are disabled
+          # below, just like upstream HLS does for GHC 9.14.
+          Cabal-syntax = lself.Cabal-syntax_3_16_1_0;
+          Cabal = lself.Cabal_3_16_1_0;
+          cabal-install = lself.cabal-install_3_16_1_0.override {
+            cabal-install-solver = lself.cabal-install-solver_3_16_1_0;
+            semaphore-compat = lself.semaphore-compat_1_0_0;
+          };
+          ghc-lib-parser = lself.ghc-lib-parser_9_14_1_20251220;
+          ghc-lib-parser-ex = addBuildDepend lself.ghc-lib-parser (
+            disableCabalFlag "auto" lself.ghc-lib-parser-ex_9_14_2_0
+          );
+          ormolu = lself.ormolu_0_9_0_0;
+          # hlint and stylish-haskell don't support ghc-lib-parser 9.14, so the
+          # corresponding HLS plugins are disabled below. Null the build
+          # inputs that only those plugins need, so they aren't pointlessly
+          # built (and fail, since they can't be built against ghc-lib-parser 9.14).
+          apply-refact = null;
+          hlint = null;
+          refact = null;
+          stylish-haskell = null;
+          # extensions is a dependency of stan, which the hls-stan-plugin
+          # uses on GHC < 9.11, but pinned to Cabal-syntax 3.14.2 for GHC
+          # versions older than 9.12 further up, which would make the
+          # package db incoherent here.
+          extensions = lsuper.extensions.override {
+            Cabal-syntax = lself.Cabal-syntax_3_16_1_0;
+          };
           # For most ghc versions, we overrideScope Cabal in the configuration-ghc-???.nix,
           # because some packages, like ormolu, need a newer Cabal version.
           # ghc-paths is special because it depends on Cabal for building
@@ -275,27 +304,35 @@ with haskellLib;
 
           haskell-language-server = lib.pipe super.haskell-language-server [
             dontCheck
-            (appendPatch (
-              pkgs.fetchpatch {
+            # hlint and stylish-haskell don't support ghc-lib-parser 9.14
+            # which fourmolu 0.21 and ormolu 0.9.0.0 require, so disable
+            # those plugins and drop their now unused dependencies.
+            (disableCabalFlag "hlint")
+            (disableCabalFlag "stylishHaskell")
+            (appendPatches [
+              (pkgs.fetchpatch {
                 # https://github.com/haskell/haskell-language-server/pull/5093 krank:ignore-line
                 name = "bump-ormolu-bound.patch";
                 url = "https://github.com/haskell/haskell-language-server/commit/cc51a0458cbfcf1e7d5524bde26e84a1f09b5fc1.patch";
                 hash = "sha256-Eo6UBCgJMNVayVqJkA1J9/4eNQr16xiVPFVy3iFZhbU";
-              }
-            ))
+              })
+              (pkgs.fetchpatch {
+                # https://github.com/haskell/haskell-language-server/commit/bf23e472f2290d4eb136b44930f303c9159fc907
+                name = "bump-fourmolu-bound.patch";
+                url = "https://github.com/haskell/haskell-language-server/commit/bf23e472f2290d4eb136b44930f303c9159fc907.patch";
+                hash = "sha256-6JLQ/P+fBsgZFYUlvAfru+Urv+g+iuWrPqm8d/0a7gg=";
+              })
+            ])
           ];
         }
       )
     )
-    hlint
-    ormolu
     haskell-language-server
     hls-plugin-api
     ghcide
     ;
 
-
-  # fourmolu 0.21 needs Cabal-syntax >=3.16 && <3.17
+  # fourmolu 0.21 needs Cabal-syntax >=3.16 && <3.17 and ghc-lib-parser >=9.14 && <9.15
   fourmolu = super.fourmolu.override {
     Cabal-syntax = self.Cabal-syntax_3_16_1_0;
     ghc-lib-parser = self.ghc-lib-parser_9_14_1_20251220;
