From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cachix: clean up obsolete overrides
Date: Sat, 13 Sep 2025 14:11:16 +0000
Message-ID: <442633.patch.0f0f581285dc@nixpkgs.nixlore.dev>
In-Reply-To: <442633@nixpkgs.nixlore.dev>
References: <442633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442633/commits/0f0f581285dc14b28bec5f58d6236fc3bc655f14
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-arm.nix          |  3 ---
 .../haskell-modules/configuration-common.nix       | 14 +++++---------
 2 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 6e3fb04d8ec1..5a4df23a384c 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -53,9 +53,6 @@ self: super:
 // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
   # AARCH64-SPECIFIC OVERRIDES
 
-  # Corrupted store path https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1848414265
-  cachix = triggerRebuild 1 super.cachix;
-
   # Doctests fail on aarch64 due to a GHCi linking bug
   # https://gitlab.haskell.org/ghc/ghc/-/issues/15275#note_295437
   # TODO: figure out if needed on aarch32 as well
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a1523fbb321d..c7242fd8805c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -720,6 +720,7 @@ with haskellLib;
 
   # Manually maintained
   cachix-api = overrideCabal (drv: {
+    # FIXME: should use overrideSrc
     version = "1.7.9";
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
@@ -732,6 +733,7 @@ with haskellLib;
   cachix = (
     overrideCabal
       (drv: {
+        # FIXME: should use overrideSrc
         version = "1.7.9";
         src = pkgs.fetchFromGitHub {
           owner = "cachix";
@@ -746,15 +748,9 @@ with haskellLib;
         '';
       })
       (
-        lib.pipe
-          (super.cachix.override {
-            nix = self.hercules-ci-cnix-store.nixPackage;
-          })
-          [
-            (addBuildTool self.hercules-ci-cnix-store.nixPackage)
-            (addBuildTool pkgs.buildPackages.pkg-config)
-            (addBuildDepend self.hnix-store-nar)
-          ]
+        super.cachix.override {
+          nix = self.hercules-ci-cnix-store.nixPackage;
+        }
       )
   );
 
