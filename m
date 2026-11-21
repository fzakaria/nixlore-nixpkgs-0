From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] haskell.packages.ghc914.ghc-exactprint: override source in place
Date: Sat, 21 Nov 2026 12:32:59 +0000
Message-ID: <591265.patch.7c1cd44e2a94@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7c1cd44e2a94def096cae639ed844348f4030c90
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the generated Hackage package set and set the ghc-exactprint 1.14.4.0
version and source hash in the GHC 9.14 override.
---
 .../configuration-ghc-9.14.x.nix              | 33 +++++++++++--------
 .../haskell-modules/hackage-packages.nix      |  6 ++--
 2 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 7599a94a9e04..bfbcf85aa598 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -84,19 +84,26 @@ with haskellLib;
   # Version upgrades
   #
 
-  ghc-exactprint_1_14_4_0 = addBuildDepends [
-    # cabal2nix drops conditional block: impl (ghc >= 9.14)
-    self.containers
-    self.Diff
-    self.directory
-    self.filepath
-    self.ghc-paths
-    self.silently
-    self.syb
-    self.HUnit
-  ] super.ghc-exactprint_1_14_4_0;
-
-  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_4_0;
+  ghc-exactprint = doDistribute (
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
+        overrideCabal (drv: {
+          version = "1.14.4.0";
+          sha256 = "0s504pwqd5h488v9gp5sfwk0y0r89myr83vlmcs8cjhbnq5hkfb4";
+        }) super.ghc-exactprint_1_14_3_0
+      )
+  );
   ghc-lib = doDistribute self.ghc-lib_9_14_1_20251220;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_14_1_20251220;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21798ef04aec..10a229090ba5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -272474,7 +272474,7 @@ self: {
     }
   ) { };
 
-  ghc-exactprint_1_14_4_0 = callPackage (
+  ghc-exactprint_1_14_3_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -272487,8 +272487,8 @@ self: {
     }:
     mkDerivation {
       pname = "ghc-exactprint";
-      version = "1.14.4.0";
-      sha256 = "0s504pwqd5h488v9gp5sfwk0y0r89myr83vlmcs8cjhbnq5hkfb4";
+      version = "1.14.3.0";
+      sha256 = "11kmxnlrs3axz2bsnhxdljhc6pg1pfdbwb53lpklzqrssbrnw6p6";
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [
