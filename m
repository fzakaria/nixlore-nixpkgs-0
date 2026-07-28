From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules: remove usage of `with`
Date: Tue, 28 Jul 2026 19:03:05 +0000
Message-ID: <546793.patch.9d52526d9760@nixpkgs.nixlore.dev>
In-Reply-To: <546793@nixpkgs.nixlore.dev>
References: <546793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546793/commits/9d52526d976073c42754a9307b52792fdb15a473
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-arm.nix     |  8 +++--
 .../haskell-modules/configuration-common.nix  | 31 ++++++++++++++++--
 .../haskell-modules/configuration-darwin.nix  | 15 ++++++---
 .../configuration-ghc-9.10.x.nix              | 19 +++++------
 .../configuration-ghc-9.12.x.nix              | 12 +++++--
 .../configuration-ghc-9.14.x.nix              | 12 +++++--
 .../configuration-ghc-9.16.x.nix              |  5 ---
 .../configuration-ghc-9.4.x.nix               | 15 +++++++--
 .../configuration-ghc-9.6.x.nix               | 16 ++++++++--
 .../configuration-ghc-9.8.x.nix               | 21 ++++++------
 .../configuration-ghcjs-9.x.nix               | 10 ++++--
 .../haskell-modules/configuration-microhs.nix | 10 ++++--
 .../haskell-modules/configuration-nix.nix     | 32 +++++++++++++++++--
 .../configuration-tensorflow.nix              |  5 +--
 .../haskell-modules/configuration-windows.nix |  8 +++--
 15 files changed, 163 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index faa5ce5d223d..a50ffbd70ee8 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -23,10 +23,14 @@
 
 let
   inherit (pkgs) lib;
+  inherit (haskellLib)
+    dontCheck
+    dontHaddock
+    overrideCabal
+    unmarkBroken
+    ;
 in
 
