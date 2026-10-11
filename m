From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] edgetx: 2.11.5 -> 2.12.4
Date: Sun, 11 Oct 2026 14:16:20 +0000
Message-ID: <572827.patch.33a494d24524@nixpkgs.nixlore.dev>
In-Reply-To: <572827@nixpkgs.nixlore.dev>
References: <572827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572827/commits/33a494d24524a0219dd626308c8db78e1238ff9e
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's 2.11 lineage seems to still be supported, however it depends
on qt5 which is long past EOL. Since 2.12 firmware for some STM32F2
boards like qx7 is not provided, although the support seems to be there
in the source tree for now.

I've debated keeping the 2.11 lineage around but it's probably better to
get rid of qt5 dependency which is on the way out the door anyway.

dfu-util also got replaced with a handrolled rust crate which provides
a static library. That's also added in a separate derivation, which is not
exposed to the scope since it's mostly a private dependency.

Also sync of targets that can still be built with upstream tools/build-companion.sh
scripts.
---
 pkgs/by-name/ed/edgetx/package.nix | 44 ++++++++++++++++-------------
 pkgs/by-name/ed/edgetx/rs-dfu.nix  | 40 ++++++++++++++++++++++++++
 pkgs/by-name/ed/edgetx/targets.nix | 45 +++++++++++++++++++-----------
 3 files changed, 93 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ed/edgetx/rs-dfu.nix

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 7b915408afff..4ffb7e966c71 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -5,17 +5,18 @@
   python3,
   cmake,
   ninja,
-  libsForQt5,
+  qt6,
   SDL2,
   fox_1_6,
   replaceVars,
   llvmPackages,
-  dfu-util,
   gtest,
   miniz,
   yaml-cpp,
+  imgui,
   udevCheckHook,
   applyPatches,
+  callPackage,
   # List of targets to build simulators for
   targetsToBuild ? import ./targets.nix,
 }:
@@ -25,10 +26,12 @@ let
   maxlibqt = fetchFromGitHub {
     owner = "edgetx";
     repo = "maxLibQt";
-    rev = "ac1988ffd005cd15a8449b92150ce6c08574a4f1";
-    hash = "sha256-u8e4qseU0+BJyZkV0JE4sUiXaFeIYvadkMTGXXiE2Kg=";
+    rev = "7e433da60d3f2e975d46afc91804a88029cd1b78";
+    hash = "sha256-1Pl8TVBNLE97XJcP68A0+zVCvBlXt+mPFxjM9YbF8CU=";
   };
 
