From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio: support aarch64-darwin
Date: Sat, 05 Dec 2026 16:07:09 +0000
Message-ID: <597992.patch.58645b8642d7@nixpkgs.nixlore.dev>
In-Reply-To: <597992@nixpkgs.nixlore.dev>
References: <597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597992/commits/58645b8642d7461b90dc978536c100cb2699eb12
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBS builds on macOS with Ninja instead of the Xcode generator its CMake
requires (darwin-ninja.patch), against OBS's own build of CEF, and the app
bundle gets what Xcode would embed in it. wrapOBS gives OBS the plugins'
bundles through OBS_PLUGINS_PATH. The plugins, which inherited obs-studio's
platforms, stay on Linux.

CEF's version, revisions and hashes are in cef.json, which update.sh
rewrites from a new release's CMakePresets.json after nix-update:
nix-update-script never updated them.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/CMakeUserPresets.json    |   1 +
 pkgs/applications/video/obs-studio/Info.plist |  44 ++++
 pkgs/applications/video/obs-studio/cef.json   |  20 ++
 .../video/obs-studio/darwin-ninja.patch       | 200 ++++++++++++++++
 .../applications/video/obs-studio/default.nix | 225 +++++++++++++-----
 .../obs-studio/plugins/input-overlay.nix      |   2 +-
 .../obs-studio/plugins/obs-3d-effect.nix      |   2 +-
 .../plugins/obs-aitum-multistream/package.nix |   2 +-
 .../plugins/obs-backgroundremoval/package.nix |   2 +-
 .../plugins/obs-bilibili-stream.nix           |   2 +-
 .../obs-studio/plugins/obs-command-source.nix |   2 +-
 .../plugins/obs-dir-watch-media.nix           |   2 +-
 .../plugins/obs-gradient-source.nix           |   2 +-
 .../plugins/obs-hyperion/package.nix          |   2 +-
 .../plugins/obs-livesplit-one/package.nix     |   2 +-
 .../video/obs-studio/plugins/obs-markdown.nix |   2 +-
 .../plugins/obs-move-transition.nix           |   2 +-
 .../plugins/obs-multi-rtmp/package.nix        |   2 +-
 .../obs-studio/plugins/obs-mute-filter.nix    |   2 +-
 .../video/obs-studio/plugins/obs-noise.nix    |   2 +-
 .../plugins/obs-pipewire-audio-capture.nix    |   2 +-
 .../obs-studio/plugins/obs-retro-effects.nix  |   2 +-
 .../obs-studio/plugins/obs-rgb-levels.nix     |   2 +-
 .../obs-studio/plugins/obs-scale-to-sound.nix |   2 +-
 .../plugins/obs-scene-as-transition.nix       |   2 +-
 .../obs-studio/plugins/obs-shaderfilter.nix   |   2 +-
 .../obs-studio/plugins/obs-source-record.nix  |   2 +-
 .../plugins/obs-source-switcher.nix           |   2 +-
 .../plugins/obs-stroke-glow-shadow.nix        |   2 +-
 .../plugins/obs-teleport/package.nix          |   2 +-
 .../obs-studio/plugins/obs-text-pthread.nix   |   2 +-
 .../plugins/obs-transition-table.nix          |   2 +-
 .../obs-studio/plugins/obs-vaapi/package.nix  |   2 +-
 .../plugins/obs-vertical-canvas/package.nix   |   2 +-
 .../obs-studio/plugins/obs-vintage-filter.nix |   2 +-
 .../obs-studio/plugins/obs-websocket.nix      |   2 +-
 .../video/obs-studio/plugins/pixel-art.nix    |   2 +-
 pkgs/applications/video/obs-studio/update.sh  |  30 +++
 .../applications/video/obs-studio/wrapper.nix | 148 ++++++++----
 39 files changed, 589 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/Info.plist
 create mode 100644 pkgs/applications/video/obs-studio/cef.json
 create mode 100644 pkgs/applications/video/obs-studio/darwin-ninja.patch
 create mode 100755 pkgs/applications/video/obs-studio/update.sh

diff --git a/pkgs/applications/video/obs-studio/CMakeUserPresets.json b/pkgs/applications/video/obs-studio/CMakeUserPresets.json
index 932ca674c09e..c6ee6bd89828 100644
--- a/pkgs/applications/video/obs-studio/CMakeUserPresets.json
+++ b/pkgs/applications/video/obs-studio/CMakeUserPresets.json
@@ -11,6 +11,7 @@
       "name": "nixpkgs-darwin",
       "displayName": "Nixpkgs (Darwin)",
       "inherits": ["macos"],
+      "generator": "Ninja",
       "binaryDir": "${sourceDir}/build"
     }
   ]