-with haskellLib;
-
 self: super:
 {
   # COMMON ARM OVERRIDES
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 30c7a6d49829..4a7f48e57e8e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -15,7 +15,34 @@ self: super:
 
 let
   inherit (pkgs) fetchpatch lib;
-  inherit (lib) throwIfNot versionOlder;
+  inherit (lib) versionOlder;
+
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    addBuildTool
+    addBuildTools
+    addExtraLibrary
+    addTestToolDepends
+    appendConfigureFlag
+    appendConfigureFlags
+    appendPatch
+    appendPatches
+    disableCabalFlag
+    disableHardening
+    disableLibraryProfiling
+    disableParallelBuilding
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontCheckIf
+    dontDistribute
+    enableCabalFlag
+    markBroken
+    overrideCabal
+    overrideSrc
+    unmarkBroken
+    ;
 
   warnAfterVersion =
     ver: pkg:
@@ -25,8 +52,6 @@ let
 
 in
 
-with haskellLib;
-
 # To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead.
 {
   # Make sure that Cabal_* can be built as-is
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index bdab68723322..61e8758b876d 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -3,11 +3,18 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) lib darwin;
+  inherit (pkgs) lib;
+  inherit (haskellLib)
+    addBuildDepend
+    addExtraLibrary
+    addTestToolDepends
+    appendConfigureFlag
+    appendPatch
+    disableCabalFlag
+    dontCheck
+    overrideCabal
+    ;
 in
-
-with haskellLib;
-
 self: super:
 (
   {
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index adf516e84147..25c759e93efa 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -2,19 +2,20 @@
 
 self: super:
 
-with haskellLib;
-
 let
   inherit (pkgs) lib;
 
-  warnAfterVersion =
-    ver: pkg:
-    lib.warnIf (lib.versionOlder ver
-      super.${pkg.pname}.version
-    ) "override for haskell.packages.ghc910.${pkg.pname} may no longer be needed" pkg;
-
+  inherit (haskellLib)
+    addBuildDepends
+    appendConfigureFlags
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontDistribute
+    markBroken
+    overrideCabal
+    ;
 in
-
 {
   # Disable GHC core libraries
   array = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 37eec6f9f12a..56466a5d770c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -5,6 +5,15 @@ self: super:
 let
   inherit (pkgs) lib;
 
+  inherit (haskellLib)
+    addBuildDepends
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontCheckIf
+    overrideCabal
+    ;
+
   warnAfterVersion =
     ver: pkg:
     lib.warnIf (lib.versionOlder ver
@@ -12,9 +21,6 @@ let
     ) "override for haskell.packages.ghc912.${pkg.pname} may no longer be needed" pkg;
 
 in
-
-with haskellLib;
-
 {
   # Disable GHC core libraries
   array = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 1946ceb26a0c..e83eab6ad3d7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -5,6 +5,15 @@ self: super:
 let
   inherit (pkgs) lib;
 
+  inherit (haskellLib)
+    addBuildDepends
+    appendPatches
+    doDistribute
+    doJailbreak
+    dontCheck
+    unmarkBroken
+    ;
+
   warnAfterVersion =
     ver: pkg:
     lib.warnIf (lib.versionOlder ver
@@ -12,9 +21,6 @@ let
     ) "override for haskell.packages.ghc912.${pkg.pname} may no longer be needed" pkg;
 
 in
-
-with haskellLib;
-
 {
   # Disable GHC core libraries
   array = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
index 625165fd46a0..f9641cb254c8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
@@ -1,10 +1,5 @@
 { pkgs, haskellLib }:
 
-let
-  inherit (pkgs) lib;
-
-in
-
 self: super: {
   # Disable GHC core libraries
   array = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 36bbe2539b5d..34accaff9557 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -1,10 +1,21 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) fetchpatch lib;
+  inherit (pkgs) lib;
+
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontHaddock
+    markBroken
+    overrideCabal
+    unmarkBroken
+    ;
 in
 
-with haskellLib;
 self: super: {
   # Disable GHC core libraries.
   array = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 5f16c45e9118..87dd820a3c9d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -2,11 +2,23 @@
 
 self: super:
 
-with haskellLib;
-
 let
   inherit (pkgs) lib;
 
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    appendConfigureFlag
+    appendPatch
+    appendPatches
+    doDistribute
+    doJailbreak
+    dontCheck
+    markUnbroken
+    overrideCabal
+    unmarkBroken
+    ;
+
   warnAfterVersion =
     ver: pkg:
     lib.warnIf (lib.versionOlder ver
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 9150d4031bc7..ea0e929e9764 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -2,22 +2,21 @@
 
 self: super:
 
-with haskellLib;
-
 let
-  inherit (pkgs.stdenv.hostPlatform) isDarwin;
   inherit (pkgs) lib;
 
-  warnAfterVersion =
-    ver: pkg:
-    lib.warnIf (lib.versionOlder ver
-      super.${pkg.pname}.version
-    ) "override for haskell.packages.ghc98.${pkg.pname} may no longer be needed" pkg;
-
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    appendConfigureFlag
+    appendPatch
+    doDistribute
+    doJailbreak
+    dontCheck
+    unmarkBroken
+    ;
 in
-
 {
-
   # Disable GHC core libraries.
   array = null;
   base = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 3d2268de643f..1b803ac099da 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -1,11 +1,15 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) lib;
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    appendPatch
+    doDistribute
+    overrideCabal
+    ;
 in
 
-with haskellLib;
-
 # cabal2nix doesn't properly add dependencies conditional on arch(javascript)
 
 (self: super: {
diff --git a/pkgs/development/haskell-modules/configuration-microhs.nix b/pkgs/development/haskell-modules/configuration-microhs.nix
index 09a8ec8aaf11..b970385389a8 100644
--- a/pkgs/development/haskell-modules/configuration-microhs.nix
+++ b/pkgs/development/haskell-modules/configuration-microhs.nix
@@ -1,7 +1,13 @@
 { pkgs, haskellLib }:
 
-with haskellLib;
-
+let
+  inherit (haskellLib)
+    addBuildDepends
+    markUnbroken
+    doDistribute
+    markBroken
+    ;
+in
 self: super: {
   # Disable MicroHs core libraries
   base = null;
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 870f2fac7cf2..a25ed7c8dfa3 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -30,10 +30,36 @@
 let
   inherit (pkgs) lib;
   canExecute = pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform;
-in
-
-with haskellLib;
 
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    addBuildTool
+    addBuildTools
+    addExtraLibraries
+    addExtraLibrary
+    addPkgconfigDepend
+    addPkgconfigDepends
+    addTestToolDepend
+    addTestToolDepends
+    appendConfigureFlag
+    appendConfigureFlags
+    appendPatch
+    disableCabalFlag
+    disableHardening
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontCheckIf
+    dontDistribute
+    enableCabalFlag
+    enableSeparateBinOutput
+    justStaticExecutables
+    overrideCabal
+    overrideSrc
+    unmarkBroken
+    ;
+in
 # All of the overrides in this set should look like:
 #
 #   foo = ... something involving super.foo ...
diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
index 078dd8e535bb..2e07c1e41891 100644
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ b/pkgs/development/haskell-modules/configuration-tensorflow.nix
@@ -1,7 +1,8 @@
 { pkgs, haskellLib }:
 
-with haskellLib;
-
+let
+  inherit (haskellLib) overrideCabal;
+in
 self: super:
 let
   # This contains updates to the dependencies, without which it would
diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
index 735a55ca4068..6b7d3370df38 100644
--- a/pkgs/development/haskell-modules/configuration-windows.nix
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -2,9 +2,13 @@
 
 let
   inherit (pkgs) fetchpatch lib;
-in
 
-with haskellLib;
+  inherit (haskellLib)
+    addBuildDepends
+    appendConfigureFlag
+    appendPatch
+    ;
+in
 
 (self: super: {
   # cabal2nix doesn't properly add dependencies conditional on os(windows)
