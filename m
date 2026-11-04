From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.botan-low: drop obsolete aarch64 test skips
Date: Wed, 04 Nov 2026 01:27:51 +0000
Message-ID: <582944.patch.69fd7d5e20cd@nixpkgs.nixlore.dev>
In-Reply-To: <582944@nixpkgs.nixlore.dev>
References: <582944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582944/commits/69fd7d5e20cd87dbd3a380e1837b1017b598711b
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-arm.nix        | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index faa5ce5d223d..c124a4e5fc1f 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -124,19 +124,3 @@ self: super:
   # android is not currently allowed as 'supported-platforms' by hackage2nix
   android-activity = unmarkBroken super.android-activity;
 }
-// lib.optionalAttrs (with pkgs.stdenv.hostPlatform; !isDarwin) {
-  # 2026-01-09: RNG tests that need rng-instruction support fail on NixOS's
-  #             aarch64-linux build infrastructure
-  botan-low = overrideCabal (drv: {
-    testFlags =
-      drv.testFlags or [ ]
-      ++ (lib.concatMap (x: [ "--skip" ] ++ [ x ]) [
-        # botan-low-rng-tests
-        "/rdrand/rngInit/"
-        "/rdrand/rngGet/"
-        "/rdrand/rngReseed/"
-        "/rdrand/rngReseedFromRNGCtx/"
-        "/rdrand/rngAddEntropy/"
-      ]);
-  }) super.botan-low;
-}
