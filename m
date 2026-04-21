From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] compiler-rt: iOS + iOS Simulator support
Date: Tue, 21 Apr 2026 14:27:28 +0000
Message-ID: <512100.patch.6d4a6d8ed44a@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/6d4a6d8ed44ad8d9a03c9901716d86d34097ab51
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable COMPILER_RT_ENABLE_IOS without sanitizers; key the DARWIN_*
ARCHS/SYSROOT cmake flags on xcodePlatform (simulator uses iossim).
---
 .../llvm/common/compiler-rt/default.nix       | 100 ++++++++++++++----
 1 file changed, 79 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 3e051ad2c88e..708a052f2901 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -58,8 +58,24 @@ let
   # use clean up the `cmakeFlags` rats nest below.
   haveLibcxx = stdenv.cc.libcxx != null;
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
-  inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
-  noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
+  inherit (stdenv.hostPlatform)
+    isMusl
+    isAarch64
+    isWindows
+    isiOS
+    isiOSSimulator
+    ;
+  # Long form (iphoneos / iphonesimulator / macosx) = lowercased xcodePlatform.
+  # Short form (ios / iossim / osx) = LLVM's compiler-rt DARWIN_<X>_* vocabulary.
+  darwinLongPlatform = lib.toLower (stdenv.hostPlatform.xcodePlatform or "MacOSX");
+  darwinCmakePlatform =
+    {
+      iphoneos = "ios";
+      iphonesimulator = "iossim";
+      macosx = "osx";
+    }
+    .${darwinLongPlatform};
+  noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows || isiOS;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -129,9 +145,15 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
   buildInputs =
-    lib.optionals (!stdenv.hostPlatform.useLLVM) [
-      python3 # FIXME: infinite recursion for pkgsLLVM
-    ]
+    lib.optionals
+      (
+        !stdenv.hostPlatform.useLLVM
+        # avoid llvm when cross compiling from darwin
+        && !(stdenv.hostPlatform.isDarwin && stdenv.buildPlatform != stdenv.hostPlatform)
+      )
+      [
+        python3 # FIXME: infinite recursion for pkgsLLVM
+      ]
     ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
     ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
 
@@ -173,12 +195,15 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals noSanitizers [
     (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" false)
   ]
-  ++ lib.optionals ((useLLVM && !haveLibcxx) || !haveLibc || bareMetal || isMusl || isDarwinStatic) [
-    (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
-    (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
-    (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
-    (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
-  ]
+  ++
+    lib.optionals
+      ((useLLVM && !haveLibcxx) || !haveLibc || bareMetal || isMusl || isDarwinStatic || isiOS)
+      [
+        (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
+        (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
+        (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
+        (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
+      ]
   ++ lib.optionals (!haveLibc || bareMetal) [
     (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
     (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
@@ -209,13 +234,25 @@ stdenv.mkDerivation (finalAttrs: {
       # Darwin support, so force it to be enabled during the first stage of the compiler-rt bootstrap.
       (lib.cmakeBool "COMPILER_RT_HAS_G_FLAG" true)
     ]
-    ++ [
+    ++ lib.optionals stdenv.hostPlatform.isMacOS [
       (lib.cmakeFeature "DARWIN_osx_ARCHS" stdenv.hostPlatform.darwinArch)
       (lib.cmakeFeature "DARWIN_osx_BUILTIN_ARCHS" stdenv.hostPlatform.darwinArch)
       (lib.cmakeFeature "SANITIZER_MIN_OSX_VERSION" stdenv.hostPlatform.darwinMinVersion)
+    ]
+    ++ [
       # `COMPILER_RT_DEFAULT_TARGET_ONLY` does not apply to Darwin:
       # https://github.com/llvm/llvm-project/blob/27ef42bec80b6c010b7b3729ed0528619521a690/compiler-rt/cmake/base-config-ix.cmake#L153
-      (lib.cmakeBool "COMPILER_RT_ENABLE_IOS" false)
+      (lib.cmakeBool "COMPILER_RT_ENABLE_IOS" stdenv.hostPlatform.isiOS)
+      (lib.cmakeBool "COMPILER_RT_ENABLE_TVOS" false)
+      (lib.cmakeBool "COMPILER_RT_ENABLE_WATCHOS" false)
+    ]
+    # for iOS cross compilation set macosx targets to empty to
+    # avoid building for macos.
+    ++ lib.optionals stdenv.hostPlatform.isiOS [
+      (lib.cmakeFeature "DARWIN_osx_ARCHS" "")
+      (lib.cmakeFeature "DARWIN_osx_BUILTIN_ARCHS" "")
+      (lib.cmakeFeature "DARWIN_${darwinCmakePlatform}_ARCHS" stdenv.hostPlatform.darwinArch)
+      (lib.cmakeFeature "DARWIN_${darwinCmakePlatform}_BUILTIN_ARCHS" stdenv.hostPlatform.darwinArch)
     ]
   )
   ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
@@ -288,18 +325,39 @@ stdenv.mkDerivation (finalAttrs: {
         ''
           substituteInPlace cmake/Modules/AddCompilerRT.cmake \
             --replace-fail 'find_program(CODESIGN codesign)' ""
-        '';
+        ''
+    + lib.optionalString isiOS ''
+      substituteInPlace cmake/config-ix.cmake \
+        --replace-fail 'set(DARWIN_ios_MIN_VER 9.0)' \
+                       'set(DARWIN_ios_MIN_VER ${stdenv.hostPlatform.darwinMinVersion})'
+    '';
 
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cmakeFlagsArray+=(
-      "-DDARWIN_macosx_CACHED_SYSROOT=$SDKROOT"
-      "-DDARWIN_macosx_OVERRIDE_SDK_VERSION=$(jq -r .Version "$SDKROOT/SDKSettings.json")"
-    )
-  '';
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin (
+    let
+      sdkVersion = ''$(jq -r .Version "$SDKROOT/SDKSettings.json")'';
+    in
+    ''
+      cmakeFlagsArray+=(
+        "-DDARWIN_${darwinLongPlatform}_CACHED_SYSROOT=$SDKROOT"
+        "-DDARWIN_${darwinLongPlatform}_OVERRIDE_SDK_VERSION=${sdkVersion}"
+    ''
+    + lib.optionalString isiOS ''
+      "-DDARWIN_macosx_OVERRIDE_SDK_VERSION=${sdkVersion}"
+    ''
+    + lib.optionalString (!isiOSSimulator && isiOS) ''
+      "-DDARWIN_iphonesimulator_OVERRIDE_SDK_VERSION=${sdkVersion}"
+    ''
+    + lib.optionalString isiOSSimulator ''
+      "-DDARWIN_iphoneos_OVERRIDE_SDK_VERSION=${sdkVersion}"
+    ''
+    + ''
+      )
+    ''
+  );
 
   # Hack around weird upstream RPATH bug
   postInstall =
-    lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    lib.optionalString stdenv.hostPlatform.isMacOS ''
       ln -s "$out/lib"/*/* "$out/lib"
     ''
     + lib.optionalString (useLLVM && stdenv.hostPlatform.isLinux) ''
