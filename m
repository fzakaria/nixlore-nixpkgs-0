From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] haskell.packages.ghc914.ghc-exactprint: fix build with GHC 9.14.2
Date: Sat, 21 Nov 2026 12:32:44 +0000
Message-ID: <591265.patch.089fc4ff53fb@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/089fc4ff53fb9f3aec660947e6bd34b4c8549f34
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.14.2 moved the SourceText of ActiveBefore/ActiveAfter into
ActivationAnn. Apply the pending upstream fix from
https://github.com/alanz/ghc-exactprint/pull/146.
---
 .../configuration-ghc-9.14.x.nix              | 35 +++++++++++++------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index c55a2caba085..b84c5939bae9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -84,17 +84,30 @@ with haskellLib;
   # Version upgrades
   #
 
-  ghc-exactprint_1_14_3_0 = addBuildDepends [
-    # cabal2nix drops conditional block: impl (ghc >= 9.14)
-    self.containers
-    self.Diff
-    self.directory
-    self.filepath
-    self.ghc-paths
-    self.silently
-    self.syb
-    self.HUnit
-  ] super.ghc-exactprint_1_14_3_0;
+  ghc-exactprint_1_14_3_0 =
+    addBuildDepends
+      [
+        # cabal2nix drops conditional block: impl (ghc >= 9.14)
+        self.containers
+        self.Diff
+        self.directory
+        self.filepath
+        self.ghc-paths
+        self.silently
+        self.syb
+        self.HUnit
+      ]
+      (
+        appendPatches [
+          # Adapt to the ActivationAnn/Activation changes in GHC 9.14.2
+          # https://github.com/alanz/ghc-exactprint/pull/146
+          (pkgs.fetchpatch {
+            name = "ghc-exactprint-ghc-9.14.2.patch";
+            url = "https://github.com/alanz/ghc-exactprint/commit/b952abe53adb0d0fbf1333cb6f9dc3a2abe67a6c.patch";
+            hash = "sha256-QkYopFRombbloO4IAGOPTqtyWX8vMLaTNbbdCIx/x+o=";
+          })
+        ] super.ghc-exactprint_1_14_3_0
+      );
 
   ghc-exactprint = doDistribute self.ghc-exactprint_1_14_3_0;
   ghc-lib = doDistribute self.ghc-lib_9_14_1_20251220;
