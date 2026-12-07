From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.clash-finite: unbreak with upstream bounds patch
Date: Mon, 07 Dec 2026 14:56:49 +0000
Message-ID: <598789.patch.583f6aaeff3c@nixpkgs.nixlore.dev>
In-Reply-To: <598789@nixpkgs.nixlore.dev>
References: <598789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598789/commits/583f6aaeff3cb62db54456a342d398b733b8f3c4
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix  | 7 +++++++
 .../haskell-modules/configuration-hackage2nix/broken.yaml  | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix      | 2 --
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c80b330f3ff2..e1dd4c6ffbad 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -333,6 +333,13 @@ with haskellLib;
   # https://codeberg.org/fgaz/changelog-d/pulls/27
   changelog-d = doJailbreak super.changelog-d;
 
+  # 2026-12-07: Allow clash-prelude 1.10, GHC 9.12 and the current typelits plugins
+  # https://github.com/kleinreact/clash-finite/pull/1
+  clash-finite = appendPatch (fetchpatch {
+    url = "https://github.com/kleinreact/clash-finite/commit/9adee8bcb1c0d16e855ee8b20c4da23e329193be.patch";
+    hash = "sha256-7QNYLNSeuz34TvXJ2D1l/xLxyX2eqJvG2qZ1AR1h2hc=";
+  }) super.clash-finite;
+
   # 2026-12-01: Allow Cabal-syntax 3.14, bundled with GHC 9.12
   # https://github.com/phadej/spdx/issues/64
   spdx = doJailbreak super.spdx;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e6001a2e7aee..54fe1338e440 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -819,7 +819,6 @@ broken-packages:
   - clanki # failure in job https://hydra.nixos.org/build/233196970 at 2023-09-02
   - clarifai # failure in job https://hydra.nixos.org/build/233229480 at 2023-09-02
   - CLASE # failure in job https://hydra.nixos.org/build/233234459 at 2023-09-02
-  - clash-finite # failure in job https://hydra.nixos.org/build/295092297 at 2025-04-22
   - clash-multisignal # failure in job https://hydra.nixos.org/build/273463331 at 2024-10-01
   - clash-prelude-quickcheck # failure in job https://hydra.nixos.org/build/273453747 at 2024-10-01
   - Clash-Royale-Hack-Cheats # failure in job https://hydra.nixos.org/build/233216034 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21798ef04aec..59229c34e618 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -147862,8 +147862,6 @@ self: {
       ];
       description = "A class for types with only finitely many inhabitants";
       license = lib.meta.getLicenseFromSpdxId "MIT";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
