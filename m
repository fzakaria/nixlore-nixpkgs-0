From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] generalsx: init at 1.0.3
Date: Mon, 06 Jul 2026 02:20:38 +0000
Message-ID: <538845.patch.a7fb886b7279@nixpkgs.nixlore.dev>
In-Reply-To: <538845@nixpkgs.nixlore.dev>
References: <538845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538845/commits/a7fb886b727981aa765c5182fc724cea5cc74448
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/ge/generalsx/cmake/gamespy.cmake |   2 +
 pkgs/by-name/ge/generalsx/cmake/lzhl.cmake    |   1 +
 .../ge/generalsx/cmake/miniaudio.cmake        |  15 +
 pkgs/by-name/ge/generalsx/cmake/sdl3.cmake    |  10 +
 pkgs/by-name/ge/generalsx/cmake/stb.cmake     |   6 +
 .../ge/generalsx/dx8-nixpkgs-dxvk.patch       |  25 ++
 pkgs/by-name/ge/generalsx/dxvk-native.nix     |  74 +++++
 pkgs/by-name/ge/generalsx/package.nix         | 273 ++++++++++++++++++
 .../ge/generalsx/types-compat-guards.patch    | 143 +++++++++
 .../generalsx/wwaudio-nixpkgs-exclude.patch   |  44 +++
 10 files changed, 593 insertions(+)
 create mode 100644 pkgs/by-name/ge/generalsx/cmake/gamespy.cmake
 create mode 100644 pkgs/by-name/ge/generalsx/cmake/lzhl.cmake
 create mode 100644 pkgs/by-name/ge/generalsx/cmake/miniaudio.cmake
 create mode 100644 pkgs/by-name/ge/generalsx/cmake/sdl3.cmake
 create mode 100644 pkgs/by-name/ge/generalsx/cmake/stb.cmake
 create mode 100644 pkgs/by-name/ge/generalsx/dx8-nixpkgs-dxvk.patch
 create mode 100644 pkgs/by-name/ge/generalsx/dxvk-native.nix
 create mode 100644 pkgs/by-name/ge/generalsx/package.nix
 create mode 100644 pkgs/by-name/ge/generalsx/types-compat-guards.patch
 create mode 100644 pkgs/by-name/ge/generalsx/wwaudio-nixpkgs-exclude.patch

