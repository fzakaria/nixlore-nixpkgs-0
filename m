From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.ice40-prim: unbreak with upstream bounds patches
Date: Mon, 07 Dec 2026 14:36:09 +0000
Message-ID: <598783.patch.560bfd3821f1@nixpkgs.nixlore.dev>
In-Reply-To: <598783@nixpkgs.nixlore.dev>
References: <598783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598783/commits/560bfd3821f1cb2d887c933b9b6df49ab3938b65
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix      | 15 +++++++++++++++
 .../configuration-hackage2nix/broken.yaml         |  1 -
 .../transitive-broken.yaml                        |  1 -
 .../haskell-modules/hackage-packages.nix          |  3 ---
 4 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 064060575dc4..8107aad94178 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -333,6 +333,21 @@ with haskellLib;
   # https://codeberg.org/fgaz/changelog-d/pulls/27
   changelog-d = doJailbreak super.changelog-d;
 
+  # 2026-12-07: Allow clash-prelude 1.10 (unreleased upstream) and base 4.21
+  # https://github.com/standardsemiconductor/ice40-prim/pull/16
+  ice40-prim = appendPatches [
+    (fetchpatch {
+      name = "ice40-prim-update-bounds.patch";
+      url = "https://github.com/standardsemiconductor/ice40-prim/commit/44eba523d1fdb4e823750fc05625d65ac4687c03.patch";
+      hash = "sha256-VQnAlzLE68NB7h69vKBQbfMSeaVGEa0ZWzf5V8xWyw8=";
+    })
+    (fetchpatch {
+      name = "ice40-prim-base-4.21.patch";
+      url = "https://github.com/standardsemiconductor/ice40-prim/commit/14730b5d27d0be3ea6c7e1b6cf2962b57494e052.patch";
+      hash = "sha256-CPQbJ6/AY0vbDVat638I+1uk5g3FeUKV5zg/QYTYuyc=";
+    })
+  ] super.ice40-prim;
+
   # 2026-12-07: Allow base 4.21 and clash-prelude 1.10
   # https://github.com/standardsemiconductor/lion/pull/26
   lion = appendPatch (fetchpatch {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e6001a2e7aee..b56fd81e2f8a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3204,7 +3204,6 @@ broken-packages:
   - ib-api # failure in job https://hydra.nixos.org/build/233223054 at 2023-09-02
   - iban # failure in job https://hydra.nixos.org/build/233236424 at 2023-09-02
   - ical # failure in job https://hydra.nixos.org/build/233200229 at 2023-09-02
-  - ice40-prim # failure in job https://hydra.nixos.org/build/309814812 at 2025-10-15
   - icepeak # failure in job https://hydra.nixos.org/build/233242326 at 2023-09-02
   - icfpc2020-galaxy # failure in job https://hydra.nixos.org/build/233208746 at 2023-09-02
   - IcoGrid # failure in job https://hydra.nixos.org/build/233202038 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 22be9bce591c..c607ee5766d3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -2094,7 +2094,6 @@ dont-distribute-packages:
  - linnet-aeson
  - linnet-conduit
  - lio-eci11
- - lion
  - liquid-base
  - liquid-bytestring
  - liquid-containers
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21798ef04aec..c33d99900ad2 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -394703,8 +394703,6 @@ self: {
       ];
       description = "Lattice iCE40 Primitive IP";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -452210,7 +452208,6 @@ self: {
       ];
       description = "RISC-V Core";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
