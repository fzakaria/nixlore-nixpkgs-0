From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] haskellPackages.clashilator: unbreak with upstream Cabal 3.14 patches
Date: Sun, 06 Dec 2026 17:00:15 +0000
Message-ID: <598371.patch.9783e2e9f7c2@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/9783e2e9f7c280152d2b66e683178654441c13a3
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  | 28 +++++++++++++++++++
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../haskell-modules/hackage-packages.nix      |  2 --
 3 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9c793c83d045..6e974e762afd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2524,6 +2524,34 @@ with haskellLib;
     hash = "sha256-5BDh1ri2eNSmnrzhUgMifiaMzzACyaMvIBc6fJ9UuzY=";
   }) super.ghc-typelits-natnormalise;
 
+  # 2026-12-07: Cabal >= 3.14 support is merged upstream, but not released on Hackage yet
+  # https://github.com/gergoerdi/clashilator/pull/3
+  clashilator = lib.pipe super.clashilator [
+    (appendPatches [
+      (fetchpatch {
+        name = "clashilator-cabal-compat-prep.patch";
+        url = "https://github.com/gergoerdi/clashilator/commit/b4c3f92c92323371459742910269fa83e64b4741.patch";
+        excludes = [ "package.yaml" ];
+        hash = "sha256-i40K75Fy7RW4jCcUjbdEvp9JAlyPkNVlv0D/ytWrFd0=";
+      })
+      (fetchpatch {
+        name = "clashilator-cabal-3.14.patch";
+        url = "https://github.com/gergoerdi/clashilator/commit/4c5537fa04638b6939bf8eb3fc7d4c540137da9d.patch";
+        hash = "sha256-sG07hsvkHGY4WnMFPE76aqwbsaK61BG8xJwkiB8xAAQ=";
+      })
+    ])
+    # The sdist has no package.yaml, only the clashilator.cabal generated from it, so apply the
+    # package.yaml changes of the first patch and of
+    # https://github.com/gergoerdi/clashilator/commit/d6119a3d6b4a3df2ce9bd796cce6a6a6b661fd87
+    # to it. This fails once a release has them.
+    (overrideCabal (drv: {
+      prePatch = (drv.prePatch or "") + ''
+        substituteInPlace clashilator.cabal \
+          --replace-fail "Cabal >=3.2.1 && <3.9" "Cabal >=3.2.1 && <4.0, directory"
+      '';
+    }))
+  ];
+
   # 2025-08-06: Upper bounds on containers <0.7 and hedgehog < 1.5 too strict.
   hermes-json = doJailbreak super.hermes-json;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e6001a2e7aee..099302d05898 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -826,7 +826,6 @@ broken-packages:
   - clash-systemverilog # failure in job https://hydra.nixos.org/build/273453889 at 2024-10-01
   - clash-verilog # failure in job https://hydra.nixos.org/build/273466517 at 2024-10-01
   - clash-vhdl # failure in job https://hydra.nixos.org/build/273460098 at 2024-10-01
-  - clashilator # failure in job https://hydra.nixos.org/build/273442437 at 2024-10-01
   - ClassLaws # failure in job https://hydra.nixos.org/build/233243019 at 2023-09-02
   - classy-effects-base # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/237233636 at 2023-10-21
   - classy-influxdb-simple # failure in job https://hydra.nixos.org/build/233253418 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0b4815725d33..a02dd3dda8d5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -148926,9 +148926,7 @@ self: {
       ];
       description = "Automated Clash to Verilator bridge";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "clashilator";
-      broken = true;
     }
   ) { };
 