diff --git a/pkgs/by-name/ge/generalsx/cmake/gamespy.cmake b/pkgs/by-name/ge/generalsx/cmake/gamespy.cmake
new file mode 100644
index 000000000000..aba6a71c0620
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/cmake/gamespy.cmake
@@ -0,0 +1,2 @@
+set(GAMESPY_SERVER_NAME "server.cnc-online.net")
+find_package(gamespy CONFIG REQUIRED)
diff --git a/pkgs/by-name/ge/generalsx/cmake/lzhl.cmake b/pkgs/by-name/ge/generalsx/cmake/lzhl.cmake
new file mode 100644
index 000000000000..fd9b05630052
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/cmake/lzhl.cmake
@@ -0,0 +1 @@
+find_package(lzhl CONFIG REQUIRED)
diff --git a/pkgs/by-name/ge/generalsx/cmake/miniaudio.cmake b/pkgs/by-name/ge/generalsx/cmake/miniaudio.cmake
new file mode 100644
index 000000000000..de9b168a5593
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/cmake/miniaudio.cmake
@@ -0,0 +1,15 @@
+# nixpkgs: use MINIAUDIO_INCLUDE_DIR (packaged header or Darwin source)
+if(SAGE_USE_MINIAUDIO)
+    message(STATUS "Configuring miniaudio (nixpkgs)...")
+    add_library(miniaudio_lib INTERFACE)
+    target_include_directories(miniaudio_lib INTERFACE ${MINIAUDIO_INCLUDE_DIR})
+    target_compile_definitions(miniaudio_lib INTERFACE SAGE_USE_MINIAUDIO)
+    if(APPLE)
+        target_compile_definitions(miniaudio_lib INTERFACE
+            MA_NO_WASAPI MA_NO_DSOUND MA_NO_WINMM)
+    elseif(UNIX)
+        target_compile_definitions(miniaudio_lib INTERFACE
+            MA_NO_WASAPI MA_NO_DSOUND MA_NO_WINMM MA_NO_COREAUDIO)
+    endif()
+    message(STATUS "miniaudio configured (nixpkgs): target miniaudio_lib available")
+endif()
diff --git a/pkgs/by-name/ge/generalsx/cmake/sdl3.cmake b/pkgs/by-name/ge/generalsx/cmake/sdl3.cmake
new file mode 100644
index 000000000000..6d5bb47f9627
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/cmake/sdl3.cmake
@@ -0,0 +1,10 @@
+# SDL3 windowing/input library for Linux builds
+# Nixpkgs adaptation: Use find_package with nixpkgs-provided SDL3 libraries
+if(SAGE_USE_SDL3)
+    message(STATUS "Configuring SDL3 with find_package (nixpkgs)...")
+    find_package(SDL3 CONFIG REQUIRED)
+    find_package(SDL3_image CONFIG REQUIRED)
+    add_library(sdl3lib INTERFACE)
+    target_link_libraries(sdl3lib INTERFACE SDL3::SDL3 SDL3_image::SDL3_image)
+    message(STATUS "✓ SDL3 + SDL3_image configured (nixpkgs)")
+endif()
diff --git a/pkgs/by-name/ge/generalsx/cmake/stb.cmake b/pkgs/by-name/ge/generalsx/cmake/stb.cmake
new file mode 100644
index 000000000000..cc47cc260063
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/cmake/stb.cmake
@@ -0,0 +1,6 @@
+# nixpkgs: use packaged stb headers instead of fetching the source with CMake.
+find_package(PkgConfig REQUIRED)
+pkg_check_modules(STB REQUIRED IMPORTED_TARGET stb)
+
+add_library(stb INTERFACE)
+target_link_libraries(stb INTERFACE PkgConfig::STB)
diff --git a/pkgs/by-name/ge/generalsx/dx8-nixpkgs-dxvk.patch b/pkgs/by-name/ge/generalsx/dx8-nixpkgs-dxvk.patch
new file mode 100644
index 000000000000..6f7ec46a7f45
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/dx8-nixpkgs-dxvk.patch
@@ -0,0 +1,25 @@
+--- a/cmake/dx8.cmake
++++ b/cmake/dx8.cmake
+@@ -29,6 +29,14 @@
+   message(STATUS "Using DirectX 8 SDK (Windows native)")
+ 
+ elseif(APPLE AND SAGE_USE_MOLTENVK)
++  if(FETCHCONTENT_SOURCE_DIR_DXVK)
++    message(STATUS "Using pre-built DXVK from FETCHCONTENT_SOURCE_DIR_DXVK: ${FETCHCONTENT_SOURCE_DIR_DXVK}")
++    set(DXVK_SOURCE_DIR "${FETCHCONTENT_SOURCE_DIR_DXVK}")
++    set(DXVK_BUILD_DIR "${FETCHCONTENT_SOURCE_DIR_DXVK}")
++    set(DXVK_D3D8_LIB "${FETCHCONTENT_SOURCE_DIR_DXVK}/x64/libdxvk_d3d8.0.dylib")
++    set(DXVK_D3D9_LIB "${FETCHCONTENT_SOURCE_DIR_DXVK}/x64/libdxvk_d3d9.0.dylib")
++    set(dxvk_SOURCE_DIR "${FETCHCONTENT_SOURCE_DIR_DXVK}")
++  else()
+   # macOS: Build DXVK 2.6 from source using Meson + MoltenVK
+   # GeneralsX @build BenderAI 24/02/2026 - Phase 5 macOS port (Session 61)
+   find_program(MESON_EXECUTABLE meson HINTS /usr/local/bin /opt/homebrew/bin)
+@@ -182,6 +190,7 @@
+   message(STATUS "DXVK source directory: ${DXVK_SOURCE_DIR}")
+   message(STATUS "DXVK d3d8 library:     ${DXVK_D3D8_LIB}")
+ 
++  endif()
+ else()
+   # Linux: Fetch pre-built DXVK native binary for DirectX→Vulkan translation
+   # Native 32-bit and 64-bit Linux binaries (.so)
diff --git a/pkgs/by-name/ge/generalsx/dxvk-native.nix b/pkgs/by-name/ge/generalsx/dxvk-native.nix
new file mode 100644
index 000000000000..f5350696256b
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/dxvk-native.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  python3,
+  glslang,
+  spirv-headers,
+  pkg-config,
+  sdl3,
+  vulkan-headers,
+}:
+
+let
+  libExt = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dxvk-native";
+  version = "2.6";
+
+  src = fetchFromGitHub {
+    owner = "fbraz3";
+    repo = "dxvk";
+    rev = "46a3bc018bcae408d49d3c500e4e536a11f6789a";
+    fetchSubmodules = true;
+    hash = "sha256-e08D+RzGeguOXt+rB5lwLX8jwHscQsPZoK0LagPYh/g=";
+  };
+
+  postPatch = ''
+    substituteInPlace subprojects/libdisplay-info/tool/gen-search-table.py \
+      --replace-fail "/usr/bin/env python3" "${lib.getBin python3}/bin/python3"
+  '';
+
+  nativeBuildInputs = [
+    glslang
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    sdl3
+    spirv-headers
+    vulkan-headers
+  ];
+
+  mesonFlags = [
+    (lib.mesonOption "dxvk_native_wsi" "sdl3")
+    (lib.mesonBool "enable_d3d8" true)
+    (lib.mesonBool "enable_d3d9" true)
+    (lib.mesonBool "enable_d3d10" false)
+    (lib.mesonBool "enable_d3d11" false)
+    (lib.mesonBool "enable_dxgi" false)
+    (lib.mesonBool "build_id" false)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mesonInstallPhase
+    mkdir -p $out/x64 $out/include/native
+    mv $out/lib/*.${libExt}* $out/x64/
+    cp -r ${finalAttrs.src}/include/native $out/include/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Vulkan-based translation layer for Direct3D 8/9, built natively (macOS fork)";
+    homepage = "https://github.com/fbraz3/dxvk";
+    license = lib.licenses.zlib;
+    platforms = [ "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/by-name/ge/generalsx/package.nix b/pkgs/by-name/ge/generalsx/package.nix
new file mode 100644
index 000000000000..7aed4e69b444
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/package.nix
@@ -0,0 +1,273 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  fetchFromGitHub,
+  pkg-config,
+  sdl3,
+  sdl3-image,
+  zlib,
+  freetype,
+  fontconfig,
+  curl,
+  ffmpeg,
+  git,
+  glm,
+  vulkan-headers,
+  vulkan-loader,
+  moltenvk,
+  libpng,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  desktopToDarwinBundle,
+  dxvk_2,
+  callPackage,
+  writeTextDir,
+  lzhl,
+  miniaudio,
+  gamespy-sdk,
+  stb,
+  nlohmann_json,
+}:
+
+let
+  version = "1.0.3";
+  libExt = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
+  miniaudioIncludeDir =
+    if stdenv.hostPlatform.isDarwin then
+      fetchFromGitHub {
+        owner = "mackron";
+        repo = "miniaudio";
+        tag = "0.11.25";
+        hash = "sha256-2k346Z/ueINPbaY20P2cbBvRfFXXH0ugdv4d7WaYt2w=";
+      }
+    else
+      "${lib.getDev miniaudio}/include/miniaudio";
+
+  glmCMakeHook = writeTextDir "lib/cmake/glm/glmConfig.cmake" ''
+    add_library(glm::glm INTERFACE IMPORTED)
+    set_target_properties(glm::glm PROPERTIES
+      INTERFACE_INCLUDE_DIRECTORIES "${glm}/include"
+    )
+  '';
+
+  gliSource = fetchFromGitHub {
+    owner = "g-truc";
+    repo = "gli";
+    tag = "0.8.2.0";
+    hash = "sha256-aUHYMipPfObfuRI93lKmV4yhJJR+Ba8cfT0XYwOb7Lg=";
+  };
+
+  gliCMakeHook = writeTextDir "lib/cmake/gli/gliConfig.cmake" ''
+    add_library(gli INTERFACE IMPORTED)
+    set_target_properties(gli PROPERTIES
+      INTERFACE_INCLUDE_DIRECTORIES "${gliSource};${gliSource}/external/glm"
+    )
+  '';
+
+  dxvk-native =
+    if stdenv.hostPlatform.isDarwin then
+      callPackage ./dxvk-native.nix { }
+    else
+      (dxvk_2.override { glfwSupport = false; }).overrideAttrs (old: {
+        mesonFlags = (old.mesonFlags or [ ]) ++ [
+          (lib.mesonEnable "native_sdl3" true)
+          (lib.mesonEnable "native_sdl2" false)
+          (lib.mesonEnable "native_glfw" false)
+          (lib.mesonBool "enable_d3d8" true)
+          (lib.mesonBool "enable_d3d9" true)
+          (lib.mesonBool "enable_d3d10" false)
+          (lib.mesonBool "enable_d3d11" false)
+          (lib.mesonBool "enable_dxgi" false)
+          (lib.mesonBool "build_id" false)
+        ];
+
+        postInstall = (old.postInstall or "") + ''
+          mkdir -p $out/x64 $out/include/native
+          mv $out/lib/*.so* $out/x64/
+          cp -r ${old.src}/include/native $out/include/
+        '';
+      });
+
+  desktopCategories = [
+    "Game"
+    "StrategyGame"
+  ];
+
+  games = {
+    GeneralsX = {
+      binary = "Generals/GeneralsX";
+      icon = "generalsx";
+      iconAsset = "generalsx_icon.png";
+      desktopName = "GeneralsX";
+      comment = "Command & Conquer: Generals cross-platform port";
+    };
+    GeneralsXZH = {
+      binary = "GeneralsMD/GeneralsXZH";
+      icon = "generalsx-zero-hour";
+      iconAsset = "generalsx-zh_icon.png";
+      desktopName = "GeneralsX Zero Hour";
+      comment = "Command & Conquer: Generals -- Zero Hour cross-platform port";
+    };
+  };
+
+  gameNames = builtins.attrNames games;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "generalsx";
+  inherit version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "fbraz3";
+    repo = "GeneralsX";
+    rev = version;
+    hash = "sha256-9cd7mRjc6pz89otSzSdzL45SECRKCVoJ/JnBvAhgK8U=";
+  };
+
+  patches = [
+    ./types-compat-guards.patch
+    ./wwaudio-nixpkgs-exclude.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./dx8-nixpkgs-dxvk.patch
+  ];
+
+  postPatch = ''
+    cp ${./cmake/sdl3.cmake} cmake/sdl3.cmake
+    cp ${./cmake/miniaudio.cmake} cmake/miniaudio.cmake
+
+    cp ${./cmake/gamespy.cmake} cmake/gamespy.cmake
+    cp ${./cmake/lzhl.cmake} cmake/lzhl.cmake
+    cp ${./cmake/stb.cmake} cmake/stb.cmake
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    git
+    ninja
+    pkg-config
+    copyDesktopItems
+    makeWrapper
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ miniaudio ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  buildInputs = [
+    sdl3
+    sdl3-image
+    freetype
+    fontconfig
+    curl
+    ffmpeg
+    glm
+    vulkan-headers
+    libpng
+    zlib
+    gamespy-sdk
+    lzhl
+    stb
+    nlohmann_json
+    dxvk-native
+    glmCMakeHook
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ gliCMakeHook ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    moltenvk
+    vulkan-loader
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SAGE_USE_SDL3" true)
+    (lib.cmakeBool "SAGE_USE_MINIAUDIO" true)
+    (lib.cmakeBool "SAGE_USE_OPENAL" false)
+    (lib.cmakeBool "SAGE_UPDATE_CHECK" true)
+    (lib.cmakeBool "RTS_BUILD_OPTION_FFMPEG" true)
+    (lib.cmakeBool "RTS_BUILD_CORE_EXTRAS" false)
+    (lib.cmakeBool "RTS_BUILD_CORE_TOOLS" false)
+    (lib.cmakeBool "RTS_BUILD_ZEROHOUR" true)
+    (lib.cmakeBool "RTS_BUILD_GENERALS" true)
+    (lib.cmakeBool "RTS_BUILD_GENERALS_TOOLS" false)
+    (lib.cmakeBool "RTS_BUILD_GENERALS_EXTRAS" false)
+    (lib.cmakeBool "RTS_BUILD_ZEROHOUR_TOOLS" false)
+    (lib.cmakeBool "RTS_BUILD_ZEROHOUR_EXTRAS" false)
+    (lib.cmakeBool "RTS_BUILD_OPTION_SAGE_PATCH" true)
+    (lib.cmakeBool "SAGE_USE_DETERMINISTIC_MATH" false)
+    (lib.cmakeBool "SAGE_USE_GLM" true)
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeBool "FETCHCONTENT_QUIET" true)
+    (lib.cmakeBool "RTS_CRASHDUMP_ENABLE" false)
+  ]
+  ++ [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DXVK" (toString dxvk-native))
+    (lib.cmakeFeature "MINIAUDIO_INCLUDE_DIR" (toString miniaudioIncludeDir))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "SAGE_USE_MOLTENVK" true)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/icons/hicolor/512x512/apps
+
+    ${lib.concatMapStringsSep "\n" (name: ''
+      cp "${games.${name}.binary}" "$out/bin/${name}"
+      install -Dm644 "$src/assets/${games.${name}.iconAsset}" \
+        "$out/share/icons/hicolor/512x512/apps/${games.${name}.icon}.png"
+    '') gameNames}
+
+    install -Dm644 Patches/SagePatch/libsage_patch.${libExt} "$out/lib/libsage_patch.${libExt}"
+
+    runHook postInstall
+  '';
+
+  postFixup = lib.concatMapStringsSep "\n" (name: ''
+    wrapProgram $out/bin/${name} \
+      --prefix LD_LIBRARY_PATH : ${dxvk-native}/x64 \
+      --prefix DYLD_LIBRARY_PATH : ${dxvk-native}/x64 \
+      --set DXVK_WSI_DRIVER SDL3
+  '') gameNames;
+
+  desktopItems = lib.mapAttrsToList (
+    name: cfg:
+    makeDesktopItem {
+      name = cfg.icon;
+      exec = name;
+      icon = cfg.icon;
+      comment = cfg.comment;
+      desktopName = cfg.desktopName;
+      categories = desktopCategories;
+      startupNotify = true;
+    }
+  ) games;
+
+  meta = {
+    description = "Cross-platform port of Command & Conquer: Generals -- Zero Hour";
+    longDescription = ''
+      GeneralsX is a native cross-platform port of Command & Conquer: Generals
+      and the Zero Hour expansion pack, targeting Linux and macOS with Apple
+      Silicon support.
+
+      You must provide the original game data files from a legitimate Windows
+      installation of Command & Conquer: Generals or Zero Hour (e.g. via Steam,
+      the Generals Collection, or an original disc). Place them in:
+        ~/.local/share/GeneralsX/Generals   (for Generals)
+        ~/.local/share/GeneralsX/Zero Hour  (for Zero Hour)
+    '';
+    homepage = "https://github.com/fbraz3/GeneralsX";
+    changelog = "https://github.com/fbraz3/GeneralsX/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "GeneralsX";
+    maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
diff --git a/pkgs/by-name/ge/generalsx/types-compat-guards.patch b/pkgs/by-name/ge/generalsx/types-compat-guards.patch
new file mode 100644
index 000000000000..c88d4db1969e
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/types-compat-guards.patch
@@ -0,0 +1,143 @@
+Add missing #ifndef guards to types from DXVK windows_base.h
+
+types_compat.h defines HANDLE, HWND, HINSTANCE, HKEY, HDC, HMONITOR,
+LONG, and FLOAT without #ifndef guards.  DXVK's windows_base.h
+already provides these types and is now included first (via
+windows_compat.h), causing redefinition errors.
+
+--- a/Generals/Code/CompatLib/Include/types_compat.h
++++ b/Generals/Code/CompatLib/Include/types_compat.h
+@@ -53,10 +53,14 @@
+ // DECLARE_HANDLE macro (from windef.h) - creates opaque handle types
+ #ifndef DECLARE_HANDLE
+ #ifdef STRICT
++#ifndef HANDLE
+ typedef void *HANDLE;
++#endif
+ #define DECLARE_HANDLE(name) struct name##__ { int unused; }; typedef struct name##__ *name
+ #else
++#ifndef HANDLE
+ typedef void *HANDLE;
++#endif
+ #define DECLARE_HANDLE(name) typedef HANDLE name
+ #endif
+ #endif
+@@ -63,11 +67,21 @@
+ 
+ #ifndef _HANDLE_TYPES_DEFINED
+ #define _HANDLE_TYPES_DEFINED
++#ifndef HANDLE
+ typedef void *HANDLE;
++#endif
++#ifndef HWND
+ typedef HANDLE HWND;
++#endif
++#ifndef HINSTANCE
+ typedef HANDLE HINSTANCE;
++#endif
++#ifndef HKEY
+ typedef HANDLE HKEY;
++#endif
++#ifndef HDC
+ typedef HANDLE HDC;
++#endif
+ typedef HANDLE HFONT;     // GeneralsX @build BenderAI 10/02/2026 - GDI font handle
+ typedef HANDLE HBITMAP;   // GeneralsX @build BenderAI 10/02/2026 - GDI bitmap handle
+ typedef HANDLE HGDIOBJ;   // GeneralsX @build fbraz 11/02/2026 BenderAI - Generic GDI object handle
+@@ -74,4 +88,6 @@
++#ifndef HMONITOR
+ typedef HANDLE HMONITOR;  // Monitor handle (multi-monitor APIs)
++#endif
+ typedef int32_t HRESULT;
+ #endif /* _HANDLE_TYPES_DEFINED */
+ 
+@@ -79,10 +95,14 @@
+ 
+ typedef void *LPVOID;
+ 
++#ifndef LONG
+ typedef int32_t LONG;
++#endif
+ 
+ // DirectX types not in bittype.h
++#ifndef FLOAT
+ typedef float FLOAT;
++#endif
+ 
+ // Microsoft const specifier (DirectX uses it extensively)
+ #ifndef CONST
+@@ -128,4 +148,4 @@
+ #define OUT
+ 
+ #define _isnan isnan
+-#define _finite isfinite
+\ No newline at end of file
++#define _finite isfinite
+--- a/GeneralsMD/Code/CompatLib/Include/types_compat.h
++++ b/GeneralsMD/Code/CompatLib/Include/types_compat.h
+@@ -53,10 +53,14 @@
+ // DECLARE_HANDLE macro (from windef.h) - creates opaque handle types
+ #ifndef DECLARE_HANDLE
+ #ifdef STRICT
++#ifndef HANDLE
+ typedef void *HANDLE;
++#endif
+ #define DECLARE_HANDLE(name) struct name##__ { int unused; }; typedef struct name##__ *name
+ #else
++#ifndef HANDLE
+ typedef void *HANDLE;
++#endif
+ #define DECLARE_HANDLE(name) typedef HANDLE name
+ #endif
+ #endif
+@@ -63,11 +67,21 @@
+ 
+ #ifndef _HANDLE_TYPES_DEFINED
+ #define _HANDLE_TYPES_DEFINED
++#ifndef HANDLE
+ typedef void *HANDLE;
++#endif
++#ifndef HWND
+ typedef HANDLE HWND;
++#endif
++#ifndef HINSTANCE
+ typedef HANDLE HINSTANCE;
++#endif
++#ifndef HKEY
+ typedef HANDLE HKEY;
++#endif
++#ifndef HDC
+ typedef HANDLE HDC;
++#endif
+ typedef HANDLE HFONT;     // GeneralsX @build BenderAI 10/02/2026 - GDI font handle
+ typedef HANDLE HBITMAP;   // GeneralsX @build BenderAI 10/02/2026 - GDI bitmap handle
+ typedef HANDLE HGDIOBJ;   // GeneralsX @build fbraz 11/02/2026 BenderAI - Generic GDI object handle
+@@ -74,4 +88,6 @@
++#ifndef HMONITOR
+ typedef HANDLE HMONITOR;  // Monitor handle (multi-monitor APIs)
++#endif
+ typedef int32_t HRESULT;
+ #endif /* _HANDLE_TYPES_DEFINED */
+ 
+@@ -79,10 +95,14 @@
+ 
+ typedef void *LPVOID;
+ 
++#ifndef LONG
+ typedef int32_t LONG;
++#endif
+ 
+ // DirectX types not in bittype.h
++#ifndef FLOAT
+ typedef float FLOAT;
++#endif
+ 
+ // Microsoft const specifier (DirectX uses it extensively)
+ #ifndef CONST
+@@ -128,4 +148,4 @@
+ #define OUT
+ 
+ #define _isnan isnan
+-#define _finite isfinite
+\ No newline at end of file
++#define _finite isfinite
diff --git a/pkgs/by-name/ge/generalsx/wwaudio-nixpkgs-exclude.patch b/pkgs/by-name/ge/generalsx/wwaudio-nixpkgs-exclude.patch
new file mode 100644
index 000000000000..0055423cfce9
--- /dev/null
+++ b/pkgs/by-name/ge/generalsx/wwaudio-nixpkgs-exclude.patch
@@ -0,0 +1,44 @@
+WWAudio is only needed for the Miles Sound System (Windows W3DView tools).
+When OpenAL or MiniAudio is used (Linux/macOS), the game does not link it,
+and the AIL stub functions in MilesStub.h are incomplete, causing 100+
+compilation errors.  Skip the WWAudio subdirectory in this configuration.
+
+--- a/Core/Libraries/Source/WWVegas/CMakeLists.txt
++++ b/Core/Libraries/Source/WWVegas/CMakeLists.txt
+@@ -31,7 +31,9 @@
+ )
+ 
+ add_subdirectory(WW3D2)
+-add_subdirectory(WWAudio)
++if(NOT SAGE_USE_OPENAL AND NOT SAGE_USE_MINIAUDIO)
++    add_subdirectory(WWAudio)
++endif()
+ add_subdirectory(WWDebug)
+ add_subdirectory(WWDownload)
+ add_subdirectory(WWLib)
+--- a/Generals/Code/Libraries/Source/WWVegas/CMakeLists.txt
++++ b/Generals/Code/Libraries/Source/WWVegas/CMakeLists.txt
+@@ -20,7 +20,9 @@
+     WW3D2
+ )
+ 
+-add_subdirectory(WWAudio)
++if(NOT SAGE_USE_OPENAL AND NOT SAGE_USE_MINIAUDIO)
++    add_subdirectory(WWAudio)
++endif()
+ add_subdirectory(WW3D2)
+ add_subdirectory(WWDownload)
+ 
+--- a/GeneralsMD/Code/Libraries/Source/WWVegas/CMakeLists.txt
++++ b/GeneralsMD/Code/Libraries/Source/WWVegas/CMakeLists.txt
+@@ -20,7 +20,9 @@
+     WW3D2
+ )
+ 
+-add_subdirectory(WWAudio)
++if(NOT SAGE_USE_OPENAL AND NOT SAGE_USE_MINIAUDIO)
++    add_subdirectory(WWAudio)
++endif()
+ add_subdirectory(WW3D2)
+ add_subdirectory(WWDownload)
+ 