diff --git a/pkgs/applications/video/obs-studio/Info.plist b/pkgs/applications/video/obs-studio/Info.plist
new file mode 100644
index 000000000000..a52dc22a5a5b
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/Info.plist
@@ -0,0 +1,44 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+	<key>CFBundleDevelopmentRegion</key>
+	<string>en</string>
+	<key>CFBundleDisplayName</key>
+	<string>OBS Studio</string>
+	<key>CFBundleExecutable</key>
+	<string>OBS</string>
+	<key>CFBundleIconFile</key>
+	<string>AppIcon</string>
+	<key>CFBundleIdentifier</key>
+	<string>com.obsproject.obs-studio</string>
+	<key>CFBundleInfoDictionaryVersion</key>
+	<string>6.0</string>
+	<key>CFBundleName</key>
+	<string>OBS</string>
+	<key>CFBundlePackageType</key>
+	<string>APPL</string>
+	<key>CFBundleShortVersionString</key>
+	<string>@version@</string>
+	<key>CFBundleVersion</key>
+	<string>@version@</string>
+	<key>LSMinimumSystemVersion</key>
+	<string>13.0</string>
+	<key>LSAppNapIsDisabled</key>
+	<true/>
+	<key>NSHighResolutionCapable</key>
+	<true/>
+	<key>NSPrincipalClass</key>
+	<string>NSApplication</string>
+	<key>NSCameraReactionEffectGesturesEnabledDefault</key>
+	<false/>
+	<key>NSCameraUsageDescription</key>
+	<string>OBS needs to access the camera to enable camera sources to work.</string>
+	<key>NSMicrophoneUsageDescription</key>
+	<string>OBS needs to access the microphone to enable audio input.</string>
+	<key>NSAppleEventsUsageDescription</key>
+	<string>OBS needs to access background events to enable hotkeys while not in focus.</string>
+	<key>NSBluetoothAlwaysUsageDescription</key>
+	<string>A webpage in OBS Studio is trying to access Bluetooth. OBS Studio will never need access. We recommend denying this request.</string>
+</dict>
+</plist>
diff --git a/pkgs/applications/video/obs-studio/cef.json b/pkgs/applications/video/obs-studio/cef.json
new file mode 100644
index 000000000000..372ee6b4a4c7
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/cef.json
@@ -0,0 +1,20 @@
+{
+  "version": "7871",
+  "systems": {
+    "x86_64-linux": {
+      "name": "linux_x86_64",
+      "revision": 2,
+      "hash": "sha256-P1x0+MTEsk276f9M/3unZKpNCnISe5aXY0LkNg5DXbM="
+    },
+    "aarch64-linux": {
+      "name": "linux_aarch64",
+      "revision": 2,
+      "hash": "sha256-pvBOpaGgVV1oPy2vpmPgcEoOqVTXA97kyrX/Z7oHStA="
+    },
+    "aarch64-darwin": {
+      "name": "macos_arm64",
+      "revision": 2,
+      "hash": "sha256-8Wk+8Sso3wa72evyFcn+LYTjBmwiC5BecdwDO9W2+/w="
+    }
+  }
+}
diff --git a/pkgs/applications/video/obs-studio/darwin-ninja.patch b/pkgs/applications/video/obs-studio/darwin-ninja.patch
new file mode 100644
index 000000000000..b0eec2c20bfd
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/darwin-ninja.patch
@@ -0,0 +1,200 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7ae5611..46e0141 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -2,7 +2,7 @@ cmake_minimum_required(VERSION 3.28...3.30)
+ 
+ include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/bootstrap.cmake" NO_POLICY_SCOPE)
+ 
+-project(obs-studio VERSION ${OBS_VERSION_CANONICAL})
++project(obs-studio VERSION ${OBS_VERSION_CANONICAL} LANGUAGES C CXX OBJC OBJCXX Swift)
+ 
+ if(CMAKE_HOST_SYSTEM_NAME MATCHES "Windows")
+   include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/windows/architecture.cmake")
+diff --git a/cmake/common/osconfig.cmake b/cmake/common/osconfig.cmake
+index 4c30147..e01c098 100644
+--- a/cmake/common/osconfig.cmake
++++ b/cmake/common/osconfig.cmake
+@@ -8,8 +8,8 @@ if(CMAKE_HOST_SYSTEM_NAME STREQUAL "Windows")
+   list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake/windows")
+   set(OS_WINDOWS TRUE)
+ elseif(CMAKE_HOST_SYSTEM_NAME STREQUAL "Darwin")
+-  set(CMAKE_C_EXTENSIONS FALSE)
+-  set(CMAKE_CXX_EXTENSIONS FALSE)
++  # With GNU extensions: in strict C17 and C++17, the macOS 27 SDK's modules
++  # (simd, which AVFoundation imports, and libc++'s std) miss INFINITY.
+   list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake/macos")
+   set(OS_MACOS TRUE)
+ elseif(CMAKE_HOST_SYSTEM_NAME MATCHES "Linux|FreeBSD|OpenBSD")
+diff --git a/cmake/macos/compilerconfig.cmake b/cmake/macos/compilerconfig.cmake
+index 7478e3d..4904852 100644
+--- a/cmake/macos/compilerconfig.cmake
++++ b/cmake/macos/compilerconfig.cmake
+@@ -5,9 +5,7 @@ include_guard(GLOBAL)
+ option(ENABLE_COMPILER_TRACE "Enable clang time-trace" OFF)
+ mark_as_advanced(ENABLE_COMPILER_TRACE)
+ 
+-if(NOT XCODE)
+-  message(FATAL_ERROR "Building OBS Studio on macOS requires Xcode generator.")
+-endif()
++# Nixpkgs builds with Ninja, and the SDK it provides, without xcodebuild.
+ 
+ enable_language(Swift)
+ 
+@@ -61,7 +59,6 @@ function(check_sdk_requirements)
+   endif()
+ endfunction()
+ 
+-check_sdk_requirements()
+ 
+ # Enable dSYM generator for release builds
+ string(APPEND CMAKE_C_FLAGS_RELEASE " -g")
+diff --git a/cmake/macos/defaults.cmake b/cmake/macos/defaults.cmake
+index 7c6daf4..f0a56ff 100644
+--- a/cmake/macos/defaults.cmake
++++ b/cmake/macos/defaults.cmake
+@@ -14,7 +14,6 @@ endif()
+ 
+ include(xcode)
+ 
+-include(buildspec)
+ 
+ # SWIG hard codes the directory to its library directory at compile time. As obs-deps need to be relocatable, we need to
+ # force SWIG to look for its files in a directory relative to the PREFIX_PATH. The best way to ensure this is to set the
+@@ -30,12 +29,13 @@ endforeach()
+ set(CMAKE_FIND_PACKAGE_TARGETS_GLOBAL TRUE)
+ # Enable RPATH support for generated binaries
+ set(CMAKE_MACOSX_RPATH TRUE)
+-# Use RPATHs from build tree _in_ the build tree
+-set(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE)
++# Use the bundle's RPATHs and install names in the build tree, which the bundle is made from
++set(CMAKE_BUILD_WITH_INSTALL_RPATH TRUE)
++set(CMAKE_INSTALL_NAME_DIR "@rpath")
+ # Do not add default linker search paths to RPATH
+ set(CMAKE_INSTALL_RPATH_USE_LINK_PATH FALSE)
+-# Use common bundle-relative RPATH for installed targets
+-set(CMAKE_INSTALL_RPATH "@executable_path/../Frameworks")
++# Use common bundle-relative RPATH for installed targets, before any given
++list(PREPEND CMAKE_INSTALL_RPATH "@executable_path/../Frameworks")
+ # Ignore any dependent packages installed via Homebrew
+ list(APPEND CMAKE_IGNORE_PREFIX_PATH "/opt/homebrew" "/usr/local")
+ 
+diff --git a/cmake/macos/helpers.cmake b/cmake/macos/helpers.cmake
+index e7e64ef..4863629 100644
+--- a/cmake/macos/helpers.cmake
++++ b/cmake/macos/helpers.cmake
+@@ -4,6 +4,18 @@ include_guard(GLOBAL)
+ 
+ include(helpers_common)
+ 
++# _xcode_attribute_compile_options: Gives other generators the compiler options of an Xcode attribute
++function(_xcode_attribute_compile_options target key value)
++  if(XCODE OR NOT value STREQUAL YES)
++    return()
++  endif()
++  if(key STREQUAL CLANG_ENABLE_OBJC_ARC)
++    target_compile_options(${target} PRIVATE $<$<COMPILE_LANGUAGE:OBJC,OBJCXX>:-fobjc-arc>)
++  elseif(key STREQUAL CLANG_ENABLE_MODULES)
++    target_compile_options(${target} PRIVATE $<$<COMPILE_LANGUAGE:OBJC,OBJCXX>:-fmodules>)
++  endif()
++endfunction()
++
+ # set_target_xcode_properties: Sets Xcode-specific target attributes
+ function(set_target_xcode_properties target)
+   set(options "")
+@@ -16,6 +28,7 @@ function(set_target_xcode_properties target)
+   while(_STXP_PROPERTIES)
+     list(POP_FRONT _STXP_PROPERTIES key value)
+     set_property(TARGET ${target} PROPERTY XCODE_ATTRIBUTE_${key} "${value}")
++    _xcode_attribute_compile_options(${target} ${key} "${value}")
+   endwhile()
+ endfunction()
+ 
+@@ -31,6 +44,9 @@ function(set_target_properties_obs target)
+   while(_STPO_PROPERTIES)
+     list(POP_FRONT _STPO_PROPERTIES key value)
+     set_property(TARGET ${target} PROPERTY ${key} "${value}")
++    if(key MATCHES "^XCODE_ATTRIBUTE_(.+)$")
++      _xcode_attribute_compile_options(${target} ${CMAKE_MATCH_1} "${value}")
++    endif()
+   endwhile()
+ 
+   get_target_property(target_type ${target} TYPE)
+@@ -135,14 +151,6 @@ function(set_target_properties_obs target)
+ 
+       set_target_properties(${target} PROPERTIES XCODE_ATTRIBUTE_CODE_SIGN_ENTITLEMENTS "${entitlements_file}")
+ 
+-      add_custom_command(
+-        TARGET ${target}
+-        POST_BUILD
+-        COMMAND /bin/ln -fs obs-frontend-api.dylib libobs-frontend-api.1.dylib
+-        WORKING_DIRECTORY "$<TARGET_BUNDLE_CONTENT_DIR:${target}>/Frameworks"
+-        COMMENT "Create symlink for legacy obs-frontend-api"
+-      )
+-
+       if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/cmake/macos/qt.conf")
+         target_add_resource(${target} "${CMAKE_CURRENT_SOURCE_DIR}/cmake/macos/qt.conf")
+       endif()
+@@ -257,6 +265,16 @@ function(set_target_properties_obs target)
+       )
+     endif()
+ 
++    # The install name Xcode gives it, which NO_SONAME keeps other generators from giving
++    if(NOT XCODE)
++      if(is_framework)
++        set(install_name "$<TARGET_BUNDLE_DIR_NAME:${target}>/Versions/A/$<TARGET_FILE_NAME:${target}>")
++      else()
++        set(install_name "$<TARGET_FILE_NAME:${target}>")
++      endif()
++      target_link_options(${target} PRIVATE "LINKER:-install_name,@rpath/${install_name}")
++    endif()
++
+     set_property(GLOBAL APPEND PROPERTY _OBS_FRAMEWORKS ${target})
+     set_property(GLOBAL APPEND PROPERTY _OBS_DEPENDENCIES ${target})
+   elseif(target_type STREQUAL MODULE_LIBRARY)
+diff --git a/cmake/macos/xcode.cmake b/cmake/macos/xcode.cmake
+index fc06a62..8705251 100644
+--- a/cmake/macos/xcode.cmake
++++ b/cmake/macos/xcode.cmake
+@@ -160,6 +160,8 @@ endif()
+ set(CMAKE_COLOR_DIAGNOSTICS TRUE)
+ 
+ # Disable usage of RPATH in build or install configurations
+-set(CMAKE_SKIP_RPATH TRUE)
++if(XCODE)
++  set(CMAKE_SKIP_RPATH TRUE)
++endif()
+ # Have Xcode set default RPATH entries
+ set(CMAKE_XCODE_ATTRIBUTE_LD_RUNPATH_SEARCH_PATHS "@executable_path/../Frameworks")
+diff --git a/frontend/CMakeLists.txt b/frontend/CMakeLists.txt
+index 3883a53..40aaaaa 100644
+--- a/frontend/CMakeLists.txt
++++ b/frontend/CMakeLists.txt
+@@ -92,7 +92,7 @@ foreach(graphics_library IN ITEMS opengl metal d3d11)
+     target_compile_definitions(
+       obs-studio
+       PRIVATE
+-        DL_${graphics_library_U}="$<$<IF:$<PLATFORM_ID:Windows>,TARGET_FILE_NAME,TARGET_SONAME_FILE_NAME>:OBS::libobs-${graphics_library}>"
++        DL_${graphics_library_U}="$<$<PLATFORM_ID:Darwin>:@executable_path/../Frameworks/>$<$<IF:$<PLATFORM_ID:Windows>,TARGET_FILE_NAME,TARGET_SONAME_FILE_NAME>:OBS::libobs-${graphics_library}>"
+     )
+   else()
+     target_compile_definitions(obs-studio PRIVATE DL_${graphics_library_U}="")
+diff --git a/libobs-metal/CMakeLists.txt b/libobs-metal/CMakeLists.txt
+index e9afd5f..1231e86 100644
+--- a/libobs-metal/CMakeLists.txt
++++ b/libobs-metal/CMakeLists.txt
+@@ -45,6 +45,14 @@ target_sources(
+ 
+ target_link_libraries(libobs-metal PRIVATE OBS::libobs)
+ 
++target_compile_options(
++  libobs-metal
++  PRIVATE
++    "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-import-objc-header ${CMAKE_CURRENT_SOURCE_DIR}/libobs-metal-Bridging-Header.h>"
++    "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fmodules>"
++)
++set_target_properties(libobs-metal PROPERTIES Swift_LANGUAGE_VERSION 6 Swift_MODULE_NAME libobs_metal)
++
+ target_enable_feature(libobs "Metal renderer")
+ 
+ set_property(SOURCE OBSMetalRenderer.swift APPEND PROPERTY COMPILE_FLAGS -emit-objc-header)
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index ebc3a20b3b8d..f5e77022e587 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -3,6 +3,7 @@
   uthash,
   lib,
   stdenv,
+  runCommand,
   ninja,
   nv-codec-headers-12,
   fetchFromGitHub,
@@ -58,40 +59,45 @@
   libvpl,
   qrcodegencpp,
   simde,
-  nix-update-script,
   kdePackages,
+  apple-sdk_26,
+  darwinMinVersionHook,
+  swift,
+  rnnoise,
+  freetype,
+  libiconv,
+  lndir,
+  makeBinaryWrapper,
+  darwin,
 }:
 
 let
   inherit (lib) optional optionals;
