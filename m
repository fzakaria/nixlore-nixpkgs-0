From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.himari: unbreak
Date: Fri, 13 Nov 2026 04:53:33 +0000
Message-ID: <587511.patch.7a2f3b2bda54@nixpkgs.nixlore.dev>
In-Reply-To: <587511@nixpkgs.nixlore.dev>
References: <587511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587511/commits/7a2f3b2bda5429032440e1f586871f228e5cb0bc
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

himari 1.1.6.1 restricts its test dependency to sydtest <0.28, while the
package set has sydtest 0.31.0.0, so configure fails.
The code itself builds and passes its test suite with GHC 9.12.

Jailbreak it until himari 1.1.6.2, which drops the upper bound, reaches
the package set.
https://github.com/ncaq/himari/commit/594b2537ca0d90eeb8dba8ab7122276f723b628f

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/development/haskell-modules/configuration-common.nix     | 4 ++++
 .../haskell-modules/configuration-hackage2nix/broken.yaml     | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix         | 2 --
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 905a4149a91d..b9952735bc70 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -354,6 +354,10 @@ with haskellLib;
   # https://codeberg.org/fgaz/changelog-d/pulls/27
   changelog-d = doJailbreak super.changelog-d;
 
+  # 2026-11-13: Allow sydtest 0.31, fixed upstream in himari 1.1.6.2
+  # https://github.com/ncaq/himari/commit/594b2537ca0d90eeb8dba8ab7122276f723b628f
+  himari = doJailbreak super.himari;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index c33bb7bdf31b..e17a624fbc52 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2752,7 +2752,6 @@ broken-packages:
   - highWaterMark # failure in job https://hydra.nixos.org/build/233244731 at 2023-09-02
   - hikchr # failure in job https://hydra.nixos.org/build/295094234 at 2025-04-22
   - hills # failure in job https://hydra.nixos.org/build/233215201 at 2023-09-02
-  - himari # failure in job https://hydra.nixos.org/build/320159405 at 2026-01-26
   - himg # failure in job https://hydra.nixos.org/build/233213810 at 2023-09-02
   - hindley-milner # failure in job https://hydra.nixos.org/build/233195252 at 2023-09-02
   - hindley-milner-type-check # failure in job https://hydra.nixos.org/build/233216545 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a092f146ed52..daa1b86cb5b8 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -340193,9 +340193,7 @@ self: {
       testToolDepends = [ hlint ];
       description = "A standard library for Haskell as an alternative to rio";
       license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "example-anomaly-monitor";
-      broken = true;
     }
   ) { };
 
