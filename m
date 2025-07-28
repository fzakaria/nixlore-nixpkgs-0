From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] haskellPackages.Unique: update overrides for Unique >= 4.8
Date: Mon, 28 Jul 2025 23:02:16 +0000
Message-ID: <429212.patch.1b9fd39905b0@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/1b9fd39905b070a98d0d7b3d4f904f747adb4daa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite has been fixed, but the new version has incorrect bounds.
---
 .../haskell-modules/configuration-common.nix  | 22 ++++---------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 02ce92a22686..b0a9884c8e98 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2209,24 +2209,10 @@ with haskellLib;
   # test suite requires stack to run, https://github.com/dino-/photoname/issues/24
   photoname = dontCheck super.photoname;
 
-  # Upgrade of unordered-containers in Stackage causes ordering-sensitive test to fail
-  # https://github.com/commercialhaskell/stackage/issues/6366
-  # https://github.com/kapralVV/Unique/issues/9
-  # Too strict bounds on hashable
-  # https://github.com/kapralVV/Unique/pull/10
-  Unique = warnAfterVersion "0.4.7.9" (
-    overrideCabal (drv: {
-      testFlags = [
-        "--skip"
-        "/Data.List.UniqueUnsorted.removeDuplicates/removeDuplicates: simple test/"
-        "--skip"
-        "/Data.List.UniqueUnsorted.repeatedBy,repeated,unique/unique: simple test/"
-        "--skip"
-        "/Data.List.UniqueUnsorted.repeatedBy,repeated,unique/repeatedBy: simple test/"
-      ]
-      ++ drv.testFlags or [ ];
-    }) super.Unique
-  );
+  # Too strict bounds on
+  # QuickCheck (<2.15): https://github.com/kapralVV/Unique/issues/12
+  # hashable (<1.5): https://github.com/kapralVV/Unique/issues/11#issuecomment-3088832168
+  Unique = doJailbreak super.Unique;
 
   # https://github.com/AndrewRademacher/aeson-casing/issues/8
   aeson-casing = warnAfterVersion "0.2.0.0" (
