From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] treewide: remove unneeded CMAKE_BUILD_TYPE
Date: Thu, 11 Sep 2025 17:25:06 +0000
Message-ID: <442105.patch.5c4372defb17@nixpkgs.nixlore.dev>
In-Reply-To: <442105@nixpkgs.nixlore.dev>
References: <442105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442105/commits/5c4372defb17939b164e37daf8accf83b9e69906
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix                    | 2 --
 pkgs/by-name/ai/airwindows/package.nix                     | 4 ----
 pkgs/by-name/be/bespokesynth/package.nix                   | 6 +++---
 pkgs/by-name/ca/capnproto/package.nix                      | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix                | 4 +---
 pkgs/by-name/cl/cling/package.nix                          | 7 +------
 pkgs/by-name/et/ete-unwrapped/package.nix                  | 1 -
 pkgs/by-name/et/etlegacy-unwrapped/package.nix             | 1 -
 pkgs/by-name/fe/feather-tk/package.nix                     | 1 -
 pkgs/by-name/jf/jfbview/package.nix                        | 1 -
 pkgs/by-name/li/libjson-rpc-cpp/package.nix                | 3 +--
 pkgs/by-name/me/melodeon/package.nix                       | 2 --
 pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix        | 1 -
 pkgs/by-name/or/orthanc/package.nix                        | 1 -
 pkgs/by-name/pl/pluginval/package.nix                      | 5 ++---
 pkgs/by-name/re/renode/package.nix                         | 2 +-
 pkgs/by-name/re/retrofe/package.nix                        | 2 +-
 pkgs/by-name/rs/rssguard/package.nix                       | 3 ---
 pkgs/by-name/so/socalabs-sid/package.nix                   | 2 --
 pkgs/by-name/un/unnamed-sdvx-clone/package.nix             | 1 -
 pkgs/by-name/va/vanillatd/package.nix                      | 4 ++--
 pkgs/by-name/wt/wtf/package.nix                            | 4 ----
 pkgs/by-name/xl/xlink/package.nix                          | 1 -
 pkgs/development/compilers/llvm/common/llvm/default.nix    | 6 +++---
 pkgs/development/libraries/ipu6-camera-hal/default.nix     | 1 -
 pkgs/development/rocm-modules/6/composable_kernel/base.nix | 1 -
 pkgs/development/rocm-modules/6/hipcc/default.nix          | 3 ---
 pkgs/development/rocm-modules/6/miopen/default.nix         | 1 -
 pkgs/development/rocm-modules/6/rccl/default.nix           | 1 -
 pkgs/development/rocm-modules/6/rocmlir/default.nix        | 1 -
 pkgs/development/rocm-modules/6/rocsolver/default.nix      | 1 -
 31 files changed, 17 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 4c378cbd5f45..9871c7939950 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -152,8 +152,6 @@ stdenv.mkDerivation {
     (lib.cmakeFeature "RACK_SDK_DIR" "${vcvRackSdk}")
   ];
 
-  cmakeBuildType = "Release";
-
   patches = [
     ./juce-clap-juce-extensions-src-juce-cmakelists.patch
   ];
diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index 8b31364ec709..703819b3870f 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -33,10 +33,6 @@ stdenv.mkDerivation {
     cd plugins/LinuxVST
   '';
 
-  cmakeBuildType = "Release";
-
-  cmakeFlags = [ ];
-
   nativeBuildInputs = [
     cmake
   ];
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index ee2b22f4817f..bf59fb993914 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -65,8 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'cmake_host_system_information(RESULT BESPOKE_BUILD_FQDN QUERY FQDN)' 'set(BESPOKE_BUILD_FQDN "localhost")'
   '';
 
-  cmakeBuildType = "Release";
-
   cmakeFlags = [
     (lib.cmakeBool "BESPOKE_SYSTEM_PYBIND11" true)
     (lib.cmakeBool "BESPOKE_SYSTEM_JSONCPP" true)
@@ -125,7 +123,9 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.hostPlatform.isDarwin then
       ''
         mkdir -p $out/{Applications,bin}
-        mv Source/BespokeSynth_artefacts/${finalAttrs.cmakeBuildType}/BespokeSynth.app $out/Applications/
+        mv Source/BespokeSynth_artefacts/${
+          finalAttrs.cmakeBuildType or "Release"
+        }/BespokeSynth.app $out/Applications/
         # Symlinking confuses the resource finding about the actual location of the binary
         # Resources are looked up relative to the executed file's location
         makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
index c308fb66ef7b..21ea0e8e082e 100644
--- a/pkgs/by-name/ca/capnproto/package.nix
+++ b/pkgs/by-name/ca/capnproto/package.nix
@@ -68,14 +68,14 @@ clangStdenv.mkDerivation rec {
   # https://git.lix.systems/lix-project/lix/issues/551
   # outputs = [ "bin" "dev" "out" ];
 
+  # Take optimization flags from CXXFLAGS rather than cmake injecting them
+  cmakeBuildType = "None";
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     # merely requires setcontext/getcontext (libc), lix expects fibers to
     # be available, and we want to make sure that the build will fail if
     # it breaks
     (lib.cmakeBool "WITH_FIBERS" true)
-    # Take optimization flags from CXXFLAGS rather than cmake injecting them
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "None")
   ];
 
   env = {
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index e61a13ab1618..83a8b4177f87 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -95,8 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_NM=${stdenv.cc.cc}/bin/gcc-nm"
   ];
 
-  cmakeBuildType = "Release";
-
   postPatch = ''
     cd Plugin
     substituteInPlace modules/RTNeural/CMakeLists.txt --replace-fail \
@@ -106,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     mkdir -p $out/lib/lv2 $out/lib/vst3 $out/lib/clap $out/bin $out/share/doc/CHOWTapeModel/
-    cd CHOWTapeModel_artefacts/${finalAttrs.cmakeBuildType}
+    cd CHOWTapeModel_artefacts/${finalAttrs.cmakeBuildType or "Release"}
     cp -r LV2/CHOWTapeModel.lv2 $out/lib/lv2
     cp -r VST3/CHOWTapeModel.vst3 $out/lib/vst3
     cp -r CLAP/CHOWTapeModel.clap $out/lib/clap
diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index c22c4c87a2c2..0700859d9487 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -80,6 +80,7 @@ let
 
     strictDeps = true;
 
+    cmakeBuildType = if debug then "Debug" else "Release";
     cmakeFlags = [
       "-DLLVM_EXTERNAL_PROJECTS=cling"
       "-DLLVM_EXTERNAL_CLING_SOURCE_DIR=../../cling-source"
@@ -88,12 +89,6 @@ let
       "-DLLVM_INCLUDE_TESTS=OFF"
       "-DLLVM_ENABLE_RTTI=ON"
     ]
-    ++ lib.optionals (!debug) [
-      "-DCMAKE_BUILD_TYPE=Release"
-    ]
-    ++ lib.optionals debug [
-      "-DCMAKE_BUILD_TYPE=Debug"
-    ]
     ++ lib.optionals useLLVMLibcxx [
       "-DLLVM_ENABLE_LIBCXX=ON"
       "-DLLVM_ENABLE_LIBCXXABI=ON"
diff --git a/pkgs/by-name/et/ete-unwrapped/package.nix b/pkgs/by-name/et/ete-unwrapped/package.nix
index eaa19f97dabd..8f3ef313a167 100644
--- a/pkgs/by-name/et/ete-unwrapped/package.nix
+++ b/pkgs/by-name/et/ete-unwrapped/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeDir = "../src";
   cmakeFlags = [
     (lib.cmakeBool "CROSS_COMPILE32" false)
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeBool "BUILD_DEDSERVER" true)
     (lib.cmakeBool "BUILD_CLIENT" true)
     (lib.cmakeBool "BUILD_ETMAIN_MOD" true)
diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index 86e0ad202eb4..e740d71dd015 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     (lib.cmakeBool "CROSS_COMPILE32" false)
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeBool "BUILD_SERVER" true)
     (lib.cmakeBool "BUILD_CLIENT" true)
     (lib.cmakeBool "BUNDLED_ZLIB" false)
diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 8f1890ed47cf..1dd73d1aee83 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
     (lib.cmakeBool "feather_tk_UI_LIB" true)
     (lib.cmakeFeature "feather_tk_API" "GL_4_1")
diff --git a/pkgs/by-name/jf/jfbview/package.nix b/pkgs/by-name/jf/jfbview/package.nix
index 8d099de18acc..d63989e138b1 100644
--- a/pkgs/by-name/jf/jfbview/package.nix
+++ b/pkgs/by-name/jf/jfbview/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" false)
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "/") # relative to $out
   ];
 
