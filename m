From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.circuit-notation: unbreak, builds again
Date: Mon, 07 Dec 2026 01:49:01 +0000
Message-ID: <598547.patch.2bdbbc0afca5@nixpkgs.nixlore.dev>
In-Reply-To: <598547@nixpkgs.nixlore.dev>
References: <598547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598547/commits/2bdbbc0afca5f98321fd6a13e4d49e55186ae046
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml    | 1 -
 .../configuration-hackage2nix/transitive-broken.yaml         | 3 ---
 pkgs/development/haskell-modules/hackage-packages.nix        | 5 -----
 3 files changed, 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e6001a2e7aee..cedfac5a8537 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -808,7 +808,6 @@ broken-packages:
   - cipher-des # failure in job https://hydra.nixos.org/build/233232112 at 2023-09-02
   - circle # failure in job https://hydra.nixos.org/build/252722965 at 2024-03-16
   - circlehs # failure in job https://hydra.nixos.org/build/233246591 at 2023-09-02
-  - circuit-notation # failure in job https://hydra.nixos.org/build/309812708 at 2025-10-15
   - citeproc-hs # failure in job https://hydra.nixos.org/build/233254388 at 2023-09-02
   - cj-token # failure in job https://hydra.nixos.org/build/233253928 at 2023-09-02
   - cjk # failure in job https://hydra.nixos.org/build/233258734 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 22be9bce591c..5ec8d65d5303 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -459,9 +459,6 @@ dont-distribute-packages:
  - claferwiki
  - clash
  - clash-lib-hedgehog
- - clash-protocols
- - clash-protocols-base
- - clash-vexriscv
  - classify-frog
  - classy-effects
  - classy-effects-th
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21798ef04aec..34aa9ff4f114 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -146628,8 +146628,6 @@ self: {
       ];
       description = "Source plugin for manipulating circuits in Clash using arrow notation";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -148542,7 +148540,6 @@ self: {
       ];
       description = "a battery-included library for (dataflow) protocols";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -148578,7 +148575,6 @@ self: {
       ];
       description = "Internal support package for clash-protocols; use clash-protocols instead";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -148875,7 +148871,6 @@ self: {
       ];
       description = "VexRiscv CPU core for use in Clash designs";
       license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
