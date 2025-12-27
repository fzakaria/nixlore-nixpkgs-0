From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc9123: init at 9.12.3
Date: Sat, 27 Dec 2025 17:00:57 +0000
Message-ID: <474597.patch.f3958665b8cf@nixpkgs.nixlore.dev>
In-Reply-To: <474597@nixpkgs.nixlore.dev>
References: <474597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474597/commits/f3958665b8cfea97fc061fe0b3b4be1b1101542b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haskell.org/ghc/blog/20251227-ghc-9.12.3-released.html

haskell.packages.ghc9123.interpolate: fix eval
---
 pkgs/development/compilers/ghc/9.12.3.nix           |  4 ++++
 .../haskell-modules/configuration-ghc-9.12.x.nix    |  4 +---
 pkgs/top-level/haskell-packages.nix                 | 13 +++++++++++++
 pkgs/top-level/release-haskell.nix                  |  8 +++++++-
 4 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/9.12.3.nix

diff --git a/pkgs/development/compilers/ghc/9.12.3.nix b/pkgs/development/compilers/ghc/9.12.3.nix
new file mode 100644
index 000000000000..87301e687994
--- /dev/null
+++ b/pkgs/development/compilers/ghc/9.12.3.nix
@@ -0,0 +1,4 @@
+import ./common-hadrian.nix {
+  version = "9.12.3";
+  sha256 = "209023906ce460e5288c9844b728a7f704868269489dc724ed097da550f6e869";
+}
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 9b6a04bd8b82..ac8236573eb9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -126,7 +126,5 @@ with haskellLib;
   # Test failure because of GHC bug:
   #   https://gitlab.haskell.org/ghc/ghc/-/issues/25937
   #   https://github.com/sol/interpolate/issues/20
-  interpolate =
-    assert super.ghc.version == "9.12.2";
-    dontCheck super.interpolate;
+  interpolate = dontCheckIf (lib.versionOlder self.ghc.version "9.12.3") super.interpolate;
 }
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index bb2248b269bd..e6fa3f035b80 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -178,6 +178,14 @@ in
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
+      ghc9123 = callPackage ../development/compilers/ghc/9.12.3.nix {
+        bootPkgs =
+          # No suitable bindist packaged yet
+          bb.packages.ghc9103;
+        inherit (buildPackages.python3Packages) sphinx;
+        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
+        inherit buildTargetLlvmPackages llvmPackages;
+      };
       ghc912 = compiler.ghc9122;
       ghc9141 = callPackage ../development/compilers/ghc/9.14.1.nix {
         bootPkgs =
@@ -289,6 +297,11 @@ in
         ghc = bh.compiler.ghc9122;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
       };
+      ghc9123 = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.ghc9123;
+        ghc = bh.compiler.ghc9123;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
+      };
       ghc912 = packages.ghc9122;
       ghc9141 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc9141;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index f803f7f47dc3..67f379febf5b 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -68,7 +68,8 @@ let
     ghc984
     ghc9102
     ghc9103
-    ghc9122
+    ghc9122 # TODO(@sternenseemann): drop
+    ghc9123
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
@@ -540,6 +541,7 @@ let
       Cabal_3_10_3_0 = lib.subtractLists [
         # time < 1.13 conflicts with time == 1.14.*
         compilerNames.ghc9122
+        compilerNames.ghc9123
       ] released;
       Cabal_3_12_1_0 = released;
       Cabal_3_14_2_0 = released;
@@ -558,6 +560,7 @@ let
         compilerNames.ghc9102
         compilerNames.ghc9103
         compilerNames.ghc9122
+        compilerNames.ghc9123
       ] released;
       hpack = released;
       hsdns = released;
@@ -570,9 +573,11 @@ let
       ghc-lib-parser-ex = released;
       ghc-source-gen = lib.subtractLists [
         compilerNames.ghc9122
+        compilerNames.ghc9123
       ] released;
       ghc-tags = lib.subtractLists [
         compilerNames.ghc9122
+        compilerNames.ghc9123
       ] released;
       hashable = released;
       primitive = released;
@@ -585,6 +590,7 @@ let
         compilerNames.ghc9102
         compilerNames.ghc9103
         compilerNames.ghc9122
+        compilerNames.ghc9123
       ] released;
     })
     {
