From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] haskellPackages.clash-prelude: enable tests
Date: Sat, 21 Nov 2026 12:32:55 +0000
Message-ID: <591265.patch.3a0dcab91248@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3a0dcab91248a2a3daba4fbf21a0660b64c38781
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 pkgs/development/haskell-modules/configuration-nix.nix    | 7 +++++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b4c30311b33d..384cc2e9246f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2501,8 +2501,6 @@ with haskellLib;
   # has been resolved.
   lucid-htmx = doJailbreak super.lucid-htmx;
 
-  clash-prelude = dontCheck super.clash-prelude;
-
   # 2025-08-06: Upper bounds on containers <0.7 and hedgehog < 1.5 too strict.
   hermes-json = doJailbreak super.hermes-json;
 
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9aebac738e9d..98d9a6d7f1e8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1698,6 +1698,13 @@ builtins.intersectAttrs super {
     '';
   }) super.ghc-typelits-natnormalise;
 
+  # Same as ghc-typelits-natnormalise
+  clash-prelude = overrideCabal (drv: {
+    preCheck = (drv.preCheck or "") + ''
+      export NIX_GHC_PACKAGE_PATH_FOR_TEST=$PWD/dist/package.conf.inplace/:$packageConfDir:
+    '';
+  }) super.clash-prelude;
+
   # The test suite spawns a fresh `ghc` subprocess that loads CheckedLiterals
   # as a plugin. Point GHC_PACKAGE_PATH at the cabal inplace db so the
   # just-built library is visible.
