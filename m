From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.risc-v: unbreak with upstream bound patch
Date: Mon, 07 Dec 2026 15:31:23 +0000
Message-ID: <598804.patch.efdf4eff913a@nixpkgs.nixlore.dev>
In-Reply-To: <598804@nixpkgs.nixlore.dev>
References: <598804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598804/commits/efdf4eff913a8ca7f4e3f93797842f3fa5fe4e09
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
index b4c30311b33d..e8837062ec62 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -333,6 +333,13 @@ with haskellLib;
   # https://codeberg.org/fgaz/changelog-d/pulls/27
   changelog-d = doJailbreak super.changelog-d;
 
+  # 2026-12-07: Allow clash-prelude 1.10
+  # https://github.com/strake/risc-v.hs/pull/1
+  risc-v = appendPatch (fetchpatch {
+    url = "https://github.com/strake/risc-v.hs/commit/309ff169ff4d0553edb665a9d37fc9a7a44208eb.patch";
+    hash = "sha256-LxiQAjjNcbn6AZMlHXD5F7/fQiH7UJ5fA7d9eig3MYE=";
+  }) super.risc-v;
+
   # 2026-12-01: Allow Cabal-syntax 3.14, bundled with GHC 9.12
   # https://github.com/phadej/spdx/issues/64
   spdx = doJailbreak super.spdx;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e6001a2e7aee..2d1dc1843940 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5338,7 +5338,6 @@ broken-packages:
   - rigel-viz # failure in job https://hydra.nixos.org/build/233251060 at 2023-09-02
   - ring-buffers # failure in job https://hydra.nixos.org/build/233259860 at 2023-09-02
   - rings # failure in job https://hydra.nixos.org/build/252730924 at 2024-03-16
-  - risc-v # 2026-03-12 (too strict bound on clash-prelude)
   - riscv-isa # failure in job https://hydra.nixos.org/build/233192811 at 2023-09-02
   - risk-weaver # failure in job https://hydra.nixos.org/build/295096664 at 2025-04-22
   - rison # failure in job https://hydra.nixos.org/build/233231694 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21798ef04aec..117579731533 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -618446,8 +618446,6 @@ self: {
       ];
       description = "RISC-V";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
