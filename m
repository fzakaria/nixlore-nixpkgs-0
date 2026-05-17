From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] haskell.packages.ghc9141.cabal-install: upgrade Cabal library
Date: Sun, 17 May 2026 14:02:44 +0000
Message-ID: <521260.patch.14328fc8f61e@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/14328fc8f61e7d42ef909b52b8e588956956dca4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to enable the cabalInstallOverlay for GHC 9.14.1 now since
cabal-install needs Cabal >= 3.16.1 which will only be bundled with
GHC >= 9.14.2.
---
 .../haskell-modules/configuration-common.nix  | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 286bc882fdd0..a8a4ccbf91a6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -99,19 +99,20 @@ with haskellLib;
         # !!! Use cself/csuper inside for the actual overrides
         cabalInstallOverlay =
           cself: csuper:
-          lib.optionalAttrs (haveSemaphoreCompat200 || lib.versionOlder csuper.ghc.version "9.14") {
-            # Waiting on Cabal-3.18 with https://github.com/haskell/cabal/pull/11628
-            Cabal = appendPatches (lib.optionals haveSemaphoreCompat200 [
-              (pkgs.fetchpatch {
-                name = "Cabal-semaphore-compat-2.0.0.patch";
-                url = "https://github.com/haskell/cabal/commit/2cac53be5659a2a74f1748fd6ab1e00183a18765.diff?full_index=1";
-                hash = "sha256-+rcwBQILTc1ezcHb3VDampwMYGEG7S4HF1YKAk7QzUs=";
-                relative = "Cabal";
-              })
-
-            ]) cself.Cabal_3_16_1_0;
-            Cabal-syntax = cself.Cabal-syntax_3_16_1_0;
-          };
+          lib.optionalAttrs (haveSemaphoreCompat200 || lib.versionOlder csuper.ghc.version "9.14.1.20260728")
+            {
+              # Waiting on Cabal-3.18 with https://github.com/haskell/cabal/pull/11628
+              Cabal = appendPatches (lib.optionals haveSemaphoreCompat200 [
+                (pkgs.fetchpatch {
+                  name = "Cabal-semaphore-compat-2.0.0.patch";
+                  url = "https://github.com/haskell/cabal/commit/2cac53be5659a2a74f1748fd6ab1e00183a18765.diff?full_index=1";
+                  hash = "sha256-+rcwBQILTc1ezcHb3VDampwMYGEG7S4HF1YKAk7QzUs=";
+                  relative = "Cabal";
+                })
+
+              ]) cself.Cabal_3_16_1_0;
+              Cabal-syntax = cself.Cabal-syntax_3_16_1_0;
+            };
       in
       {
         cabal-install =