+  rsDfu = callPackage ./rs-dfu.nix { };
+
   pythonEnv = python3.withPackages (
     pyPkgs: with pyPkgs; [
       pillow
@@ -47,29 +50,29 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edgetx";
-  version = "2.11.5";
+  version = "2.12.4";
 
   src = fetchFromGitHub {
     owner = "EdgeTX";
     repo = "edgetx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-M0NiHvYZD1Qw2VYRV+TKMI0qTfF5MBdTxsBZRMMrnnk=";
+    hash = "sha256-0YqjhUE1QoFXikvBocgqzqzk+oiUh5zzGt3EP6rDKVI=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
     pythonEnv
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
     udevCheckHook
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtmultimedia
-    libsForQt5.qtserialport
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtserialport
     SDL2
     fox_1_6
   ];
@@ -89,8 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    sed -i companion/src/burnconfigdialog.cpp \
-      -e 's|/usr/.*bin/dfu-util|${dfu-util}/bin/dfu-util|'
     patchShebangs companion/util radio/util
   '';
 
@@ -101,23 +102,23 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MINIZ" "${miniz.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YAML-CPP" "${yaml-cppSrc}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RSDFU" "${rsDfu}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_IMGUI" "${imgui.src}")
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     # Custom library https://github.com/edgetx/maxLibQt.
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MAXLIBQT" "${maxlibqt}")
-    (lib.cmakeFeature "DFU_UTIL_ROOT_DIR" "${lib.getBin dfu-util}/bin")
     # Superbuild machinery is only getting in the way.
     (lib.cmakeBool "EdgeTX_SUPERBUILD" false)
-    # COMMON_OPTIONS from tools/build-companion.sh.
-    (lib.cmakeBool "GVARS" true)
-    (lib.cmakeBool "HELI" true)
-    (lib.cmakeBool "LUA" true)
     # Build companion and not the firmware.
     (lib.cmakeBool "NATIVE_BUILD" true)
     # file RPATH_CHANGE could not write new RPATH.
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+    # Upstream doesn't handle absolute BINDIR paths...
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
   ];
 
   env = {
-    EDGETX_VERSION_SUFFIX = "nixpkgs";
+    EDGETX_VERSION_TAG = "${finalAttrs.version}";
   };
 
   dontUseCmakeConfigure = true;
@@ -166,6 +167,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # What in god's name is upstream doing?
+  postInstall = ''
+    rm -rf $out/lib/libcrypto.* $out/lib/libssl.*
+  '';
+
   meta = {
     description = "EdgeTX Companion transmitter support software";
     longDescription = ''
diff --git a/pkgs/by-name/ed/edgetx/rs-dfu.nix b/pkgs/by-name/ed/edgetx/rs-dfu.nix
new file mode 100644
index 000000000000..8c69c92ef22a
--- /dev/null
+++ b/pkgs/by-name/ed/edgetx/rs-dfu.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  edgetx,
+}:
+
+# This isn't really exposed in the package scope but is just a transitive dependency
+# of edgetx which uses it as a library.
+rustPlatform.buildRustPackage rec {
+  pname = "rs-dfu";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "EdgeTX";
+    repo = "rs-dfu";
+    tag = "v${version}";
+    hash = "sha256-9PybXRRgqDf0u8o34IWZRuWWTsjPuZr1Sq8aPD/kxng=";
+  };
+
+  cargoBuildFlags = [ "--all" ];
+
+  cargoHash = "sha256-gPNrso7OPt553u2S1k9rwhlwa/tu55AncU4MyqOEhP8=";
+
+  # https://github.com/EdgeTX/rs-dfu/blob/main/package.sh
+  postInstall = ''
+    mkdir -p $out/{cmake,lib,include}
+    cp ./cmake/rs_dfu-config.cmake $out/cmake/
+    cp ./target/${stdenv.hostPlatform.config}/release/librs_dfu.a $out/lib
+    cp ./target/${stdenv.hostPlatform.config}/cxxbridge/rs-dfu/src/lib.rs.h $out/include/rs_dfu.h
+  '';
+
+  meta = {
+    description = "USB Device Firmware Upgrade (DFU) implementation based on nusb crate";
+    homepage = "https://github.com/EdgeTX/rs-dfu";
+    license = lib.licenses.mit;
+    maintainers = edgetx.meta.maintainers;
+  };
+}
diff --git a/pkgs/by-name/ed/edgetx/targets.nix b/pkgs/by-name/ed/edgetx/targets.nix
index 6dfec5ba715e..da27f66f8531 100644
--- a/pkgs/by-name/ed/edgetx/targets.nix
+++ b/pkgs/by-name/ed/edgetx/targets.nix
@@ -4,47 +4,58 @@
   "x9lites"
   "x7"
   "x7access"
-  "t8"
   "t12"
-  "t12max"
   "tx12"
   "tx12mk2"
-  "zorro"
-  "commando8"
+  "gx12"
   "boxer"
+  "t8"
+  "zorro"
   "pocket"
   "mt12"
-  "gx12"
   "tlite"
+  "tlitef4"
   "tpro"
   "tprov2"
   "tpros"
   "bumblebee"
-  "lr3pro"
+  "t20"
+  "t12max"
   "t14"
+  "t20v2"
+  "lr3pro"
+  "commando8"
+  "xlite"
+  "xlites"
   "x9d"
   "x9dp"
   "x9dp2019"
   "x9e"
-  "xlite"
-  "xlites"
-  "nv14"
-  "el18"
-  "pa01"
-  "pl18"
-  "pl18ev"
-  "pl18u"
-  "st16"
+  "x9e-hall"
   "x10"
   "x10express"
   "x12s"
   "t15"
   "t16"
   "t18"
-  "t20"
-  "t20v2"
+  "t15pro"
+  "t22"
+  "tx15"
+  "gx15"
   "tx16s"
+  "tx16smk3"
   "f16"
+  "v12"
   "v14"
+  "v14lcd"
   "v16"
+  "nv14"
+  "el18"
+  "pl18"
+  "pl18ev"
+  "pl18u"
+  "nb4p"
+  "st16"
+  "c14"
+  "pa01"
 ]
