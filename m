From: "will" <will@256k1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1: build with cmake
Date: Mon, 07 Dec 2026 10:37:37 +0000
Message-ID: <598702.patch.8c75fcb0a093@nixpkgs.nixlore.dev>
In-Reply-To: <598702@nixpkgs.nixlore.dev>
References: <598702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598702/commits/8c75fcb0a093247845ad500cbf1109e87066b747
X-GitHub-Login: willcl-ark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is deprecating the Autotools build system in favor of CMake
(https://github.com/bitcoin-core/secp256k1/issues/2012). Switch the
secp256k1 derivation from autoreconfHook to cmake, preserving the
existing module configuration and tying test targets to doCheck.

Pass relative CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR values
to work around upstream GeneratePkgConfigFile.cmake prepending prefix to
absolute GNUInstallDirs paths
(https://github.com/bitcoin-core/secp256k1/pull/2015).

Also update basicswap's secp256k1.overrideAttrs to pass CMake flags and
doCheck = false instead of appending to configureFlags.
---
 pkgs/by-name/ba/basicswap/package.nix | 15 +++++++--------
 pkgs/by-name/se/secp256k1/package.nix | 16 +++++++++++-----
 2 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index c6a5f7babd8d..ca8aab2c669b 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -19,15 +19,14 @@ let
       rev = "98679b41ab5f03bcc87a0849405de7dc34be04c4";
       hash = "sha256-09sL1lNMCDM3OfV9oBLubfgUdomhNJ5/pNjeEMViJsI=";
     };
-    configureFlags = old.configureFlags ++ [
-      "--enable-build-tests=no"
-      "--enable-build-exhaustive-tests=no"
-      "--enable-experimental"
-      "--enable-module-ed25519"
-      "--enable-module-generator"
-      "--enable-module-dleag"
-      "--enable-module-ecdsaotves"
+    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
+      (lib.cmakeBool "SECP256K1_EXPERIMENTAL" true)
+      (lib.cmakeBool "SECP256K1_ENABLE_MODULE_ED25519" true)
+      (lib.cmakeBool "SECP256K1_ENABLE_MODULE_GENERATOR" true)
+      (lib.cmakeBool "SECP256K1_ENABLE_MODULE_DLEAG" true)
+      (lib.cmakeBool "SECP256K1_ENABLE_MODULE_ECDSAOTVES" true)
     ];
+    doCheck = false;
   });
   coincurve-basicswap =
     (python3Packages.coincurve.override {
diff --git a/pkgs/by-name/se/secp256k1/package.nix b/pkgs/by-name/se/secp256k1/package.nix
index 7f6b948c952a..a395937305bc 100644
--- a/pkgs/by-name/se/secp256k1/package.nix
+++ b/pkgs/by-name/se/secp256k1/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,11 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-748wsQsZpbZPVVNBhCQW7xbsR8XkRu2Ikx6s/Dl1elg=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [ cmake ];
 
-  configureFlags = [
-    "--enable-benchmark=no"
-    "--enable-module-recovery"
+  cmakeFlags = [
+    # Workaround for upstream GeneratePkgConfigFile.cmake prepending prefix to
+    # absolute GNUInstallDirs paths (https://github.com/bitcoin-core/secp256k1/pull/2015)
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeBool "SECP256K1_BUILD_BENCHMARK" false)
+    (lib.cmakeBool "SECP256K1_ENABLE_MODULE_RECOVERY" true)
+    (lib.cmakeBool "SECP256K1_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "SECP256K1_BUILD_EXHAUSTIVE_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
