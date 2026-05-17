From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] cabal-install: update overrides for version 3.18.*
Date: Sun, 17 May 2026 14:04:02 +0000
Message-ID: <521260.patch.72169cece3af@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/72169cece3afcade9325c9303c934ef3b8d84bdc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3.18 includes the relevant semaphore related patches, we can drop
a lot of extra logic.
---
 .../haskell-modules/configuration-common.nix  | 43 +++----------------
 1 file changed, 6 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 667ca1bd64ca..d47513da318c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -94,31 +94,12 @@ with haskellLib;
   inherit
     (
       let
-        haveSemaphoreCompat200 =
-          # ATTN: we assume that semaphore-compat isn't changed in cabalInstallOverlay!
-          lib.versionAtLeast (self.semaphore-compat.version or "0") "2.0.0"
-          || (
-            lib.versionAtLeast self.ghc.version "9.12.4.20260606" # 9.12.5-rc1
-            && lib.versionOlder self.ghc.version "9.14"
-          )
-          || lib.versionAtLeast self.ghc.version "9.14.1.20260728"; # 9.14.1-rc1
-
+        # TODO(@sternenseemann): make conditional once a GHC release ships Cabal 3.18
         # !!! Use cself/csuper inside for the actual overrides
-        cabalInstallOverlay =
-          cself: csuper:
-          lib.optionalAttrs (haveSemaphoreCompat200 || lib.versionOlder csuper.ghc.version "9.14.1.20260728")
-            {
-              # Waiting on Cabal-3.18 with https://github.com/haskell/cabal/pull/11628
-              Cabal = appendPatches (lib.optionals haveSemaphoreCompat200 [
-                (pkgs.fetchpatch {
-                  name = "Cabal-semaphore-compat-2.0.0.patch";
-                  url = "https://github.com/haskell/cabal/commit/2cac53be5659a2a74f1748fd6ab1e00183a18765.diff?full_index=1";
-                  hash = "sha256-+rcwBQILTc1ezcHb3VDampwMYGEG7S4HF1YKAk7QzUs=";
-                  relative = "Cabal";
-                })
-              ]) cself.Cabal_3_16_1_0;
-              Cabal-syntax = cself.Cabal-syntax_3_16_1_0;
-            };
+        cabalInstallOverlay = cself: csuper: {
+          Cabal = cself.Cabal_3_18_1_0;
+          Cabal-syntax = cself.Cabal-syntax_3_18_1_0;
+        };
       in
       {
         cabal-install =
@@ -128,21 +109,9 @@ with haskellLib;
           in
           overrideCabal (
             old:
-            {
-              patches = lib.optionals haveSemaphoreCompat200 [
-                # Waiting on cabal-install-3.18 with https://github.com/haskell/cabal/pull/11628
-                (pkgs.fetchpatch {
-                  name = "cabal-install-semaphore-compat-2.0.0.patch";
-                  url = "https://github.com/haskell/cabal/commit/2cac53be5659a2a74f1748fd6ab1e00183a18765.diff?full_index=1";
-                  hash = "sha256-7unna/3+/MPbD/6f5MBgggvy254YRXhHnHIrFzJoboQ=";
-                  relative = "cabal-install";
-                })
-              ];
-
-            }
             # Some dead code is not properly eliminated on aarch64-darwin, leading
             # to bogus references to some dependencies.
-            // lib.optionalAttrs (pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64) {
+            lib.optionalAttrs (pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64) {
               postInstall = ''
                 ${old.postInstall or ""}
                 remove-references-to -t ${scope.HTTP} "$out/bin/.cabal-wrapped"