+  inherit (stdenv.hostPlatform) isDarwin isLinux;
 
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
-
-  cef = cef-binary.overrideAttrs (
-    oldAttrs:
-    let
-      version = "7871";
-      revision = "2";
-    in
-    {
-      inherit version;
+  # The CEF builds that OBS's CMakePresets.json pins, which update.sh follows.
+  cefInfo = lib.importJSON ./cef.json;
+  cefSystem =
+    cefInfo.systems.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+  cefSrc = fetchurl {
+    url = "https://cdn-fastly.obsproject.com/downloads/cef_binary_${cefInfo.version}_${cefSystem.name}_v${toString cefSystem.revision}.tar.xz";
+    inherit (cefSystem) hash;
+  };
 
-      src = fetchurl {
-        url = "https://cdn-fastly.obsproject.com/downloads/cef_binary_${version}_linux_${
-          selectSystem {
-            aarch64-linux = "aarch64";
-            x86_64-linux = "x86_64";
-          }
-        }_v${revision}.tar.xz";
-        hash = selectSystem {
-          aarch64-linux = "sha256-pvBOpaGgVV1oPy2vpmPgcEoOqVTXA97kyrX/Z7oHStA=";
-          x86_64-linux = "sha256-P1x0+MTEsk276f9M/3unZKpNCnISe5aXY0LkNg5DXbM=";
-        };
+  cef =
+    if isDarwin then
+      # Its files are at the top of the archive, with the AppleDouble files (._*)
+      # of macOS's tar, which would break the framework's sealed resources.
+      runCommand "obs-studio-cef-${cefInfo.version}" { passthru.buildType = "Release"; } ''
+        mkdir $out
+        tar -xf ${cefSrc} -C $out --exclude='._*'
+      ''
+    else
+      cef-binary.overrideAttrs {
+        inherit (cefInfo) version;
+        src = cefSrc;
       };
-    }
-  );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
@@ -105,17 +111,31 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  separateDebugInfo = true;
+  separateDebugInfo = isLinux;
+
+  # Build with Ninja instead of Xcode: without its Xcode, SDK and buildspec
+  # checks, and with what Xcode would set up (ARC, modules, Swift's bridging
+  # header, the bundle's rpaths and install names, GNU extensions for the SDK's
+  # modules).
+  patches = optional isDarwin ./darwin-ninja.patch;
 
   nativeBuildInputs = [
-    addDriverRunpath
     cmake
     ninja
     pkg-config
-    wrapGAppsHook3
     qt6.wrapQtAppsHook
+  ]
+  ++ optionals isLinux [
+    addDriverRunpath
+    wrapGAppsHook3
     kdePackages.extra-cmake-modules
   ]