diff --git a/pkgs/by-name/li/libjson-rpc-cpp/package.nix b/pkgs/by-name/li/libjson-rpc-cpp/package.nix
index a898b6ffee29..b38ba9ea3e07 100644
--- a/pkgs/by-name/li/libjson-rpc-cpp/package.nix
+++ b/pkgs/by-name/li/libjson-rpc-cpp/package.nix
@@ -65,8 +65,7 @@ stdenv.mkDerivation rec {
   # require write permission to absolute paths
   configurePhase = ''
     runHook preConfigure
-    cmake .. -DCMAKE_INSTALL_PREFIX=$(pwd)/Install \
-             -DCMAKE_BUILD_TYPE=Release
+    cmake .. -DCMAKE_INSTALL_PREFIX=$(pwd)/Install
     runHook postConfigure
   '';
 
diff --git a/pkgs/by-name/me/melodeon/package.nix b/pkgs/by-name/me/melodeon/package.nix
index b2107ac689b6..abbdac9d1b85 100644
--- a/pkgs/by-name/me/melodeon/package.nix
+++ b/pkgs/by-name/me/melodeon/package.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
-
   meta = {
     description = "QWebEngine wrapper for MaterialSkin on Lyrion Music Server (formerly Logitech Media Server)";
     mainProgram = "melodeon";
diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
index 5670e6bf3e12..077cfdd1305a 100644
--- a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
+++ b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
@@ -86,7 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DSTATIC_BUILD=OFF"
     "-DORTHANC_FRAMEWORK_SOURCE=system"
     "-DORTHANC_FRAMEWORK_ROOT=${orthanc.framework}/include/orthanc-framework"
diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
index ca8e98654831..c642ec209a69 100644
--- a/pkgs/by-name/or/orthanc/package.nix
+++ b/pkgs/by-name/or/orthanc/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "DCMTK_DICTIONARY_DIR_AUTO" "${dcmtk}/share/dcmtk-${dcmtk.version}")
     (lib.cmakeFeature "DCMTK_LIBRARIES" "dcmjpls;oflog;ofstd")
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
 
     (lib.cmakeBool "BUILD_CONNECTIVITY_CHECKS" false)
     (lib.cmakeBool "UNIT_TESTS_WITH_HTTP_CONNEXIONS" false)
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index cf982a0ceabf..95d1de8a7c34 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -16,6 +16,7 @@
   libXrandr,
   libXtst,
   ladspaH,
+  debug ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,9 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     ladspaH
   ];
 
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Debug")
-  ];
+  cmakeBuildType = if debug then "Debug" else "Release";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 42255102d626..b9dda6f644ea 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -142,7 +142,7 @@ buildDotnetModule rec {
       fi
 
       SOURCE="${src}/src/Infrastructure/src/Emulator/Cores"
-      CMAKE_CONF_FLAGS="-DTARGET_ARCH=$CORE -DTARGET_WORD_SIZE=$BITS -DCMAKE_BUILD_TYPE=Release -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=$out/lib"
+      CMAKE_CONF_FLAGS="-DTARGET_ARCH=$CORE -DTARGET_WORD_SIZE=$BITS -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=$out/lib"
       CORE_DIR=build/$CORE/$ENDIAN
       mkdir -p $CORE_DIR
       pushd $CORE_DIR
diff --git a/pkgs/by-name/re/retrofe/package.nix b/pkgs/by-name/re/retrofe/package.nix
index 39953bac869c..279c5a8bbbdb 100644
--- a/pkgs/by-name/re/retrofe/package.nix
+++ b/pkgs/by-name/re/retrofe/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
   configurePhase = ''
     runHook preConfigure
 
-    cmake RetroFE/Source -BRetroFE/Build -DCMAKE_BUILD_TYPE=Release \
+    cmake RetroFE/Source -BRetroFE/Build \
       -DVERSION_MAJOR=0 -DVERSION_MINOR=0 -DVERSION_BUILD=0 \
 
     runHook postConfigure
diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index d77797846d5d..7536eee986b9 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -32,9 +32,6 @@ stdenv.mkDerivation rec {
     wrapGAppsHook4
     qt6.wrapQtAppsHook
   ];
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "\"Release\"")
-  ];
 
   dontWrapGApps = true;
 
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index 31cdba5fd795..a018da04acd3 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -114,8 +114,6 @@ stdenv.mkDerivation {
     --replace-fail "port = client.createPort (portName, forInput, false);" "port = client.createPort (portName, forInput, true);"
   '';
 
-  cmakeBuildType = "Release";
-
   strictDeps = true;
 
   preBuild = ''
diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
index 5ae151e0cf69..3d791f465dd1 100644
--- a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
+++ b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DUSE_SYSTEM_CPR=ON"
-    "-DCMAKE_BUILD_TYPE=Release"
   ];
 
   # Wrapper script because the things are hardcoded so we just
diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index 5d5ccf4b8147..ecbbc5d589bf 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -25,7 +25,7 @@
   rsync,
 
   appName,
-  CMAKE_BUILD_TYPE ? "RelWithDebInfo", # "Choose the type of build, recommended options are: Debug Release RelWithDebInfo"
+  debug ? false,
 }:
 assert lib.assertOneOf "appName" appName [
   "vanillatd"
@@ -64,12 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
+  cmakeBuildType = if debug then "Debug" else "Release";
   cmakeFlags = [
     (lib.cmakeBool "BUILD_VANILLATD" (appName == "vanillatd"))
     (lib.cmakeBool "BUILD_VANILLARA" (appName == "vanillara"))
     (lib.cmakeBool "BUILD_REMASTERTD" (appName == "remastertd"))
     (lib.cmakeBool "BUILD_REMASTERRA" (appName == "remasterra"))
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" CMAKE_BUILD_TYPE)
   ];
 
   # TODO: Fix this from the upstream
diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
index 18d5bf31f71e..4e1377595d18 100644
--- a/pkgs/by-name/wt/wtf/package.nix
+++ b/pkgs/by-name/wt/wtf/package.nix
@@ -26,10 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "source/src";
 
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
-  ];
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/xl/xlink/package.nix b/pkgs/by-name/xl/xlink/package.nix
index 4b0ba60a0fd8..e5cbfac8dd29 100644
--- a/pkgs/by-name/xl/xlink/package.nix
+++ b/pkgs/by-name/xl/xlink/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "XLINK_BUILD_EXAMPLES" true)
     (lib.cmakeBool "XLINK_BUILD_TESTS" true)
     (lib.cmakeBool "XLINK_LIBUSB_SYSTEM" true)
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
   ];
 
   postInstall = ''
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 2ad683977328..9b4dd864aea6 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -457,8 +457,6 @@ stdenv.mkDerivation (
       LDFLAGS = "-Wl,--build-id=sha1";
     };
 
-    cmakeBuildType = "Release";
-
     cmakeFlags =
       let
         # These flags influence llvm-config's BuildVariables.inc in addition to the
