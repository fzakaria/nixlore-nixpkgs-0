From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] haskell.packages.ghc914.ghc-exactprint: 1.14.3.0 -> 1.14.4.0
Date: Sat, 21 Nov 2026 12:32:48 +0000
Message-ID: <591265.patch.7f22a3ac104a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7f22a3ac104a2134ee32c0a23600b7dfad72d1a4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.14.4.0 supports GHC 9.14.2, so we no longer need the patch
from https://github.com/alanz/ghc-exactprint/pull/146. Upstream merged
a different fix in https://github.com/alanz/ghc-exactprint/pull/160.
---
 .../configuration-ghc-9.14.x.nix              | 37 ++++++-------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 282d5bdfa8ce..7599a94a9e04 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -84,32 +84,19 @@ with haskellLib;
   # Version upgrades
   #
 
-  ghc-exactprint_1_14_3_0 =
-    addBuildDepends
-      [
-        # cabal2nix drops conditional block: impl (ghc >= 9.14)
-        self.containers
-        self.Diff
-        self.directory
-        self.filepath
-        self.ghc-paths
-        self.silently
-        self.syb
-        self.HUnit
-      ]
-      (
-        appendPatches [
-          # Adapt to the ActivationAnn/Activation changes in GHC 9.14.2
-          # https://github.com/alanz/ghc-exactprint/pull/146
-          (pkgs.fetchpatch {
-            name = "ghc-exactprint-ghc-9.14.2.patch";
-            url = "https://github.com/alanz/ghc-exactprint/commit/b952abe53adb0d0fbf1333cb6f9dc3a2abe67a6c.patch";
-            hash = "sha256-QkYopFRombbloO4IAGOPTqtyWX8vMLaTNbbdCIx/x+o=";
-          })
-        ] super.ghc-exactprint_1_14_3_0
-      );
+  ghc-exactprint_1_14_4_0 = addBuildDepends [
+    # cabal2nix drops conditional block: impl (ghc >= 9.14)
+    self.containers
+    self.Diff
+    self.directory
+    self.filepath
+    self.ghc-paths
+    self.silently
+    self.syb
+    self.HUnit
+  ] super.ghc-exactprint_1_14_4_0;
 
-  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_3_0;
+  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_4_0;
   ghc-lib = doDistribute self.ghc-lib_9_14_1_20251220;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_14_1_20251220;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
