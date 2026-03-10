From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] obs-studio: fully working on darwin
Date: Tue, 10 Mar 2026 23:13:59 +0000
Message-ID: <498663.patch.c8dc8dc84a1c@nixpkgs.nixlore.dev>
In-Reply-To: <498663@nixpkgs.nixlore.dev>
References: <498663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498663/commits/c8dc8dc84a1c0e1a563e06b7a11f0417049bad79
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

External PLIST

For some reason this isn't in the main sourcetree for OBS

Providing cmake with more information

Actual building from source on the darwin side

Large attempts at de-duplication

passing through buildType

obs-studio-darwin: linked against python directly

obs-studio-darwin: added switch for browserSuppport
---
 .../video/obs-studio/CMakeUserPresets.json    |   6 +-
 pkgs/applications/video/obs-studio/Info.plist |  42 +++
 .../obs-studio/darwin-source-fixes.patch      | 120 +++++++
 pkgs/applications/video/obs-studio/darwin.nix | 292 ++++++++++++++++--
 .../applications/video/obs-studio/default.nix | 189 +++++++++++-
 pkgs/applications/video/obs-studio/linux.nix  | 159 ++--------
 6 files changed, 641 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/Info.plist
 create mode 100644 pkgs/applications/video/obs-studio/darwin-source-fixes.patch

diff --git a/pkgs/applications/video/obs-studio/CMakeUserPresets.json b/pkgs/applications/video/obs-studio/CMakeUserPresets.json
index 932ca674c09e..090331066bee 100644
--- a/pkgs/applications/video/obs-studio/CMakeUserPresets.json
+++ b/pkgs/applications/video/obs-studio/CMakeUserPresets.json
@@ -11,7 +11,11 @@
       "name": "nixpkgs-darwin",
       "displayName": "Nixpkgs (Darwin)",
       "inherits": ["macos"],
-      "binaryDir": "${sourceDir}/build"
+      "generator": "Ninja",
+      "binaryDir": "${sourceDir}/build",
+      "cacheVariables": {
+        "CMAKE_BUILD_TYPE": "RelWithDebInfo"
+      }
     }
   ]
 }
