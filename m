From: "Bartlomiej Stefanski" <bartex00001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.checked-literals: add preCheck override to fix test suite
Date: Sun, 06 Dec 2026 13:02:06 +0000
Message-ID: <598303.patch.bdfbaf6c4859@nixpkgs.nixlore.dev>
In-Reply-To: <598303@nixpkgs.nixlore.dev>
References: <598303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598303/commits/bdfbaf6c485939ac710280fa47afc968d6734c18
X-GitHub-Login: bartlomiej-stefanski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml              |  1 -
 .../configuration-hackage2nix/transitive-broken.yaml   |  6 ------
 pkgs/development/haskell-modules/configuration-nix.nix | 10 ++++++++++
 pkgs/development/haskell-modules/hackage-packages.nix  |  8 --------
 4 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index c33bb7bdf31b..e6001a2e7aee 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -780,7 +780,6 @@ broken-packages:
   - check-cfg-ambiguity # failure in job https://hydra.nixos.org/build/233251852 at 2023-09-02
   - checked # failure in job https://hydra.nixos.org/build/233223182 at 2023-09-02
   - Checked # failure in job https://hydra.nixos.org/build/233257598 at 2023-09-02
-  - checked-literals # failure in job https://hydra.nixos.org/build/326308168 at 2026-04-12
   - checkmate # failure in job https://hydra.nixos.org/build/233248012 at 2023-09-02
   - chell-quickcheck # won't support QuickCheck >= 2.15 https://github.com/typeclasses/chell/issues/5#issuecomment-3152262118
   - chessica # failure in job https://hydra.nixos.org/build/307517327 at 2025-09-19
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index db9c27e49bd5..22be9bce591c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -458,15 +458,9 @@ dont-distribute-packages:
  - claferIG
  - claferwiki
  - clash
- - clash-ghc
- - clash-lib
  - clash-lib-hedgehog
- - clash-prelude
- - clash-prelude-hedgehog
  - clash-protocols
  - clash-protocols-base
- - clash-shake
- - clash-shockwaves
  - clash-vexriscv
  - classify-frog
  - classy-effects
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9d7e6b3b2ec6..9aebac738e9d 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1698,6 +1698,16 @@ builtins.intersectAttrs super {
     '';
   }) super.ghc-typelits-natnormalise;
 
+  # The test suite spawns a fresh `ghc` subprocess that loads CheckedLiterals
+  # as a plugin. Point GHC_PACKAGE_PATH at the cabal inplace db so the
+  # just-built library is visible.
+  # https://hydra.nixos.org/build/326308168
+  checked-literals = overrideCabal (drv: {
+    preCheck = (drv.preCheck or "") + ''
+      export NIX_GHC_PACKAGE_PATH_FOR_TEST="$PWD/dist/package.conf.inplace/:$packageConfDir:"
+    '';
+  }) super.checked-literals;
+
   # based on https://github.com/gibiansky/IHaskell/blob/aafeabef786154d81ab7d9d1882bbcd06fc8c6c4/release.nix
   ihaskell = overrideCabal (drv: {
     # ihaskell's cabal file forces building a shared executable, which we need
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 710176700f0f..21798ef04aec 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -143683,8 +143683,6 @@ self: {
       ];
       description = "GHC plugin for checked numeric literals";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -147960,7 +147958,6 @@ self: {
       executableHaskellDepends = [ base ];
       description = "Clash: a functional hardware description language - GHC frontend";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -148129,7 +148126,6 @@ self: {
       ];
       description = "Clash: a functional hardware description language - As a library";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "v16-upgrade-primitives";
     }
   ) { };
@@ -148393,7 +148389,6 @@ self: {
       ];
       description = "Clash: a functional hardware description language - Prelude library";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -148423,7 +148418,6 @@ self: {
       ];
       description = "Hedgehog Generators for clash-prelude";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -148624,7 +148618,6 @@ self: {
       ];
       description = "Shake rules for building Clash programs";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -148710,7 +148703,6 @@ self: {
       ];
       description = "Typed waveforms for Clash using the Surfer waveform viewer";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
