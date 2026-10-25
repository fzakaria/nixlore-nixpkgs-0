From: =?utf-8?q?Hl=C3=B6=C3=B0ver_Sigur=C3=B0sson?= <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csound-plugins: init at 0-unstable-2026-10-18
Date: Sun, 25 Oct 2026 08:53:15 +0000
Message-ID: <578688.patch.d51eb68e14d9@nixpkgs.nixlore.dev>
In-Reply-To: <578688@nixpkgs.nixlore.dev>
References: <578688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578688/commits/d51eb68e14d993210c95aba5b29c937fa8bfd7a3
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Csound 7 plugin groups and expose them through csound.withPlugins.
Use a commit after the latest tag for the ported plugins and Python fixes.

Fix plugin ABI metadata and const types, use only the needed GMM headers,
and work around a Clang 21 vectorizer crash. Reuse Faust's standard library
and install Darwin plugins into the package output.

Test plugin loading, caller-supplied paths, STK and FluidSynth rendering,
and Faust standard-library imports. Document plugin selection in the
release notes.

https://github.com/csound/plugins/commit/7e4af2e966cf10cb25469224ff15b5241bd455d8

Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md          |   7 +
 .../cs/csound-plugins/csound-7-api.patch      |  33 +++
 pkgs/by-name/cs/csound-plugins/faust-test.csd |  18 ++
 .../cs/csound-plugins/gmm-headers.patch       |  15 ++
 pkgs/by-name/cs/csound-plugins/package.nix    | 201 ++++++++++++++++++
 pkgs/by-name/cs/csound-plugins/tests.nix      |  44 ++++
 pkgs/by-name/cs/csound/package.nix            |  28 +++
 pkgs/by-name/cs/csound/test.csd               |  19 ++
 pkgs/by-name/cs/csound/tests.nix              |  41 ++++
 9 files changed, 406 insertions(+)
 create mode 100644 pkgs/by-name/cs/csound-plugins/csound-7-api.patch
 create mode 100644 pkgs/by-name/cs/csound-plugins/faust-test.csd
 create mode 100644 pkgs/by-name/cs/csound-plugins/gmm-headers.patch
 create mode 100644 pkgs/by-name/cs/csound-plugins/package.nix
 create mode 100644 pkgs/by-name/cs/csound-plugins/tests.nix
 create mode 100644 pkgs/by-name/cs/csound/test.csd
 create mode 100644 pkgs/by-name/cs/csound/tests.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 910f5ced0e78..2c5e49d6bee9 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -376,6 +376,13 @@
 
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
+- `csound` now uses the stable 7.0.0 release. Plugins from the upstream
+  [csound/plugins repository](https://github.com/csound/plugins) are available
+  through `csound.withPlugins`, for example
+  `csound.withPlugins (plugins: [ plugins.stk plugins.fluid ])`.
+  `csound-plugins` builds all supported plugin groups. Csound 6 plugins must be
+  ported to the Csound 7 API before they can be used with this release.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - `super-productivity` has been updated. The binary has been renamed from `super-productivity` to `superproductivity`. A symlink from the old name is provided for backward compatibility.
diff --git a/pkgs/by-name/cs/csound-plugins/csound-7-api.patch b/pkgs/by-name/cs/csound-plugins/csound-7-api.patch
new file mode 100644
index 000000000000..5ede3ef33928
--- /dev/null
+++ b/pkgs/by-name/cs/csound-plugins/csound-7-api.patch
@@ -0,0 +1,33 @@
+--- a/src/fluidOpcodes/fluidOpcodes.cpp
++++ b/src/fluidOpcodes/fluidOpcodes.cpp
+@@ -283,7 +283,7 @@
+     soundFontId = -1;
+     toa(csound, iFluidSynth, fluidSynth);
+     listPresets = (int32_t)*iListPresets;
+-    CS_TYPE *argType = GetTypeForArg(iFilename);
++    const CS_TYPE *argType = GetTypeForArg(iFilename);
+     if (strcmp("S", argType->varTypeName) == 0) {
+       filename = csound->Strdup(csound, ((STRINGDAT *)iFilename)->data);
+     } else {
+--- a/src/chua/ChuaOscillator.cpp
++++ b/src/chua/ChuaOscillator.cpp
+@@ -611,6 +611,8 @@
+         0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+     }};
+ 
++PUBLIC int32_t csoundModuleInfo(void) { return CSOUND_MODULE_INFO; }
++
+ PUBLIC int32_t csoundModuleCreate(CSOUND *csound) { return 0; }
+ 
+ PUBLIC int32_t csoundModuleInit(CSOUND *csound) {
+--- a/src/linear_algebra/linear_algebra.cpp
++++ b/src/linear_algebra/linear_algebra.cpp
+@@ -3926,6 +3926,8 @@
+ 
+ extern "C" {
+ 
++PUBLIC int32_t csoundModuleInfo(void) { return CSOUND_MODULE_INFO; }
++
+ PUBLIC int32_t csoundModuleCreate(CSOUND *csound) { return 0; }
+ 
+ PUBLIC int32_t csoundModuleInit(CSOUND *csound) {
diff --git a/pkgs/by-name/cs/csound-plugins/faust-test.csd b/pkgs/by-name/cs/csound-plugins/faust-test.csd
new file mode 100644
index 000000000000..ad72ea289ba5
--- /dev/null
+++ b/pkgs/by-name/cs/csound-plugins/faust-test.csd
@@ -0,0 +1,18 @@
+<CsoundSynthesizer>
+<CsOptions>
+</CsOptions>
+<CsInstruments>
+sr = 48000
+ksmps = 32
+nchnls = 1
+0dbfs = 1
+
+instr 1
+  idsp, aSignal faustgen {{ import("stdfaust.lib"); process = os.osc(440); }}
+  out aSignal
+endin
+</CsInstruments>
+<CsScore>
+i 1 0 0.1
+</CsScore>
+</CsoundSynthesizer>
diff --git a/pkgs/by-name/cs/csound-plugins/gmm-headers.patch b/pkgs/by-name/cs/csound-plugins/gmm-headers.patch
new file mode 100644
index 000000000000..834bb59990e5
--- /dev/null
+++ b/pkgs/by-name/cs/csound-plugins/gmm-headers.patch
@@ -0,0 +1,15 @@
+--- a/src/linear_algebra/linear_algebra.cpp
++++ b/src/linear_algebra/linear_algebra.cpp
+@@ -367,7 +367,11 @@
+ 
+ #include "OpcodeBase.hpp"
+ #include <complex>
+-#include <gmm/gmm.h>
++#include <gmm/gmm_kernel.h>
++#include <gmm/gmm_dense_lu.h>
++#include <gmm/gmm_dense_qr.h>
++#include <gmm/gmm_inoutput.h>
++#include <gmm/gmm_lapack_interface.h>
+ #include <sstream>
+ #include <vector>
+ 
diff --git a/pkgs/by-name/cs/csound-plugins/package.nix b/pkgs/by-name/cs/csound-plugins/package.nix
new file mode 100644
index 000000000000..7361deecdaf6
--- /dev/null
+++ b/pkgs/by-name/cs/csound-plugins/package.nix
@@ -0,0 +1,201 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  cmake,
+  pkg-config,
+  csound,
+  csound-plugins,
+  alsa-lib,
+  eigen,
+  faust,
+  fluidsynth,
+  gmm,
+  gtest,
+  hdf5,
+  libpng,
+  libwebsockets,
+  ocl-icd,
+  opencl-headers,
+  openssl,
+  python3,
+  wiiuse,
+  plugins ? [
+    "chua"
+    "faust"
+    "fluid"
+    "hdf5"
+    "image"
+    "linear-algebra"
+    "opencl"
+    "python"
+    "stk"
+    "websocket"
+    "wiimote"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux "dssi",
+}:
+
+let
+  pluginOptions = {
+    chua = {
+      flag = "BUILD_CHUA_OPCODES";
+      dependencies = [ eigen ];
+    };
+    dssi = {
+      flag = "BUILD_DSSI_OPCODES";
+      dependencies = [ alsa-lib ];
+    };
+    faust = {
+      flag = "BUILD_FAUST_OPCODES";
+      dependencies = [ faust ];
+    };
+    fluid = {
+      flag = "BUILD_FLUID_OPCODES";
+      dependencies = [ fluidsynth ];
+    };
+    hdf5 = {
+      flag = "BUILD_HDF5_OPCODES";
+      dependencies = [ hdf5 ];
+    };
+    image = {
+      flag = "BUILD_IMAGE_OPCODES";
+      dependencies = [ libpng ];
+    };
+    linear-algebra = {
+      flag = "BUILD_LINEAR_ALGEBRA_OPCODES";
+      dependencies = [ gmm ];
+    };
+    opencl = {
+      flag = "BUILD_OPENCL_OPCODES";
+      dependencies = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+        ocl-icd
+        opencl-headers
+      ];
+    };
+    python = {
+      flag = "BUILD_PYTHON_OPCODES";
+      dependencies = [ python3 ];
+    };
+    stk = {
+      flag = "BUILD_STK_OPCODES";
+      dependencies = [ ];
+    };
+    websocket = {
+      flag = "BUILD_WEBSOCKET_OPCODE";
+      dependencies = [
+        libwebsockets
+        openssl
+      ];
+    };
+    wiimote = {
+      flag = "BUILD_WIIMOTE_OPCODES";
+      dependencies = [ wiiuse ];
+    };
+  };
+in
+assert lib.assertMsg (lib.all (name: builtins.hasAttr name pluginOptions) plugins)
+  "csound-plugins: plugins must be selected from ${lib.concatStringsSep ", " (lib.attrNames pluginOptions)}";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csound-plugins" + lib.optionalString (lib.length plugins == 1) "-${lib.head plugins}";
+  version = "0-unstable-2026-10-18";
+
+  # The latest tag predates most Csound 7 plugin ports and Python API fixes.
+  src = fetchFromGitHub {
+    owner = "csound";
+    repo = "plugins";
+    rev = "7e4af2e966cf10cb25469224ff15b5241bd455d8";
+    hash = "sha256-VgdycZXXiAbq82SiZIM/gCKvIqesBS59KZQqScaQaj0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/7.x";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # Match Csound 7's const type descriptors and required plugin ABI metadata.
+    ./csound-7-api.patch
+    # Avoid unused iterative solvers in gmm.h that require optional MUMPS headers.
+    ./gmm-headers.patch
+  ];
+
+  postPatch = ''
+    # Reuse Faust's standard library instead of copying its full share directory.
+    substituteInPlace src/faustcsound/CMakeLists.txt \
+      --replace-fail 'DESTINATION "''${PLUGIN_INSTALL_DIR}/faust")' \
+        'DESTINATION "''${PLUGIN_INSTALL_DIR}/faust" EXCLUDE_FROM_ALL)' \
+      --replace-fail 'DEFAULT_FAUST_LIB_PATH=\"''${PLUGIN_INSTALL_DIR}/faust\"' \
+        'DEFAULT_FAUST_LIB_PATH=\"''${FAUST_STDLIB_DIR}\"'
+  ''
+  # Clang 21's SLP vectorizer crashes on gmm's complex QR routine.
+  + lib.optionalString (stdenv.cc.isClang && lib.versions.major stdenv.cc.version == "21") ''
+    substituteInPlace src/linear_algebra/CMakeLists.txt \
+      --replace-fail 'target_compile_definitions(linear_algebra PRIVATE BUILD_PLUGINS)' \
+        'target_compile_definitions(linear_algebra PRIVATE BUILD_PLUGINS)
+        target_compile_options(linear_algebra PRIVATE -fno-slp-vectorize)'
+  ''
+  # Upstream installs macOS plugins into the user's home directory.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '$ENV{HOME}/Library/csound/''${APIVERSION}/plugins64' \
+        "${placeholder "out"}/lib/csound/plugins64-7.0" \
+      --replace-fail '$ENV{HOME}/Library/csound/''${APIVERSION}/plugins' \
+        "${placeholder "out"}/lib/csound/plugins-7.0"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optional (lib.elem "python" plugins) python3;
+
+  buildInputs = [ csound ] ++ lib.concatMap (name: pluginOptions.${name}.dependencies) plugins;
+
+  cmakeFlags = [
+    (lib.cmakeBool "FAIL_MISSING" true)
+    # Use stdenv's CPU flags; upstream adds x86 flags on every platform.
+    (lib.cmakeBool "USE_COMPILER_OPTIMIZATIONS" false)
+    (lib.cmakeBool "USE_DOUBLE" true)
+    (lib.cmakeBool "BUILD_CUDA_OPCODES" false)
+    (lib.cmakeBool "BUILD_P5GLOVE_OPCODES" false)
+  ]
+  ++ lib.mapAttrsToList (name: value: lib.cmakeBool value.flag (lib.elem name plugins)) pluginOptions
+  ++ lib.optional (lib.elem "linear-algebra" plugins) (
+    lib.cmakeFeature "GMM_INCLUDE_PATH" "${gmm}/include"
+  )
+  ++ lib.optional (lib.elem "faust" plugins) (
+    lib.cmakeFeature "FAUST_STDLIB_DIR_HINT" "${faust}/share/faust"
+  )
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CSOUND_INCLUDE_DIR_HINT" "${csound}/lib/CsoundLib64.framework/Headers")
+    (lib.cmakeFeature "CSOUND_LIBRARY" "${csound}/lib/CsoundLib64.framework/CsoundLib64")
+  ];
+
+  checkInputs = [ gtest ];
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru = {
+    plugins = lib.genAttrs (lib.attrNames pluginOptions) (
+      name:
+      csound-plugins.override {
+        inherit csound;
+        plugins = [ name ];
+      }
+    );
+    tests = callPackage ./tests.nix {
+      inherit csound plugins;
+      csound-plugins = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Opcode plugins for Csound 7";
+    homepage = "https://github.com/csound/plugins";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ hlolli ];
+    platforms = lib.platforms.linux ++ lib.optionals (!(lib.elem "dssi" plugins)) lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/cs/csound-plugins/tests.nix b/pkgs/by-name/cs/csound-plugins/tests.nix
new file mode 100644
index 000000000000..1140ee6f62d1
--- /dev/null
+++ b/pkgs/by-name/cs/csound-plugins/tests.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  runCommand,
+  csound,
+  csound-plugins,
+  plugins,
+}:
+
+let
+  opcodes = {
+    chua = "chuap";
+    dssi = "dssiinit";
+    faust = "faustcompile";
+    fluid = "fluidEngine";
+    hdf5 = "hdf5read";
+    image = "imageload";
+    linear-algebra = "la_i_vr_create";
+    opencl = "cladsyn";
+    python = "pyinit";
+    stk = "STKBeeThree";
+    websocket = "websocket";
+    wiimote = "wiiconnect";
+  };
+in
+{
+  load = runCommand "${csound-plugins.name}-load-test" { } ''
+    export CS_USER_PLUGINDIR=${csound-plugins}/lib/csound/plugins64-7.0
+    # Csound exits with status 1 after listing opcodes.
+    ${csound}/bin/csound -z1 > opcodes 2>&1 || test "$?" -eq 1
+    if grep -Ei 'warning:|error:|not loading' opcodes; then
+      cat opcodes
+      exit 1
+    fi
+    ${lib.concatMapStringsSep "\n" (name: "grep -w ${opcodes.${name}} opcodes") plugins}
+    cp opcodes "$out"
+  '';
+}
+// lib.optionalAttrs (lib.elem "faust" plugins) {
+  faust = runCommand "csound-plugins-faust-test" { } ''
+    export CS_USER_PLUGINDIR=${csound-plugins}/lib/csound/plugins64-7.0
+    ${csound}/bin/csound -n -d ${./faust-test.csd}
+    touch "$out"
+  '';
+}
diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
index a2ab37aa78e1..088041af5111 100644
--- a/pkgs/by-name/cs/csound/package.nix
+++ b/pkgs/by-name/cs/csound/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  callPackage,
   cmake,
   pkg-config,
   libsndfile,
