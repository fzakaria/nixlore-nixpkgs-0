From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] haskell.packages.ghc914.skeletest: fix ambiguous Seq.toList
Date: Sat, 21 Nov 2026 12:33:00 +0000
Message-ID: <591265.patch.9bb06baca5b1@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/9bb06baca5b17c188123454a61b7079883aff3a4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.14.2 bundles containers 0.8, whose Data.Sequence exports toList. Hide that export where skeletest already imports Data.Foldable under the same qualifier. This lets toml-reader run its tests and unblocks weeder.
---
 .../haskell-modules/configuration-ghc-9.14.x.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index bfbcf85aa598..3ddca40212df 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -128,6 +128,15 @@ with haskellLib;
   ormolu = doDistribute self.ormolu_0_9_0_0;
   fourmolu = doDistribute self.fourmolu_0_21_0_0;
 
+  # With containers 0.8, Data.Sequence and Data.Foldable both export toList.
+  skeletest = overrideCabal (drv: {
+    postPatch = drv.postPatch or "" + ''
+      substituteInPlace src/Skeletest/Internal/{CLI,Snapshot,Spec/Tree}.hs \
+        --replace-fail 'import Data.Sequence qualified as Seq' \
+          'import Data.Sequence qualified as Seq hiding (toList)'
+    '';
+  }) super.skeletest;
+
   inherit
     (
       let
