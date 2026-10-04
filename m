From: "Dzming Li" <i@dzming.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxvk_3: init at 3.1.1
Date: Sun, 04 Oct 2026 02:16:59 +0000
Message-ID: <570022.patch.0dad76d31d59@nixpkgs.nixlore.dev>
In-Reply-To: <570022@nixpkgs.nixlore.dev>
References: <570022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570022/commits/0dad76d31d59d0f9e1e6b2404dd28044bba50a6d
X-GitHub-Login: DzmingLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use DXVK 3 for the Linux Wine wrapper and retain the older major-version packages. Adapt native WSI dependencies and include the new dxbc-spirv submodule.

Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md |   4 +
 pkgs/by-name/dx/dxvk/package.nix     |   4 +-
 pkgs/by-name/dx/dxvk_3/package.nix   | 127 +++++++++++++++++++++++++++
 3 files changed, 133 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/dx/dxvk_3/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 36f2eda94a47..b7c31db1e965 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -29,6 +29,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The `dxvk` Wine setup wrapper now uses DXVK 3.x on Linux. DXVK 3.x requires Wine 10.0 or newer and a Vulkan 1.4-capable driver, and removes the `DXVK_FRAME_RATE` environment variable; use `dxvk.maxFrameRate` instead.
+  The native library is available as `dxvk_3`. The `dxvk_1` and `dxvk_2` packages remain available for older hardware and applications.
+  See the [upstream release notes](https://github.com/doitsujin/dxvk/releases/tag/v3.0) for details.
+
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
 - `yeswiki` has been updated from 4.4.2 to 4.6.7 and now requires PHP 8.3 or newer.
diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index f4af351b33c1..3140aa52aa57 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation (
           enableMoltenVKCompat = true;
         }
       else
-        pkgsCross.mingw32.dxvk_2.override { stdenv = mingw32Stdenv; };
+        pkgsCross.mingw32.dxvk_3.override { stdenv = mingw32Stdenv; };
 
     dxvk64 =
       if stdenvNoCC.hostPlatform.isDarwin then
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation (
           enableMoltenVKCompat = true;
         }
       else
-        pkgsCross.mingwW64.dxvk_2.override { stdenv = mingwW64Stdenv; };
+        pkgsCross.mingwW64.dxvk_3.override { stdenv = mingwW64Stdenv; };
   in
   {
     pname = "dxvk";
diff --git a/pkgs/by-name/dx/dxvk_3/package.nix b/pkgs/by-name/dx/dxvk_3/package.nix
new file mode 100644
index 000000000000..fb0ec8faeb74
--- /dev/null
+++ b/pkgs/by-name/dx/dxvk_3/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgsBuildHost,
+  glslang,
+  meson,
+  ninja,
+  pkg-config,
+  windows,
+  spirv-headers,
+  vulkan-headers,
+  SDL2,
+  sdl3,
+  glfw,
+  gitUpdater,
+  sdl2Support ? (!stdenv.hostPlatform.isWindows),
+  sdl3Support ? (!stdenv.hostPlatform.isWindows),
+  glfwSupport ? (!stdenv.hostPlatform.isWindows),
+}:
+
+assert stdenv.hostPlatform.isWindows -> !glfwSupport && !sdl2Support && !sdl3Support;
+
+let
+  inherit (stdenv) hostPlatform;
+
+  libPrefix = lib.optionalString (!hostPlatform.isWindows) "lib";
+  soVersion =
+    version:
+    if hostPlatform.isDarwin then
+      ".${version}${hostPlatform.extensions.sharedLibrary}"
+    else if hostPlatform.isWindows then
+      hostPlatform.extensions.sharedLibrary
+    else
+      "${hostPlatform.extensions.sharedLibrary}.${version}";
+
+  libglfw = "${libPrefix}glfw${soVersion "3"}";
+  libSDL2 = "${libPrefix}SDL2${lib.optionalString (!hostPlatform.isWindows) "-2.0"}${soVersion "0"}";
+  libSDL3 = "${libPrefix}SDL3${soVersion "0"}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dxvk";
+  version = "3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "doitsujin";
+    repo = "dxvk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a9BWTdL1ZSA0Rsf2+N/udDPgSEEEU4idWBzXu8C0pY4=";
+    fetchSubmodules = true; # Needed for the DirectX headers, libdisplay-info, and dxbc-spirv
+  };
+
+  postPatch = ''
+    substituteInPlace subprojects/libdisplay-info/tool/gen-search-table.py \
+      --replace-fail "/usr/bin/env python3" "${lib.getBin pkgsBuildHost.python3}/bin/python3"
+  ''
+  + lib.optionalString glfwSupport ''
+    substituteInPlace src/wsi/glfw/wsi_platform_glfw.cpp \
+      --replace-fail '${libglfw}' '${lib.getLib glfw}/lib/${libglfw}'
+  ''
+  + lib.optionalString sdl2Support ''
+    substituteInPlace src/wsi/sdl2/wsi_platform_sdl2.cpp \
+      --replace-fail '${libSDL2}' '${lib.getLib SDL2}/lib/${libSDL2}'
+  ''
+  + lib.optionalString sdl3Support ''
+    substituteInPlace src/wsi/sdl3/wsi_platform_sdl3.cpp \
+      --replace-fail '${libSDL3}' '${lib.getLib sdl3}/lib/${libSDL3}'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glslang
+    meson
+    ninja
+  ]
+  ++ lib.optionals (glfwSupport || sdl2Support || sdl3Support) [ pkg-config ];
+
+  buildInputs = [
+    spirv-headers
+    vulkan-headers
+  ]
+  ++ lib.optionals sdl2Support [ SDL2 ]
+  ++ lib.optionals sdl3Support [ sdl3 ]
+  ++ lib.optionals glfwSupport [ glfw ]
+  ++ lib.optionals hostPlatform.isWindows [ windows.pthreads ];
+
+  # Build with the Vulkan SDK in nixpkgs.
+  preConfigure = ''
+    rm -rf include/spirv/include include/vulkan/include
+    mkdir -p include/spirv/include include/vulkan/include
+  '';
+
+  mesonFlags = lib.optionals (!hostPlatform.isWindows) [
+    (lib.mesonEnable "native_glfw" glfwSupport)
+    (lib.mesonEnable "native_sdl2" sdl2Support)
+    (lib.mesonEnable "native_sdl3" sdl3Support)
+  ];
+
+  mesonBuildType = "release";
+
+  doCheck = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    allowedVersions = "^3\\.";
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Vulkan-based translation layer for Direct3D 8/9/10/11";
+    homepage = "https://github.com/doitsujin/dxvk";
+    changelog = "https://github.com/doitsujin/dxvk/releases";
+    maintainers = [ lib.maintainers.reckenrode ];
+    license = lib.licenses.zlib;
+    badPlatforms = lib.platforms.darwin;
+    platforms = lib.platforms.windows ++ lib.platforms.unix;
+    pkgConfigModules = [
+      "dxvk-d3d10core"
+      "dxvk-d3d11"
+      "dxvk-d3d8"
+      "dxvk-d3d9"
+      "dxvk-dxgi"
+    ];
+  };
+})