@@ -561,7 +559,9 @@ stdenv.mkDerivation (
       mkdir -p $python/share
       mv $out/share/opt-viewer $python/share/opt-viewer
       moveToOutput "bin/llvm-config*" "$dev"
-      substituteInPlace "$dev/lib/cmake/llvm/LLVMExports-${lib.toLower finalAttrs.finalPackage.cmakeBuildType}.cmake" \
+      substituteInPlace "$dev/lib/cmake/llvm/LLVMExports-${
+        lib.toLower finalAttrs.finalPackage.cmakeBuildType or "release"
+      }.cmake" \
         --replace-fail "$out/bin/llvm-config" "$dev/bin/llvm-config"
       substituteInPlace "$dev/lib/cmake/llvm/LLVMConfig.cmake" \
         --replace-fail 'set(LLVM_BINARY_DIR "''${LLVM_INSTALL_PREFIX}")' 'set(LLVM_BINARY_DIR "'"$lib"'")'
diff --git a/pkgs/development/libraries/ipu6-camera-hal/default.nix b/pkgs/development/libraries/ipu6-camera-hal/default.nix
index d2cd970014a6..30940eb1ea14 100644
--- a/pkgs/development/libraries/ipu6-camera-hal/default.nix
+++ b/pkgs/development/libraries/ipu6-camera-hal/default.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
index 60127e37eadc..e2ae3fcb1b7f 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DCMAKE_POLICY_DEFAULT_CMP0069=NEW"
     # "-DDL_KERNELS=ON" # Not needed, slow to build
     # CK_USE_CODEGEN Required for migraphx which uses device_gemm_multiple_d.hpp
diff --git a/pkgs/development/rocm-modules/6/hipcc/default.nix b/pkgs/development/rocm-modules/6/hipcc/default.nix
index 1ed7dd6f4271..085ecd2764f8 100644
--- a/pkgs/development/rocm-modules/6/hipcc/default.nix
+++ b/pkgs/development/rocm-modules/6/hipcc/default.nix
@@ -34,9 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/bin/lsb_release" "${lsb-release}/bin/lsb_release"
   '';
 
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
-  ];
   postInstall = ''
     rm -r $out/hip/bin
     ln -s $out/bin $out/hip/bin
diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index a4b00cc2a744..8c3e02c1f868 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -218,7 +218,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMIOPEN_USE_SQLITE_PERFDB=ON"
     "-DCMAKE_VERBOSE_MAKEFILE=ON"
     "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
-    "-DCMAKE_BUILD_TYPE=Release"
 
     # needs to stream to stdout so bzcat rather than bunzip2
     "-DUNZIPPER=${bzip2}/bin/bzcat"
diff --git a/pkgs/development/rocm-modules/6/rccl/default.nix b/pkgs/development/rocm-modules/6/rccl/default.nix
index af55ded29c50..a27f65e93ea5 100644
--- a/pkgs/development/rocm-modules/6/rccl/default.nix
+++ b/pkgs/development/rocm-modules/6/rccl/default.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DHIP_CLANG_NUM_PARALLEL_JOBS=4"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DROCM_PATH=${clr}"
     "-DHIP_COMPILER=${clr}/bin/amdclang++"
     "-DCMAKE_CXX_COMPILER=${clr}/bin/amdclang++"
diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
index 487c3b460a96..bcf4f2b3ab5c 100644
--- a/pkgs/development/rocm-modules/6/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/6/rocmlir/default.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${llvmNativeTarget}"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DLLVM_USE_LINKER=lld"
     "-DLLVM_ENABLE_ZSTD=FORCE_ON"
     "-DLLVM_ENABLE_ZLIB=FORCE_ON"
diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
index a47da7a68a2a..229855d6a275 100644
--- a/pkgs/development/rocm-modules/6/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsolver/default.nix
@@ -83,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DHIP_CLANG_NUM_PARALLEL_JOBS=4"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DCMAKE_VERBOSE_MAKEFILE=ON"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