diff --git a/pkgs/applications/video/obs-studio/Info.plist b/pkgs/applications/video/obs-studio/Info.plist
new file mode 100644
index 000000000000..907c77b8a663
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/Info.plist
@@ -0,0 +1,42 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+	<key>CFBundleDisplayName</key>
+	<string>OBS Studio</string>
+	<key>CFBundleExecutable</key>
+	<string>OBS</string>
+	<key>CFBundleIconFile</key>
+	<string>AppIcon.icns</string>
+	<key>CFBundleIdentifier</key>
+	<string>com.obsproject.obs-studio</string>
+	<key>CFBundleName</key>
+	<string>OBS</string>
+	<key>CFBundlePackageType</key>
+	<string>APPL</string>
+	<key>CFBundleShortVersionString</key>
+	<string>32.1.1</string>
+	<key>CFBundleVersion</key>
+	<string>1</string>
+	<key>LSAppNapIsDisabled</key>
+	<true/>
+	<key>NSAppleEventsUsageDescription</key>
+	<string>OBS needs to access background events to enable hotkeys while not in focus.</string>
+	<key>NSCameraReactionEffectGesturesEnabledDefault</key>
+	<false/>
+	<key>NSCameraUsageDescription</key>
+	<string>OBS needs to access the camera to enable camera sources to work.</string>
+	<key>NSHighResolutionCapable</key>
+	<true/>
+	<key>NSHumanReadableCopyright</key>
+	<string>(c) 2012-2026 Lain Bailey</string>
+	<key>NSMicrophoneUsageDescription</key>
+	<string>OBS needs to access the microphone to enable audio input.</string>
+	<key>SUFeedURL</key>
+	<string></string>
+	<key>SUPublicEDKey</key>
+	<string></string>
+	<key>SUScheduledCheckInterval</key>
+	<integer>0</integer>
+</dict>
+</plist>
diff --git a/pkgs/applications/video/obs-studio/darwin-source-fixes.patch b/pkgs/applications/video/obs-studio/darwin-source-fixes.patch
new file mode 100644
index 000000000000..8a4b4977d731
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/darwin-source-fixes.patch
@@ -0,0 +1,120 @@
+diff --git a/plugins/mac-avcapture/OBSAVCapture.m b/plugins/mac-avcapture/OBSAVCapture.m
+index 2b2716a..6a4eb3a 100644
+--- a/plugins/mac-avcapture/OBSAVCapture.m
++++ b/plugins/mac-avcapture/OBSAVCapture.m
+@@ -775,7 +775,10 @@ + (NSString *)effectsWarningForDevice:(AVCaptureDevice *)device
+         }
+     }
+     if (@available(macOS 15.0, *)) {
+-        if (device.backgroundReplacementActive) {
++        SEL backgroundReplacementActiveSelector = @selector(backgroundReplacementActive);
++        BOOL (*backgroundReplacementActiveFn)(id, SEL) = (BOOL (*)(id, SEL))[device methodForSelector:backgroundReplacementActiveSelector];
++        if ([device respondsToSelector:backgroundReplacementActiveSelector] && backgroundReplacementActiveFn &&
++            backgroundReplacementActiveFn(device, backgroundReplacementActiveSelector)) {
+             effectWarning = @"Warning.Effect.BackgroundReplacement";
+             effectsCount++;
+         }
+diff --git a/plugins/mac-videotoolbox/encoder.c b/plugins/mac-videotoolbox/encoder.c
+index 0eca6b9..7d668db 100644
+--- a/plugins/mac-videotoolbox/encoder.c
++++ b/plugins/mac-videotoolbox/encoder.c
+@@ -576,6 +576,9 @@ static OSStatus session_set_props(struct vt_encoder *enc, VTCompressionSessionRe
+ 			return code;
+ 		}
+ 
++#if defined(kVTCompressionPropertyKey_SpatialAdaptiveQPLevel) \
++    && defined(kVTQPModulationLevel_Default) \
++    && defined(kVTQPModulationLevel_Disable)
+ 		if (__builtin_available(macOS 15.0, *)) {
+ 			int spatial_aq = enc->spatial_aq ? kVTQPModulationLevel_Default : kVTQPModulationLevel_Disable;
+ 			CFNumberRef spatialAQ = CFNumberCreate(kCFAllocatorDefault, kCFNumberIntType, &spatial_aq);
+@@ -588,6 +591,7 @@ static OSStatus session_set_props(struct vt_encoder *enc, VTCompressionSessionRe
+ 
+ 			CFRelease(spatialAQ);
+ 		}
++#endif
+ 	}
+ 
+ 	// This can fail depending on hardware configuration
+diff --git a/libobs-metal/MetalDevice.swift b/libobs-metal/MetalDevice.swift
+index 90dd95c..e2cc5f0 100644
+--- a/libobs-metal/MetalDevice.swift
++++ b/libobs-metal/MetalDevice.swift
+@@ -61,11 +61,7 @@ final class MetalDevice {
+         let nopVertexSource = "[[vertex]] float4 vsNop() { return (float4)0; }"
+ 
+         let compileOptions = MTLCompileOptions()
+-        if #available(macOS 15, *) {
+-            compileOptions.mathMode = .fast
+-        } else {
+-            compileOptions.fastMathEnabled = true
+-        }
++        compileOptions.fastMathEnabled = true
+ 
+         guard let library = try? device.makeLibrary(source: nopVertexSource, options: compileOptions),
+             let function = library.makeFunction(name: "vsNop")
+diff --git a/libobs-metal/MTLOrigin+Extensions.swift b/libobs-metal/MTLOrigin+Extensions.swift
+index c2d6ae2..7079ae8 100644
+--- a/libobs-metal/MTLOrigin+Extensions.swift
++++ b/libobs-metal/MTLOrigin+Extensions.swift
+@@ -17,7 +17,7 @@
+ import Foundation
+ import Metal
+ 
+-extension MTLOrigin: @retroactive Equatable {
++extension MTLOrigin: Equatable {
+     public static func == (lhs: MTLOrigin, rhs: MTLOrigin) -> Bool {
+         lhs.x == rhs.x && lhs.y == rhs.y && lhs.z == rhs.z
+     }
+diff --git a/libobs-metal/MTLRegion+Extensions.swift b/libobs-metal/MTLRegion+Extensions.swift
+index 1b3978b..37c8a73 100644
+--- a/libobs-metal/MTLRegion+Extensions.swift
++++ b/libobs-metal/MTLRegion+Extensions.swift
+@@ -17,7 +17,7 @@
+ import Foundation
+ import Metal
+ 
+-extension MTLRegion: @retroactive Equatable {
++extension MTLRegion: Equatable {
+     public static func == (lhs: MTLRegion, rhs: MTLRegion) -> Bool {
+         lhs.origin == rhs.origin && lhs.size == rhs.size
+     }
+diff --git a/libobs-metal/MTLSize+Extensions.swift b/libobs-metal/MTLSize+Extensions.swift
+index 2e4c0f6..c061dd2 100644
+--- a/libobs-metal/MTLSize+Extensions.swift
++++ b/libobs-metal/MTLSize+Extensions.swift
+@@ -17,7 +17,7 @@
+ import Foundation
+ import Metal
+ 
+-extension MTLSize: @retroactive Equatable {
++extension MTLSize: Equatable {
+     public static func == (lhs: MTLSize, rhs: MTLSize) -> Bool {
+         lhs.width == rhs.width && lhs.height == rhs.height && lhs.depth == rhs.depth
+     }
+diff --git a/libobs-metal/MTLViewport+Extensions.swift b/libobs-metal/MTLViewport+Extensions.swift
+index 9304066..6c61d66 100644
+--- a/libobs-metal/MTLViewport+Extensions.swift
++++ b/libobs-metal/MTLViewport+Extensions.swift
+@@ -17,7 +17,7 @@
+ import Foundation
+ import Metal
+ 
+-extension MTLViewport: @retroactive Equatable {
++extension MTLViewport: Equatable {
+     /// Checks two ``MTLViewPort`` objects for equality
+     /// - Parameters:
+     ///   - lhs: First ``MTLViewPort``object
+diff --git a/libobs-metal/OBSShader.swift b/libobs-metal/OBSShader.swift
+index 9cd92c8..d235203 100644
+--- a/libobs-metal/OBSShader.swift
++++ b/libobs-metal/OBSShader.swift
+@@ -542,7 +542,7 @@ private func convertGSParam(_ shader: UnsafeMutablePointer<gs_shader>, parameter
+                 textures: [],
+                 samplers: [],
+                 arguments: [],
+-                gsFunction: function,
++                gsFunction: function
+             )
+ 
+             for j in 0..<function.pointee.params.num {
diff --git a/pkgs/applications/video/obs-studio/darwin.nix b/pkgs/applications/video/obs-studio/darwin.nix
index ced65befcd3c..9265c4d31370 100644
--- a/pkgs/applications/video/obs-studio/darwin.nix
+++ b/pkgs/applications/video/obs-studio/darwin.nix
@@ -1,48 +1,288 @@
 {
-  stdenvNoCC,
   lib,
-  fetchurl,
-  undmg,
-  pname,
-  version,
-  meta,
+  stdenv,
+  perl,
+  swift,
+  swiftpm,
+  luajit,
+  python311,
+  freetype,
+  fontconfig,
+  libiconv,
+  rnnoise,
+  srt,
+  mkObsCefPackage,
+  browserSupport ? true,
+  scriptingSupport ? true,
 }:
 
 let
-  sources = {
-    "x86_64-darwin" = {
-      url = "https://cdn-fastly.obsproject.com/downloads/obs-studio-${version}-macos-intel.dmg";
-      hash = "sha256-fWEPWrHJ0UKQ2CfkSbLMntmbuLSaiQ0crPBhGs6+RPo=";
+  inherit (lib) optionals;
+
+  cef = mkObsCefPackage {
+    version = "6533";
+    revision = "5";
+    platformMap = {
+      aarch64-darwin = "macos_arm64";
+      x86_64-darwin = "macos_x86_64";
     };
-    "aarch64-darwin" = {
-      url = "https://cdn-fastly.obsproject.com/downloads/obs-studio-${version}-macos-apple.dmg";
-      hash = "sha256-fAVmRGNqeUyxgoGvmNVLV5WtiwmF6VDZO4xRC2RbYpg=";
+    hashes = {
+      aarch64-darwin = "sha256-QptQ509sF03P4vFNggS1St1Jfqr+EX97ac5rsjVNJiY=";
+      x86_64-darwin = "sha256-N791caSMXfqFGYF+SpCjUDoOsw+erdavTz54PjY/Jyo=";
     };
   };
 in
-stdenvNoCC.mkDerivation {
-  inherit pname version;
+{
+  preset = "nixpkgs-darwin";
+
+  inherit cef;
+
+  patches = [
+    ./darwin-source-fixes.patch
+  ];
+
+  extraNativeBuildInputs = [
+    perl
+    swift
+    swiftpm
+  ];
+
+  extraBuildInputs = [
+    fontconfig
+    freetype
+    libiconv
+    rnnoise
+    srt
+  ]
+  ++ optionals scriptingSupport [
+    luajit
+    python311
+  ];
+
+  postPatch = ''
+                substituteInPlace cmake/macos/defaults.cmake \
+                  --replace-fail 'include(buildspec)' ""
+
+                # The upstream release pipeline uses the Xcode generator; nixpkgs uses Ninja
+                # so the build can run in the sandbox without depending on xcodebuild.
+                substituteInPlace cmake/macos/compilerconfig.cmake \
+                  --replace-fail 'if(NOT XCODE)' 'if(FALSE)' \
+                  --replace-fail 'check_sdk_requirements()' ""
+
+                substituteInPlace CMakeLists.txt \
+                  --replace-fail 'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL})' \
+                             'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL} LANGUAGES C CXX OBJC OBJCXX Swift)'
+
+                substituteInPlace frontend/CMakeLists.txt \
+                  --replace-fail 'add_executable(OBS::studio ALIAS obs-studio)' 'add_executable(OBS::studio ALIAS obs-studio)
+
+        target_link_options(obs-studio PRIVATE LINKER:-headerpad_max_install_names)'
+
+                substituteInPlace frontend/CMakeLists.txt \
+                  --replace-fail '        DL_''${graphics_library_U}="$<$<IF:$<PLATFORM_ID:Windows>,TARGET_FILE_NAME,TARGET_SONAME_FILE_NAME>:OBS::libobs-''${graphics_library}>"
+    ' '        DL_''${graphics_library_U}="$<$<PLATFORM_ID:Darwin>:@executable_path/../Frameworks/$<TARGET_SONAME_FILE_NAME:OBS::libobs-''${graphics_library}>>$<$<PLATFORM_ID:Windows>:$<TARGET_FILE_NAME:OBS::libobs-''${graphics_library}>>$<$<AND:$<NOT:$<PLATFORM_ID:Windows>>,$<NOT:$<PLATFORM_ID:Darwin>>>:$<TARGET_SONAME_FILE_NAME:OBS::libobs-''${graphics_library}>>"
+    '
+
+                substituteInPlace plugins/obs-ffmpeg/ffmpeg-mux/CMakeLists.txt \
+                  --replace-fail 'add_executable(OBS::ffmpeg-mux ALIAS obs-ffmpeg-mux)' 'add_executable(OBS::ffmpeg-mux ALIAS obs-ffmpeg-mux)
+
+        target_link_options(obs-ffmpeg-mux PRIVATE LINKER:-headerpad_max_install_names)'
+
+                substituteInPlace libobs-metal/CMakeLists.txt \
+                  --replace-fail 'target_link_libraries(libobs-metal PRIVATE OBS::libobs)' 'target_link_libraries(libobs-metal PRIVATE OBS::libobs)
+
+            target_compile_options(
+              libobs-metal
+              PRIVATE
+                "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-import-objc-header ''${CMAKE_CURRENT_SOURCE_DIR}/libobs-metal-Bridging-Header.h>"
+                "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fmodules>"
+                "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fcxx-modules>"
+            )
+
+            set_target_properties(
+              libobs-metal
+              PROPERTIES
+                Swift_LANGUAGE_VERSION 5
+                Swift_MODULE_NAME libobs_metal
+            )'
+
+                # Upstream relies on Xcode target attributes to turn on Objective-C ARC and
+                # modules for the macOS capture plugins. With Ninja we need real compiler
+                # flags or @import-based sources fail to compile.
+                substituteInPlace plugins/mac-avcapture/CMakeLists.txt \
+                  --replace-fail 'target_include_directories(mac-avcapture-legacy PRIVATE legacy)' 'target_include_directories(mac-avcapture-legacy PRIVATE legacy)
+
+            target_compile_options(mac-avcapture-legacy PRIVATE -fobjc-arc)' \
+                  --replace-fail 'target_link_libraries(mac-avcapture PRIVATE OBS::libobs)' 'target_link_libraries(mac-avcapture PRIVATE OBS::libobs)
+
+            target_compile_options(mac-avcapture PRIVATE -fobjc-arc -fmodules)'
+
+                substituteInPlace cmake/macos/helpers.cmake \
+                  --replace-fail '        COMMAND /bin/ln -fs obs-frontend-api.dylib libobs-frontend-api.1.dylib' '        COMMAND "''${CMAKE_COMMAND}" -E true' \
+                  --replace-fail '        WORKING_DIRECTORY "$<TARGET_BUNDLE_CONTENT_DIR:''${target}>/Frameworks"' "" \
+                  --replace-fail '        COMMENT "Create symlink for legacy obs-frontend-api"' '        COMMENT "Skip legacy obs-frontend-api symlink for nixpkgs"'
+
+                # OBS enables SWIG's Python stable ABI on Windows and macOS, but we only
+                # need the Windows path here; deleting the argument entirely breaks CMake.
+                substituteInPlace shared/obs-scripting/obspython/CMakeLists.txt \
+                  --replace-fail '$<$<PLATFORM_ID:Windows,Darwin>:-py3-stable-abi>' '$<$<PLATFORM_ID:Windows>:-py3-stable-abi>'
+                substituteInPlace shared/obs-scripting/cmake/python.cmake \
+                  --replace-fail '$<$<PLATFORM_ID:Windows,Darwin>:-py3-stable-abi>' '$<$<PLATFORM_ID:Windows>:-py3-stable-abi>' \
+                  --replace-fail 'target_link_libraries(obs-scripting PRIVATE $<$<PLATFORM_ID:Linux,FreeBSD,OpenBSD>:Python::Python>)' 'target_link_libraries(obs-scripting PRIVATE $<$<PLATFORM_ID:Linux,FreeBSD,OpenBSD,Darwin>:Python::Python>)' \
+                  --replace-fail 'target_link_options(obs-scripting PRIVATE $<$<PLATFORM_ID:Darwin>:LINKER:-undefined,dynamic_lookup>)' ""
+  '';
 
-  src = fetchurl (
-    sources.${stdenvNoCC.system} or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}")
-  );
+  # curl 8's header-side typechecker rejects several legacy OBS call sites.
+  nixCflagsCompile = [ "-DCURL_DISABLE_TYPECHECK" ];
 
-  nativeBuildInputs = [ undmg ];
+  dontWrapQtApps = true;
 
-  sourceRoot = ".";
+  cmakeFlags = [
+    "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
+    "-DCMAKE_Swift_COMPILER=${swift}/bin/swiftc"
+    "-DOBS_CODESIGN_IDENTITY=-"
+    "-DPython_ROOT_DIR=${python311}"
+    "-DPython_EXECUTABLE=${python311.interpreter}"
+    "-DSPARKLE_APPCAST_URL=" # Disabling Sparkle, Nix can handle updating
+    "-DSPARKLE_PUBLIC_KEY="
+    "-DENABLE_AJA=OFF" # Not really a thing on Darwin anyways
+    "-DENABLE_DECKLINK=OFF"
+    "-DENABLE_QSV11=OFF"
+    "-DENABLE_SYPHON=OFF"
+    "-DENABLE_VIRTUALCAM=OFF"
+    "-DENABLE_VLC=OFF" # LibVLC isn't packaged for Darwin
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    cmake --build . --parallel
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
+    cmake --install . --prefix "$out/Applications"
+
+    app="$out/Applications/OBS.app"
+    frameworks="$app/Contents/Frameworks"
+    plugins="$app/Contents/PlugIns"
+    macos="$app/Contents/MacOS"
+    resources="$app/Contents/Resources"
+    plist="$app/Contents/Info.plist"
+    script_modules="$resources"
+
+    mkdir -p "$frameworks" "$plugins" "$script_modules"
+
+    rewrite_dep() {
+      local binary="$1"
+      local old="$2"
+      local new="$3"
+      install_name_tool -change "$old" "$new" "$binary" 2>/dev/null || true
+    }
+
+    set_id() {
+      local binary="$1"
+      local new_id="$2"
+      install_name_tool -id "$new_id" "$binary"
+    }
+
+    # Xcode normally embeds these OBS-private libraries into the app bundle.
+    # Under Ninja we need to copy them manually and rewrite the wrapped
+    # executables away from build-tree-relative install names.
+    cp -R libobs/libobs.framework \
+       frontend/api/obs-frontend-api.dylib \
+       libobs-opengl/libobs-opengl.dylib \
+       libobs-metal/libobs-metal.dylib \
+       shared/obs-scripting/obs-scripting.dylib \
+       "$frameworks/"
+
+    cp shared/obs-scripting/obslua/obslua.so \
+       shared/obs-scripting/obspython/_obspython.so \
+       "$script_modules/"
+
+    ${lib.optionalString browserSupport ''
+      cp -R "${cef}/${cef.buildType}/Chromium Embedded Framework.framework" "$frameworks/"
+
+      while IFS= read -r helper; do
+        cp -R "$helper" "$frameworks/"
+      done < <(find plugins/obs-browser -maxdepth 1 -name 'OBS Helper*.app' -type d | sort)
+    ''}
+
+    while IFS= read -r plugin; do
+      cp -R "$plugin" "$plugins/"
+    done < <(find plugins frontend/plugins -name '*.plugin' -type d | sort)
+
+    while IFS= read -r binary; do
+      rewrite_dep "$binary" \
+        "libobs/libobs.framework/Versions/A/libobs" \
+        "@loader_path/../../../../Frameworks/libobs.framework/Versions/A/libobs"
+      rewrite_dep "$binary" \
+        "frontend/api/obs-frontend-api.dylib" \
+        "@loader_path/../../../../Frameworks/obs-frontend-api.dylib"
+      rewrite_dep "$binary" \
+        "shared/obs-scripting/obs-scripting.dylib" \
+        "@loader_path/../../../../Frameworks/obs-scripting.dylib"
+    done < <(find "$plugins" -path '*/Contents/MacOS/*' -type f | sort)
+
+    set_id "$frameworks/libobs.framework/Versions/A/libobs" "@rpath/libobs.framework/Versions/A/libobs"
+    set_id "$frameworks/obs-frontend-api.dylib" "@rpath/obs-frontend-api.dylib"
+    set_id "$frameworks/libobs-opengl.dylib" "@rpath/libobs-opengl.dylib"
+    set_id "$frameworks/libobs-metal.dylib" "@rpath/libobs-metal.dylib"
+    set_id "$frameworks/obs-scripting.dylib" "@rpath/obs-scripting.dylib"
+
+    for binary in \
+      "$frameworks/obs-frontend-api.dylib" \
+      "$frameworks/libobs-opengl.dylib" \
+      "$frameworks/libobs-metal.dylib"; do
+      rewrite_dep "$binary" \
+        "libobs/libobs.framework/Versions/A/libobs" \
+        "@loader_path/libobs.framework/Versions/A/libobs"
+    done
+
+    rewrite_dep "$frameworks/obs-scripting.dylib" \
+      "libobs/libobs.framework/Versions/A/libobs" \
+      "@loader_path/libobs.framework/Versions/A/libobs"
+    rewrite_dep "$frameworks/obs-scripting.dylib" \
+      "frontend/api/obs-frontend-api.dylib" \
+      "@loader_path/obs-frontend-api.dylib"
+
+    for binary in "$script_modules/obslua.so" "$script_modules/_obspython.so"; do
+      rewrite_dep "$binary" \
+        "libobs/libobs.framework/Versions/A/libobs" \
+        "@loader_path/../Frameworks/libobs.framework/Versions/A/libobs"
+      rewrite_dep "$binary" \
+        "frontend/api/obs-frontend-api.dylib" \
+        "@loader_path/../Frameworks/obs-frontend-api.dylib"
+      rewrite_dep "$binary" \
+        "shared/obs-scripting/obs-scripting.dylib" \
+        "@loader_path/../Frameworks/obs-scripting.dylib"
+    done
+
+    rewrite_dep "$macos/OBS" \
+      "frontend/api/obs-frontend-api.dylib" \
+      "@executable_path/../Frameworks/obs-frontend-api.dylib"
+    rewrite_dep "$macos/OBS" \
+      "libobs/libobs.framework/Versions/A/libobs" \
+      "@executable_path/../Frameworks/libobs.framework/Versions/A/libobs"
+    rewrite_dep "$macos/obs-ffmpeg-mux" \
+      "libobs/libobs.framework/Versions/A/libobs" \
+      "@executable_path/../Frameworks/libobs.framework/Versions/A/libobs"
+
+    cp ../cmake/macos/resources/AppIcon.icns "$resources/"
+    cp ${./Info.plist} "$plist"
+
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/OBS.app/Contents/MacOS/OBS" "$out/bin/obs"
     runHook postInstall
   '';
 
+  postFixup = ''
+    wrapQtApp "$out/Applications/OBS.app/Contents/MacOS/OBS"
+  '';
+
   meta = {
-    inherit (meta) description longDescription homepage;
-    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ philocalyst ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    platforms = lib.attrNames sources;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 28d765a57185..2e306965627e 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -1,16 +1,79 @@
 {
+  stdenv,
   stdenvNoCC,
   lib,
-  callPackage,
+  fetchurl,
+  fetchFromGitHub,
+  fetchpatch2,
   qt6Packages,
+  cmake,
+  ninja,
+  pkg-config,
+  wrapQtAppsHook ? qt6Packages.wrapQtAppsHook,
+  swig,
+  simde,
+  nix-update-script,
+  curl,
   ffmpeg-full,
-
+  jansson,
+  qtbase ? qt6Packages.qtbase,
+  qtsvg ? qt6Packages.qtsvg,
+  speex,
+  x264,
+  mbedtls,
+  cjson,
+  libdatachannel,
+  nlohmann_json,
+  qrcodegencpp,
+  websocketpp,
+  asio,
+  uthash,
+  librist,
+  libjack2,
+  browserSupport ? true,
+  scriptingSupport ? true,
 }:
 
 let
   pname = "obs-studio";
   version = "32.1.1";
 
+  mkObsCefPackage =
+    {
+      platformMap,
+      hashes,
+      revision,
+      version,
+      buildType ? "Release",
+    }:
+    stdenvNoCC.mkDerivation {
+      pname = "obs-studio-cef";
+      version = "${version}-${revision}";
+
+      src = fetchurl {
+        url = "https://cdn-fastly.obsproject.com/downloads/cef_binary_${version}_${
+          platformMap.${stdenv.hostPlatform.system}
+            or (throw "Unsupported system ${stdenv.hostPlatform.system}")
+        }_v${revision}.tar.xz";
+        hash =
+          hashes.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+      };
+
+      dontBuild = true;
+      sourceRoot = ".";
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        cp -R . "$out"
+        runHook postInstall
+      '';
+
+      passthru = {
+        inherit buildType;
+      };
+    };
+
   meta = {
     description = "Free and open source software for video recording and live streaming";
     longDescription = ''
@@ -20,11 +83,119 @@ let
     '';
     homepage = "https://obsproject.com";
   };
+
+  platformConfig =
+    if stdenv.hostPlatform.isDarwin then
+      qt6Packages.callPackage ./darwin.nix {
+        inherit browserSupport scriptingSupport;
+        inherit mkObsCefPackage;
+      }
+    else
+      qt6Packages.callPackage ./linux.nix {
+        inherit browserSupport scriptingSupport;
+        inherit mkObsCefPackage;
+      };
 in
-if stdenvNoCC.isDarwin then
-  callPackage ./darwin.nix { inherit pname version meta; }
-else
-  qt6Packages.callPackage ./linux.nix {
-    inherit pname version meta;
-    ffmpeg = ffmpeg-full;
-  }
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "obsproject";
+    repo = "obs-studio";
+    rev = finalAttrs.version;
+    hash = "sha256-OiLlYnHaW+ehHtz4N20ctkfL4WmCzI45+VUG5hHOga4=";
+    fetchSubmodules = true;
+  };
+
+  separateDebugInfo = platformConfig.separateDebugInfo or false;
+
+  patches = [
+    # Fix build with Qt 6.10 https://github.com/obsproject/obs-studio/pull/12328
+    (fetchpatch2 {
+      url = "https://github.com/obsproject/obs-studio/commit/26dfacbd4f5217258a2f1c5472a544c65a182d10.patch?full_index=1";
+      hash = "sha256-gEWDzZ+GPCR+rmytXcbiBcvzLg8VwZCveMKkvho3COI=";
+    })
+  ]
+  ++ (platformConfig.patches or [ ]);
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wrapQtAppsHook
+  ]
+  ++ lib.optional scriptingSupport swig
+  ++ (platformConfig.extraNativeBuildInputs or [ ]);
+
+  buildInputs = [
+    asio
+    cjson
+    curl
+    ffmpeg-full
+    jansson
+    libdatachannel
+    libjack2
+    librist
+    mbedtls
+    nlohmann_json
+    qrcodegencpp
+    qtbase
+    qtsvg
+    speex
+    uthash
+    websocketpp
+    x264
+  ]
+  ++ (platformConfig.extraBuildInputs or [ ]);
+
+  propagatedBuildInputs = [ simde ] ++ (platformConfig.propagatedBuildInputs or [ ]);
+
+  postUnpack =
+    lib.optionalString (browserSupport && platformConfig ? cef) ''
+      ln -s ${platformConfig.cef} cef
+    ''
+    + (platformConfig.postUnpack or "");
+
+  postPatch = ''
+    cp ${./CMakeUserPresets.json} ./CMakeUserPresets.json
+  ''
+  + (platformConfig.postPatch or "");
+
+  cmakeFlags = [
+    "--preset"
+    platformConfig.preset
+    "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
+    "-Wno-dev"
+    "-DENABLE_WEBRTC=ON"
+    (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
+    (lib.cmakeBool "ENABLE_SCRIPTING" scriptingSupport)
+  ]
+  ++ (platformConfig.cmakeFlags or [ ])
+  ++ lib.optional (browserSupport && platformConfig ? cef) "-DCEF_ROOT_DIR=../../cef";
+
+  env = (platformConfig.env or { }) // {
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        "-Wno-error=deprecated-declarations"
+        "-Wno-error=sign-compare"
+      ]
+      ++ (platformConfig.nixCflagsCompile or [ ])
+    );
+  };
+
+  dontWrapGApps = platformConfig.dontWrapGApps or false;
+  dontWrapQtApps = platformConfig.dontWrapQtApps or false;
+
+  preFixup = platformConfig.preFixup or null;
+  postFixup = platformConfig.postFixup or null;
+  buildPhase = platformConfig.buildPhase or null;
+  installPhase = platformConfig.installPhase or null;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    inherit (meta) description longDescription homepage;
+    inherit (platformConfig.meta) maintainers license platforms;
+    mainProgram = "obs";
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/linux.nix b/pkgs/applications/video/obs-studio/linux.nix
index fba714bd451d..80760ed20181 100644
--- a/pkgs/applications/video/obs-studio/linux.nix
+++ b/pkgs/applications/video/obs-studio/linux.nix
@@ -1,170 +1,92 @@
 {
   config,
-  uthash,
   lib,
   stdenv,
-  ninja,
   nv-codec-headers-12,
-  fetchFromGitHub,
-  fetchpatch2,
-  fetchurl,
   addDriverRunpath,
   autoAddDriverRunpath,
   cudaSupport ? config.cudaSupport,
-  cmake,
   fdk_aac,
-  ffmpeg,
-  jansson,
-  libjack2,
   libxkbcommon,
   libpthread-stubs,
   libxdmcp,
-  qtbase,
-  qtsvg,
-  speex,
   libv4l,
-  x264,
-  curl,
   wayland,
   libx11,
-  pkg-config,
   libvlc,
   libGL,
-  mbedtls,
   wrapGAppsHook3,
   scriptingSupport ? true,
   luajit,
-  swig,
   python3,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
   browserSupport ? true,
-  cef-binary,
   pciutils,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
   withFdk ? true,
   pipewire,
   libdrm,
-  librist,
-  cjson,
   libva,
   srt,
   qtwayland,
-  wrapQtAppsHook,
-  nlohmann_json,
-  websocketpp,
-  asio,
   decklinkSupport ? false,
   blackmagic-desktop-video,
-  libdatachannel,
   libvpl,
-  qrcodegencpp,
-  simde,
-  nix-update-script,
   extra-cmake-modules,
-  pname,
-  version,
-  meta,
+  mkObsCefPackage,
 }:
 
 let
   inherit (lib) optional optionals;
 
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
-
-  cef = cef-binary.overrideAttrs (
-    oldAttrs:
-    let
-      version = "6533";
-      revision = "6";
-    in
-    {
-      inherit version;
-
-      src = fetchurl {
-        url = "https://cdn-fastly.obsproject.com/downloads/cef_binary_${version}_linux_${
-          selectSystem {
-            aarch64-linux = "aarch64";
-            x86_64-linux = "x86_64";
-          }
-        }_v${revision}.tar.xz";
-        hash = selectSystem {
-          aarch64-linux = "sha256-ZCUURp6qKaXIh4kQhNLnP33C10Bfffp3JrLbwkswmZk=";
-          x86_64-linux = "sha256-eWMzVRmhnM3FIz9zNMWrAjAm4vPpoMxBcAfAnYZggUY=";
-        };
-      };
-    }
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "obsproject";
-    repo = "obs-studio";
-    rev = finalAttrs.version;
-    hash = "sha256-OiLlYnHaW+ehHtz4N20ctkfL4WmCzI45+VUG5hHOga4=";
-    fetchSubmodules = true;
+  cef = mkObsCefPackage {
+    version = "6533";
+    revision = "6";
+    platformMap = {
+      aarch64-linux = "linux_aarch64";
+      x86_64-linux = "linux_x86_64";
+    };
+    hashes = {
+      aarch64-linux = "sha256-ZCUURp6qKaXIh4kQhNLnP33C10Bfffp3JrLbwkswmZk=";
+      x86_64-linux = "sha256-eWMzVRmhnM3FIz9zNMWrAjAm4vPpoMxBcAfAnYZggUY=";
+    };
   };
+in
+{
+  preset = "nixpkgs-linux";
 
   separateDebugInfo = true;
 
   patches = [
     ./fix-nix-plugin-path.patch
-    # Fix build with Qt 6.10 https://github.com/obsproject/obs-studio/pull/12328
-    (fetchpatch2 {
-      url = "https://github.com/obsproject/obs-studio/commit/26dfacbd4f5217258a2f1c5472a544c65a182d10.patch?full_index=1";
-      hash = "sha256-gEWDzZ+GPCR+rmytXcbiBcvzLg8VwZCveMKkvho3COI=";
-    })
   ];
 
-  nativeBuildInputs = [
+  extraNativeBuildInputs = [
     addDriverRunpath
-    cmake
-    ninja
-    pkg-config
     wrapGAppsHook3
-    wrapQtAppsHook
     extra-cmake-modules
   ]
-  ++ optional scriptingSupport swig
   ++ optional cudaSupport autoAddDriverRunpath;
 
-  buildInputs = [
-    curl
-    ffmpeg
-    jansson
-    libjack2
+  extraBuildInputs = [
+    libGL
     libv4l
+    libvlc
     libxkbcommon
     libpthread-stubs
     libxdmcp
-    qtbase
-    qtsvg
-    speex
-    wayland
-    x264
-    libvlc
-    mbedtls
-    pciutils
-    librist
-    cjson
-    libva
-    srt
-    qtwayland
-    nlohmann_json
-    websocketpp
-    asio
-    libdatachannel
     libvpl
-    qrcodegencpp
-    uthash
+    libva
     nv-codec-headers-12
+    pciutils
+    qtwayland
+    srt
+    wayland
   ]
+  ++ optional browserSupport cef
   ++ optionals scriptingSupport [
     luajit
     python3
@@ -175,40 +97,19 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     libdrm
   ]
-  ++ optional browserSupport cef
   ++ optional withFdk fdk_aac;
 
-  propagatedBuildInputs = [ simde ];
-
-  # Copied from the obs-linuxbrowser
-  postUnpack = lib.optionalString browserSupport ''
-    ln -s ${cef} cef
-  '';
-
-  postPatch = ''
-    cp ${./CMakeUserPresets.json} ./CMakeUserPresets.json
-  '';
-
   cmakeFlags = [
-    "--preset"
-    "nixpkgs-${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}"
-    "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
-    "-Wno-dev" # kill dev warnings that are useless for packaging
     "-DENABLE_JACK=ON"
-    "-DENABLE_WEBRTC=ON"
     (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
     (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
-    (lib.cmakeBool "ENABLE_SCRIPTING" scriptingSupport)
     (lib.cmakeBool "ENABLE_ALSA" alsaSupport)
     (lib.cmakeBool "ENABLE_PULSEAUDIO" pulseaudioSupport)
     (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
     (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
-    (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
-  ]
-  ++ lib.optional browserSupport "-DCEF_ROOT_DIR=../../cef";
+  ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=deprecated-declarations"
+  nixCflagsCompile = [
     "-Wno-error=sign-compare" # https://github.com/obsproject/obs-studio/issues/10200
     "-Wno-error=stringop-overflow="
   ];
@@ -251,10 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     '')
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
-    inherit (meta) description longDescription homepage;
     maintainers = with lib.maintainers; [
       jb55
       materus
@@ -266,6 +164,5 @@ stdenv.mkDerivation (finalAttrs: {
       "i686-linux"
       "aarch64-linux"
     ];
-    mainProgram = "obs";
   };
-})
+}