+  ++ optionals isDarwin [
+    swift
+    lndir
+    makeBinaryWrapper
+    darwin.autoSignDarwinBinariesHook
+  ]
   ++ optional scriptingSupport swig
   ++ optional cudaSupport autoAddDriverRunpath;
 
@@ -123,37 +143,44 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     ffmpeg
     jansson
-    libjack2
-    libv4l
-    libxkbcommon
-    libpthread-stubs
-    libxdmcp
     qt6.qtbase
     qt6.qtsvg
     speex
-    wayland
     x264
-    libvlc
     mbedtls
-    pciutils
     librist
     cjson
-    libva
     srt
-    qt6.qtwayland
     nlohmann_json
     websocketpp
     asio
     libdatachannel
-    libvpl
     qrcodegencpp
     uthash
+  ]
+  ++ optionals isLinux [
+    libjack2
+    libv4l
+    libxkbcommon
+    libpthread-stubs
+    libxdmcp
+    wayland
+    libvlc
+    pciutils
+    libva
+    qt6.qtwayland
+    libvpl
     nv-codec-headers-12
   ]
-  ++ optionals scriptingSupport [
-    luajit
-    python3
+  ++ optionals isDarwin [
+    # OBS wants at least the macOS 26.5 SDK, and runs on macOS 13 and later.
+    apple-sdk_26
+    (darwinMinVersionHook "13.0")
+    rnnoise
+    freetype
+    libiconv
   ]
+  ++ optionals scriptingSupport ([ luajit ] ++ optional isLinux python3)
   ++ optional alsaSupport alsa-lib
   ++ optional pulseaudioSupport libpulseaudio
   ++ optionals pipewireSupport [
@@ -169,16 +196,22 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${./CMakeUserPresets.json} ./CMakeUserPresets.json
   '';
 
+  # clang and swiftc cache the SDK's modules (mac-avcapture's @import) in the
+  # user's cache directory, which a sandbox withholds, and then under $HOME.
+  preConfigure = lib.optionalString isDarwin ''
+    export HOME=$(mktemp -d)
+  '';
+
   cmakeFlags = [
     "--preset"
-    "nixpkgs-${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}"
+    "nixpkgs-${if isDarwin then "darwin" else "linux"}"
     (lib.cmakeFeature "OBS_VERSION_OVERRIDE" finalAttrs.version)
     # Module search paths are built from it relative to the executable
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     "-Wno-dev" # kill dev warnings that are useless for packaging
-    (lib.cmakeBool "ENABLE_JACK" true)
+    (lib.cmakeBool "ENABLE_JACK" isLinux)
     (lib.cmakeBool "ENABLE_WEBRTC" true)
-    (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
+    (lib.cmakeBool "ENABLE_QSV11" (isLinux && stdenv.hostPlatform.isx86_64))
     (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
     (lib.cmakeBool "ENABLE_SCRIPTING" scriptingSupport)
     (lib.cmakeBool "ENABLE_ALSA" alsaSupport)
@@ -187,16 +220,72 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
     (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
   ]
+  ++ optionals isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+    (lib.cmakeFeature "CMAKE_Swift_COMPILER" (lib.getExe' swift "swiftc"))
+    # Not swift's clang, first in PATH, which fails on the SDK's modules.
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "${stdenv.cc}/bin/clang")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${stdenv.cc}/bin/clang++")
+    (lib.cmakeFeature "CMAKE_OBJC_COMPILER" "${stdenv.cc}/bin/clang")
+    (lib.cmakeFeature "CMAKE_OBJCXX_COMPILER" "${stdenv.cc}/bin/clang++")
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
+    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
+    # For prebuilt plugins, which link Qt through the rpath.
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" "${qt6.qtbase}/lib;${qt6.qtsvg}/lib")
+    (lib.cmakeFeature "SPARKLE_APPCAST_URL" "")
+    (lib.cmakeFeature "SPARKLE_PUBLIC_KEY" "")
+    (lib.cmakeBool "ENABLE_VIRTUALCAM" false)
+    (lib.cmakeBool "ENABLE_SYPHON" false)
+    (lib.cmakeBool "ENABLE_VLC" false)
+    (lib.cmakeBool "ENABLE_SCRIPTING_PYTHON" false)
+  ]
   ++ lib.optional browserSupport (lib.cmakeFeature "CEF_ROOT_DIR" "${cef}");
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=deprecated-declarations"
-    "-Wno-error=sign-compare" # https://github.com/obsproject/obs-studio/issues/10200
-    "-Wno-error=stringop-overflow="
-  ];
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-Wno-error=deprecated-declarations"
+      "-Wno-error=sign-compare" # https://github.com/obsproject/obs-studio/issues/10200
+    ]
+    ++ optional isLinux "-Wno-error=stringop-overflow="
+  );
+
+  # What Xcode would embed in the bundle: OBS's frameworks, libraries and
+  # plugins, Lua's module, CEF and its helpers, and Qt's plugins, where the
+  # bundle's qt.conf has Qt look for them.
+  postInstall = lib.optionalString isDarwin (
+    ''
+      contents=$out/Applications/OBS.app/Contents
+      mkdir -p $out/Applications
+      mv $out/OBS.app $out/Applications/
+      mkdir -p $contents/Frameworks $contents/PlugIns
 
+      cp -R libobs/libobs.framework frontend/api/obs-frontend-api.dylib \
+        libobs-opengl/libobs-opengl.dylib libobs-metal/libobs-metal.dylib $contents/Frameworks/
+      find . -path ./frontend/OBS.app -prune -o -name '*.plugin' -prune -exec cp -R {} $contents/PlugIns/ \;
+      lndir -silent ${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix} $contents/PlugIns
+      lndir -silent ${qt6.qtsvg}/${qt6.qtbase.qtPluginPrefix} $contents/PlugIns
+    ''
+    + lib.optionalString scriptingSupport ''
+      cp shared/obs-scripting/obs-scripting.dylib $contents/Frameworks/
+      cp shared/obs-scripting/obslua/obslua.so $contents/PlugIns/
+    ''
+    + lib.optionalString browserSupport ''
+      ln -s "${cef}/${cef.buildType}/Chromium Embedded Framework.framework" $contents/Frameworks/
+      cp -R plugins/obs-browser/OBS\ Helper*.app $contents/Frameworks/
+    ''
+    + ''
+      cp ../cmake/macos/resources/AppIcon.icns $contents/Resources/
+      substitute ${./Info.plist} $contents/Info.plist --subst-var-by version ${finalAttrs.version}
+      makeBinaryWrapper $contents/MacOS/OBS $out/bin/obs
+
+      # libobs and obs-frontend-api to build plugins with
+      cmake --install . --component Development --prefix $out
+    ''
+  );
+
+  dontWrapQtApps = isDarwin;
   dontWrapGApps = true;
-  preFixup =
+  preFixup = lib.optionalString isLinux (
     let
       wrapperLibraries = [
         libx11
@@ -219,21 +308,27 @@ stdenv.mkDerivation (finalAttrs: {
       rm $out/lib/obs-modules/core/libvk_swiftshader.so
       rm $out/lib/obs-modules/core/libvulkan.so.1
       rm $out/lib/obs-modules/core/chrome-sandbox
-    '';
+    ''
+  );
 
-  postFixup = lib.concatStrings [
-    (lib.optionalString stdenv.hostPlatform.isLinux ''
-      addDriverRunpath $out/lib/lib*.so
-      addDriverRunpath $out/lib/obs-modules/core/*.so
-    '')
+  postFixup = lib.optionalString isLinux (
+    lib.concatStrings [
+      ''
+        addDriverRunpath $out/lib/lib*.so
+        addDriverRunpath $out/lib/obs-modules/core/*.so
+      ''
 
-    (lib.optionalString browserSupport ''
-      # Link cef components again after patchelfing other libs
-      ln -sf ${cef}/${cef.buildType}/* $out/lib/obs-modules/core/
-    '')
-  ];
+      (lib.optionalString browserSupport ''
+        # Link cef components again after patchelfing other libs
+        ln -sf ${cef}/${cef.buildType}/* $out/lib/obs-modules/core/
+      '')
+    ]
+  );
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit cef;
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Free and open source software for video recording and live streaming";
@@ -248,12 +343,14 @@ stdenv.mkDerivation (finalAttrs: {
       jb55
       materus
       fpletz
+      moeleak
     ];
     license = with lib.licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
     platforms = [
       "x86_64-linux"
       "i686-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
     mainProgram = "obs";
   };
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 13338b55b514..9c49ba7a0aff 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -83,6 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/univrsal/input-overlay";
     maintainers = with lib.maintainers; [ glittershark ];
     license = lib.licenses.gpl2;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
index c089bf67db89..0df94b9432d6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-3d-effect";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
index 06308dc42e42..a900f307f407 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Aitum/obs-aitum-multistream";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
index 2a5f24005c7b..6bd630a4f154 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation rec {
       zahrun
     ];
     license = lib.licenses.gpl3Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
index ca53e2fd961b..97dda2392c3e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
     changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ kitsunori ];
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix
index d1ac05869e89..28d3c187b19e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/norihiro/command-source";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
index 2dbcb02afa63..5aff2e643546 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-dir-watch-media";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
index 2f744750d4a7..a02b2f40cd9f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-gradient-source";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
index dc2d174b1865..bbcfe4bff125 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hyperion-project/hyperion-obs-plugin";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ algram ];
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
index e5d2aa21370c..b065faac6df3 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
@@ -43,6 +43,6 @@ rustPlatform.buildRustPackage rec {
       mit
     ];
     maintainers = [ lib.maintainers.Bauke ];
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
index d15ff976f8ff..c201ff7bec83 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-markdown";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
index 41e682744f26..1cb625ee044f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/exeldro/obs-move-transition";
     maintainers = with lib.maintainers; [ starcraft66 ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
index e6d346cbb9d2..a9bda6df0508 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     description = "Multi-site simultaneous broadcast plugin for OBS Studio";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ jk ];
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
index f51b5f68eb9c..432d9454071e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/norihiro/obs-mute-filter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
index ff8858cc946c..e5911cfe53a3 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/FiniteSingularity/obs-noise";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
index c5df8d54bd9e..c03843592c35 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
       fazzi
     ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
index 9c2f57fe72a5..fcb53e35b52d 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/FiniteSingularity/obs-retro-effects";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
index 10586836face..27569195ea2e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/wimpysworld/obs-rgb-levels";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
index 945e740063f6..4ef7be025922 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dimtpap/obs-scale-to-sound";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
index 70288d750863..02cdbd70125c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/andilippi/obs-scene-as-transition";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
index c8b83d7fb599..21d33332c476 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-shaderfilter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
index a0beedf39aad..208cf4334b78 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
       elzorrorebelde
     ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
index c9466dc528f4..1046a9435c2c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-source-switcher";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
index 003a4755f22e..b2d2499ce4d7 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
index faa8262b5486..2b9bf8107143 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
@@ -55,6 +55,6 @@ buildGoModule rec {
     homepage = "https://github.com/fzwoch/obs-teleport";
     maintainers = [ ];
     license = lib.licenses.gpl2Plus;
-    platforms = obs-studio.meta.platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix
index 6a948f24a7af..dbe64d12cd8a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/norihiro/obs-text-pthread";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
index a9ae4b82e971..c96f2e4d24df 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/exeldro/obs-transition-table";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
index 840c5a50ac76..f42a16419ac6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation rec {
       pedrohlc
     ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
index c98baca53447..2cfa6b08cce2 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
       jonhermansen
     ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
index f9cc9c765baa..36df38fa5ea0 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/cg2121/obs-vintage-filter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
index d0d5b69d0ffb..acce0426f220 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/obsproject/obs-websocket";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/pixel-art.nix b/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
index abdc52829bdb..cf937b23b9f5 100644
--- a/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
+++ b/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dspstanky/pixel-art";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/update.sh b/pkgs/applications/video/obs-studio/update.sh
new file mode 100755
index 000000000000..ba06aa7be590
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq nix nix-update
+
+# Updates OBS, and then cef.json to the CEF builds its CMakePresets.json pins.
+
+set -euo pipefail
+
+nix-update obs-studio "$@"
+
+cef=$(jq '.configurePresets[] | select(.name == "dependencies")
+  | .vendor."obsproject.com/obs-studio".dependencies.cef' \
+  "$(nix-build --no-out-link -A obs-studio.src)/CMakePresets.json")
+dir=$(dirname "$(nix-instantiate --eval --raw -A obs-studio.meta.position)")
+
+# The system, OBS's name for it, and the archive's.
+systems=(
+  "x86_64-linux ubuntu-x86_64 linux_x86_64"
+  "aarch64-linux ubuntu-aarch64 linux_aarch64"
+  "aarch64-darwin macos-arm64 macos_arm64"
+)
+
+for entry in "${systems[@]}"; do
+  read -r system key name <<<"$entry"
+  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
+    "$(jq -r --arg key "$key" '.hashes[$key]' <<<"$cef")")
+  jq -n --arg system "$system" --arg name "$name" --arg hash "$hash" \
+    --argjson revision "$(jq --arg key "$key" '.revision[$key]' <<<"$cef")" \
+    '{key: $system, value: {name: $name, revision: $revision, hash: $hash}}'
+done | jq -s --arg version "$(jq -r .version <<<"$cef")" \
+  '{version: $version, systems: from_entries}' >"$dir/cef.json"
diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
index a60e955ad6bb..358b1f94fb3f 100644
--- a/pkgs/applications/video/obs-studio/wrapper.nix
+++ b/pkgs/applications/video/obs-studio/wrapper.nix
@@ -1,67 +1,121 @@
 {
   lib,
+  stdenv,
+  stdenvNoCC,
   obs-studio,
   symlinkJoin,
   makeWrapper,
+  makeBinaryWrapper,
 }:
 
 {
   plugins ? [ ],
 }:
 
-symlinkJoin {
-  name = "wrapped-${obs-studio.name}";
+let
+  # Some plugins needs extra environment, see obs-gstreamer for an example.
+  pluginArguments = lib.lists.concatMap (plugin: plugin.obsWrapperArguments or [ ]) plugins;
+in
+if stdenv.hostPlatform.isDarwin then
+  # OBS.app, which starts OBS with the plugins' bundles
+  # (lib/obs-plugins/*.plugin) in OBS_PLUGINS_PATH. OBS loads its own modules
+  # from the bundle it runs from, which has copies of obs-studio's
+  # executables and links to the rest of its bundle.
+  stdenvNoCC.mkDerivation {
+    name = "wrapped-${obs-studio.name}";
 
-  nativeBuildInputs = [ makeWrapper ];
-  paths = [ obs-studio ] ++ plugins;
+    nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild =
-    let
-      # Some plugins needs extra environment, see obs-gstreamer for an example.
-      pluginArguments = lib.lists.concatMap (plugin: plugin.obsWrapperArguments or [ ]) plugins;
+    dontUnpack = true;
+    # The executables are copied as they are, signed.
+    dontFixup = true;
 
-      pluginsJoined = symlinkJoin {
-        name = "obs-studio-plugins";
-        paths = plugins;
-      };
+    installPhase = ''
+      runHook preInstall
 
-      wrapCommandLine = [
-        "wrapProgram"
-        "$out/bin/obs"
-        # Plugins in the new layout, see below
-        ''--set OBS_PLUGINS_PATH "$out/lib/obs-studio-plugins"''
-        # Plugins in the legacy layout (lib/obs-plugins/<plugin>.so)
-        ''--set OBS_LEGACY_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
-        ''--set OBS_LEGACY_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
-      ]
-      ++ lib.lists.unique pluginArguments;
-    in
-    # Plugins in the new layout install lib/obs-modules/plugins/<plugin>.so
-    # and share/obs/obs-modules/plugins/<plugin>, but OBS_PLUGINS_PATH
-    # expects <plugin>/<plugin>.so and <plugin>/data
-    ''
-      mkdir -p $out/lib/obs-studio-plugins
-      for module in ${pluginsJoined}/lib/obs-modules/plugins/*.so; do
-        [ -e "$module" ] || continue
-        name=$(basename "$module" .so)
-        mkdir "$out/lib/obs-studio-plugins/$name"
-        ln -s "$module" "$out/lib/obs-studio-plugins/$name/$name.so"
-        data="${pluginsJoined}/share/obs/obs-modules/plugins/$name"
-        if [ -d "$data" ]; then
-          ln -s "$data" "$out/lib/obs-studio-plugins/$name/data"
-        fi
+      original=${obs-studio}/Applications/OBS.app
+      app=$out/Applications/OBS.app
+      mkdir -p $app/Contents/MacOS $out/lib/obs-plugins $out/bin
+      for entry in $original/Contents/*; do
+        case ''${entry##*/} in
+          MacOS | Info.plist) ;;
+          *) ln -s $entry $app/Contents/ ;;
+        esac
       done
+      cp $original/Contents/MacOS/* $app/Contents/MacOS/
+      ${lib.concatMapStrings (plugin: ''
+        ln -s ${plugin}/lib/obs-plugins/*.plugin $out/lib/obs-plugins/
+      '') plugins}
 
-      ${lib.concatStringsSep " " wrapCommandLine}
+      # CEF finds its helpers (OBS Helper.app) by the name of the running
+      # executable, so OBS keeps its name, and the bundle starts the wrapper.
+      sed '/<key>CFBundleExecutable<\/key>/{n;s/>OBS</>OBS Studio</;}' \
+        $original/Contents/Info.plist > $app/Contents/Info.plist
+      makeBinaryWrapper $app/Contents/MacOS/OBS "$app/Contents/MacOS/OBS Studio" \
+        ${lib.concatStringsSep " " (
+          [ "--set OBS_PLUGINS_PATH $out/lib/obs-plugins" ] ++ lib.lists.unique pluginArguments
+        )}
+      ln -s "../Applications/OBS.app/Contents/MacOS/OBS Studio" $out/bin/obs
 
-      # Remove unused obs-plugins dir to not cause confusion
-      rm -rf $out/share/obs/obs-plugins
-      # Leave some breadcrumbs
-      echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
+      runHook postInstall
     '';
 
-  inherit (obs-studio) meta;
-  passthru = obs-studio.passthru // {
-    passthru.unwrapped = obs-studio;
-  };
-}
+    inherit (obs-studio) meta;
+    passthru = obs-studio.passthru // {
+      unwrapped = obs-studio;
+    };
+  }
+else
+  symlinkJoin {
+    name = "wrapped-${obs-studio.name}";
+
+    nativeBuildInputs = [ makeWrapper ];
+    paths = [ obs-studio ] ++ plugins;
+
+    postBuild =
+      let
+        pluginsJoined = symlinkJoin {
+          name = "obs-studio-plugins";
+          paths = plugins;
+        };
+
+        wrapCommandLine = [
+          "wrapProgram"
+          "$out/bin/obs"
+          # Plugins in the new layout, see below
+          ''--set OBS_PLUGINS_PATH "$out/lib/obs-studio-plugins"''
+          # Plugins in the legacy layout (lib/obs-plugins/<plugin>.so)
+          ''--set OBS_LEGACY_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
+          ''--set OBS_LEGACY_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
+        ]
+        ++ lib.lists.unique pluginArguments;
+      in
+      # Plugins in the new layout install lib/obs-modules/plugins/<plugin>.so
+      # and share/obs/obs-modules/plugins/<plugin>, but OBS_PLUGINS_PATH
+      # expects <plugin>/<plugin>.so and <plugin>/data
+      ''
+        mkdir -p $out/lib/obs-studio-plugins
+        for module in ${pluginsJoined}/lib/obs-modules/plugins/*.so; do
+          [ -e "$module" ] || continue
+          name=$(basename "$module" .so)
+          mkdir "$out/lib/obs-studio-plugins/$name"
+          ln -s "$module" "$out/lib/obs-studio-plugins/$name/$name.so"
+          data="${pluginsJoined}/share/obs/obs-modules/plugins/$name"
+          if [ -d "$data" ]; then
+            ln -s "$data" "$out/lib/obs-studio-plugins/$name/data"
+          fi
+        done
+
+        ${lib.concatStringsSep " " wrapCommandLine}
+
+        # Remove unused obs-plugins dir to not cause confusion
+        rm -rf $out/share/obs/obs-plugins
+        # Leave some breadcrumbs
+        echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
+      '';
+
+    inherit (obs-studio) meta;
+    passthru = obs-studio.passthru // {
+      passthru.unwrapped = obs-studio;
+    };
+  }