@@ -16,6 +17,9 @@
   liblo,
   curl,
   python3,
+  csound-plugins,
+  makeBinaryWrapper,
+  symlinkJoin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,6 +98,30 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/lib/CsoundLib64.framework $out/Library/Frameworks
   '';
 
+  passthru = {
+    plugins = (csound-plugins.override { csound = finalAttrs.finalPackage; }).plugins;
+
+    withPlugins =
+      selectPlugins:
+      let
+        plugins = selectPlugins finalAttrs.finalPackage.plugins;
+      in
+      symlinkJoin {
+        pname = "csound-with-plugins";
+        inherit (finalAttrs) version meta;
+        paths = [ finalAttrs.finalPackage ] ++ plugins;
+        nativeBuildInputs = [ makeBinaryWrapper ];
+        postBuild = ''
+          for program in "$out"/bin/*; do
+            wrapProgram "$program" \
+              --prefix CS_USER_PLUGINDIR : ${lib.escapeShellArg (lib.makeSearchPath "lib/csound/plugins64-7.0" plugins)}
+          done
+        '';
+      };
+
+    tests = callPackage ./tests.nix { csound = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "Sound synthesis and signal processing system";
     homepage = "https://csound.com/";
diff --git a/pkgs/by-name/cs/csound/test.csd b/pkgs/by-name/cs/csound/test.csd
new file mode 100644
index 000000000000..e04dac54142f
--- /dev/null
+++ b/pkgs/by-name/cs/csound/test.csd
@@ -0,0 +1,19 @@
+<CsoundSynthesizer>
+<CsInstruments>
+sr = 44100
+ksmps = 32
+nchnls = 2
+0dbfs = 1
+
+instr 1
+  iengine fluidEngine
+  aleft, aright fluidOut iengine
+  atone STKBeeThree 440, 0.2
+  out aleft + atone, aright + atone
+endin
+</CsInstruments>
+<CsScore>
+i 1 0 0.1
+e
+</CsScore>
+</CsoundSynthesizer>
diff --git a/pkgs/by-name/cs/csound/tests.nix b/pkgs/by-name/cs/csound/tests.nix
new file mode 100644
index 000000000000..18ec708fe1e7
--- /dev/null
+++ b/pkgs/by-name/cs/csound/tests.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  csound,
+  runCommand,
+  testers,
+}:
+
+{
+  version = testers.testVersion {
+    package = csound;
+    version = lib.versions.majorMinor csound.version;
+  };
+
+  withPlugins =
+    let
+      withPlugins = csound.withPlugins (plugins: [
+        plugins.fluid
+        plugins.stk
+      ]);
+    in
+    runCommand "csound-with-plugins-test" { } ''
+      # Core plugins must still load alongside the selected plugins.
+      # Listing opcodes exits with status 1 even on success.
+      ${withPlugins}/bin/csound -z1 > opcodes 2>&1 || test "$?" -eq 1
+      grep -w oscsendlo opcodes
+      grep -w fluidEngine opcodes
+      grep -w STKBeeThree opcodes
+
+      # Keep plugins supplied by the caller in the search path.
+      CS_USER_PLUGINDIR=${csound.plugins.chua}/lib/csound/plugins64-7.0 \
+        ${withPlugins}/bin/csound -z1 > extra-opcodes 2>&1 || test "$?" -eq 1
+      grep -w chuap extra-opcodes
+      grep -w fluidEngine extra-opcodes
+
+      # Exercise both the external library and STK's installed raw wave files.
+      ${withPlugins}/bin/csound -d -W -o render.wav ${./test.csd}
+      test -s render.wav
+      mkdir -p "$out"
+      cp opcodes extra-opcodes render.wav "$out/"
+    '';
+}
