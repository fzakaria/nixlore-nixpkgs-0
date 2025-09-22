From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] haskell.compiler: make krank ignore informational issue references
Date: Mon, 22 Sep 2025 12:33:07 +0000
Message-ID: <445213.patch.e1831c312a5c@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/e1831c312a5c74ca096502f00c559781e2ce664c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of the links to issues in pkgs/development/compilers/ghc note
historical issues we need to workaround for outdated versions of GHC
or note related discussion. Them being closed is not actionable in many
cases so I have marked them with krank:ignore-line, so they don't show
up in reports generated using krank.
---
 .../compilers/ghc/9.0.2-binary.nix            |  2 +-
 .../compilers/ghc/9.2.4-binary.nix            |  2 +-
 .../compilers/ghc/9.6.3-binary.nix            |  2 +-
 .../compilers/ghc/9.8.4-binary.nix            |  2 +-
 .../compilers/ghc/common-hadrian.nix          | 22 ++++++++++---------
 .../ghc/common-make-native-bignum.nix         | 16 +++++++-------
 pkgs/top-level/haskell-packages.nix           |  2 +-
 7 files changed, 25 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.0.2-binary.nix b/pkgs/development/compilers/ghc/9.0.2-binary.nix
index e99a7fe331c8..8a301d40edd7 100644
--- a/pkgs/development/compilers/ghc/9.0.2-binary.nix
+++ b/pkgs/development/compilers/ghc/9.0.2-binary.nix
@@ -477,7 +477,7 @@ stdenv.mkDerivation {
   # GHC cannot currently produce outputs that are ready for `-pie` linking.
   # Thus, disable `pie` hardening, otherwise `recompile with -fPIE` errors appear.
   # See:
-  # * https://github.com/NixOS/nixpkgs/issues/129247
+  # * https://github.com/NixOS/nixpkgs/issues/129247 krank:ignore-line
   # * https://gitlab.haskell.org/ghc/ghc/-/issues/19580
   hardeningDisable = [ "pie" ];
 
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index 2031babd4ebb..09dfc715f656 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -441,7 +441,7 @@ stdenv.mkDerivation {
   # GHC cannot currently produce outputs that are ready for `-pie` linking.
   # Thus, disable `pie` hardening, otherwise `recompile with -fPIE` errors appear.
   # See:
-  # * https://github.com/NixOS/nixpkgs/issues/129247
+  # * https://github.com/NixOS/nixpkgs/issues/129247 krank:ignore-line
   # * https://gitlab.haskell.org/ghc/ghc/-/issues/19580
   hardeningDisable = [ "pie" ];
 
diff --git a/pkgs/development/compilers/ghc/9.6.3-binary.nix b/pkgs/development/compilers/ghc/9.6.3-binary.nix
index 814c188be2da..2c720917c7f2 100644
--- a/pkgs/development/compilers/ghc/9.6.3-binary.nix
+++ b/pkgs/development/compilers/ghc/9.6.3-binary.nix
@@ -420,7 +420,7 @@ stdenv.mkDerivation {
   # GHC cannot currently produce outputs that are ready for `-pie` linking.
   # Thus, disable `pie` hardening, otherwise `recompile with -fPIE` errors appear.
   # See:
-  # * https://github.com/NixOS/nixpkgs/issues/129247
+  # * https://github.com/NixOS/nixpkgs/issues/129247 krank:ignore-line
   # * https://gitlab.haskell.org/ghc/ghc/-/issues/19580
   hardeningDisable = [ "pie" ];
 
diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
index 11422665a057..1d5de11f2ae0 100644
--- a/pkgs/development/compilers/ghc/9.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.8.4-binary.nix
@@ -435,7 +435,7 @@ stdenv.mkDerivation {
   # GHC cannot currently produce outputs that are ready for `-pie` linking.
   # Thus, disable `pie` hardening, otherwise `recompile with -fPIE` errors appear.
   # See:
-  # * https://github.com/NixOS/nixpkgs/issues/129247
+  # * https://github.com/NixOS/nixpkgs/issues/129247 krank:ignore-line
   # * https://gitlab.haskell.org/ghc/ghc/-/issues/19580
   hardeningDisable = [ "pie" ];
 
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 9a0aa7f40401..442791788fb9 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -185,14 +185,14 @@
           || (lib.versionAtLeast version "9.8" && lib.versionOlder version "9.11");
       in
 
-      # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129
+      # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129 krank:ignore-line
       lib.optionals (lib.versionOlder version "9.6.7") [
         ./docs-sphinx-7.patch
       ]
       ++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.6.5") [
         # Fix aarch64-linux builds of 9.6.0 - 9.6.4.
         # Fixes a pointer type mismatch in the RTS.
-        # https://gitlab.haskell.org/ghc/ghc/-/issues/24348
+        # https://gitlab.haskell.org/ghc/ghc/-/issues/24348 krank:ignore-line
         (fetchpatch {
           name = "fix-incompatible-pointer-types.patch";
           url = "https://gitlab.haskell.org/ghc/ghc/-/commit/1e48c43483693398001bfb0ae644a3558bf6a9f3.diff";
@@ -211,8 +211,8 @@
           [
             # Determine size of time related types using hsc2hs instead of assuming CLong.
             # Prevents failures when e.g. stat(2)ing on 32bit systems with 64bit time_t etc.
-            # https://github.com/haskell/ghcup-hs/issues/1107
-            # https://gitlab.haskell.org/ghc/ghc/-/issues/25095
+            # https://github.com/haskell/ghcup-hs/issues/1107   krank:ignore-line
+            # https://gitlab.haskell.org/ghc/ghc/-/issues/25095 krank:ignore-line
             # Note that in normal situations this shouldn't be the case since nixpkgs
             # doesn't set -D_FILE_OFFSET_BITS=64 and friends (yet).
             (fetchpatch {
@@ -232,7 +232,7 @@
       ]
       ++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.8") [
         # Fix unlit being installed under a different name than is used in the
-        # settings file: https://gitlab.haskell.org/ghc/ghc/-/issues/23317
+        # settings file: https://gitlab.haskell.org/ghc/ghc/-/issues/23317 krank:ignore-line
         (fetchpatch {
           name = "ghc-9.6-fix-unlit-path.patch";
           url = "https://gitlab.haskell.org/ghc/ghc/-/commit/8fde4ac84ec7b1ead238cb158bbef48555d12af9.patch";
@@ -245,7 +245,7 @@
         #
         # These cause problems as they're not eliminated by GHC's dead code
         # elimination on aarch64-darwin. (see
-        # https://github.com/NixOS/nixpkgs/issues/140774 for details).
+        # https://github.com/NixOS/nixpkgs/issues/140774 for details). krank:ignore-line
         (
           if lib.versionOlder version "9.10" then
             ./Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch
@@ -266,7 +266,8 @@
       # impossible to import an existing flavour in UserSettings, so patching
       # the defaults is actually simpler and less maintenance intensive
       # compared to keeping an entire flavour definition in sync with upstream
-      # manually. See also https://gitlab.haskell.org/ghc/ghc/-/issues/23625
+      # manually.
+      # See also https://gitlab.haskell.org/ghc/ghc/-/issues/23625 krank:ignore-line
       ++ lib.optionals (!enableHyperlinkedSource) [
         (
           if lib.versionOlder version "9.8" then
@@ -285,7 +286,7 @@
       ]
       # Fixes stack overrun in rts which crashes an process whenever
       # freeHaskellFunPtr is called with nixpkgs' hardening flags.
-      # https://gitlab.haskell.org/ghc/ghc/-/issues/25485
+      # https://gitlab.haskell.org/ghc/ghc/-/issues/25485 krank:ignore-line
       # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13599
       ++ lib.optionals (lib.versionOlder version "9.13") [
         (fetchpatch {
@@ -789,7 +790,7 @@ stdenv.mkDerivation (
     # GHC cannot currently produce outputs that are ready for `-pie` linking.
     # Thus, disable `pie` hardening, otherwise `recompile with -fPIE` errors appear.
     # See:
-    # * https://github.com/NixOS/nixpkgs/issues/129247
+    # * https://github.com/NixOS/nixpkgs/issues/129247 krank:ignore-line
     # * https://gitlab.haskell.org/ghc/ghc/-/issues/19580
     hardeningDisable = [
       "format"
@@ -814,7 +815,8 @@ stdenv.mkDerivation (
 
     ''
     # the bindist configure script uses different env variables than the GHC configure script
-    # see https://github.com/NixOS/nixpkgs/issues/267250 and https://gitlab.haskell.org/ghc/ghc/-/issues/24211
+    # see https://github.com/NixOS/nixpkgs/issues/267250 krank:ignore-line
+    # https://gitlab.haskell.org/ghc/ghc/-/issues/24211  krank:ignore-line
     + lib.optionalString (stdenv.targetPlatform.linker == "cctools") ''
       export InstallNameToolCmd=$INSTALL_NAME_TOOL
       export OtoolCmd=$OTOOL
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 922875e6b4e1..900e04aed39c 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -134,7 +134,7 @@ let
     # program is built (which we generally always want to have a complete GHC install)
     # and whether it is run on the GHC sources to generate hyperlinked source code
     # (which is impossible for cross-compilation); see:
-    # https://gitlab.haskell.org/ghc/ghc/-/issues/20077
+    # https://gitlab.haskell.org/ghc/ghc/-/issues/20077 krank:ignore-line
     # This implies that currently a cross-compiled GHC will never have a `haddock`
     # program, so it can never generate haddocks for any packages.
     # If this is solved in the future, we'd like to unconditionally
@@ -292,8 +292,8 @@ stdenv.mkDerivation (
     patches = [
       # Determine size of time related types using hsc2hs instead of assuming CLong.
       # Prevents failures when e.g. stat(2)ing on 32bit systems with 64bit time_t etc.
-      # https://github.com/haskell/ghcup-hs/issues/1107
-      # https://gitlab.haskell.org/ghc/ghc/-/issues/25095
+      # https://github.com/haskell/ghcup-hs/issues/1107   krank:ignore-line
+      # https://gitlab.haskell.org/ghc/ghc/-/issues/25095 krank:ignore-line
       # Note that in normal situations this shouldn't be the case since nixpkgs
       # doesn't set -D_FILE_OFFSET_BITS=64 and friends (yet).
       (fetchpatch {
@@ -304,7 +304,7 @@ stdenv.mkDerivation (
         extraPrefix = "libraries/unix/";
       })
 
-      # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129
+      # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129 krank:ignore-line
       ./docs-sphinx-7.patch
 
       # Correctly record libnuma's library and include directories in the
@@ -328,7 +328,7 @@ stdenv.mkDerivation (
     # the solution is to backport those changes from GHC 9.6 that skip the intermediate
     # assembly step.
     #
-    # https://gitlab.haskell.org/ghc/ghc/-/issues/25608#note_622589
+    # https://gitlab.haskell.org/ghc/ghc/-/issues/25608#note_622589 krank:ignore-line
     # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/6877
     ++ [
       # Need to use this patch so the next one applies, passes file location info to the cc phase
@@ -358,7 +358,7 @@ stdenv.mkDerivation (
 
     # Fixes stack overrun in rts which crashes an process whenever
     # freeHaskellFunPtr is called with nixpkgs' hardening flags.
-    # https://gitlab.haskell.org/ghc/ghc/-/issues/25485
+    # https://gitlab.haskell.org/ghc/ghc/-/issues/25485 krank:ignore-line
     # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13599
     # TODO: patch doesn't apply for < 9.4, but may still be necessary?
     ++ [
@@ -375,7 +375,7 @@ stdenv.mkDerivation (
       #
       # These cause problems as they're not eliminated by GHC's dead code
       # elimination on aarch64-darwin. (see
-      # https://github.com/NixOS/nixpkgs/issues/140774 for details).
+      # https://github.com/NixOS/nixpkgs/issues/140774 for details). krank:ignore-line
       ./Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch
     ];
 
@@ -592,7 +592,7 @@ stdenv.mkDerivation (
     # GHC cannot currently produce outputs that are ready for `-pie` linking.
     # Thus, disable `pie` hardening, otherwise `recompile with -fPIE` errors appear.
     # See:
-    # * https://github.com/NixOS/nixpkgs/issues/129247
+    # * https://github.com/NixOS/nixpkgs/issues/129247 krank:ignore-line
     # * https://gitlab.haskell.org/ghc/ghc/-/issues/19580
     hardeningDisable = [
       "format"
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b013eaefd123..2865a084a62e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -87,7 +87,7 @@ in
       ghc948 = callPackage ../development/compilers/ghc/9.4.8.nix {
         bootPkgs =
           # Building with 9.2 is broken due to
-          # https://gitlab.haskell.org/ghc/ghc/-/issues/21914
+          # https://gitlab.haskell.org/ghc/ghc/-/issues/21914 krank:ignore-line
           bb.packages.ghc902Binary;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
