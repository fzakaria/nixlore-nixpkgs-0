From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vita3k: 4065 -> 4403, build from source
Date: Mon, 23 Nov 2026 21:37:04 +0000
Message-ID: <592277.patch.367680361885@nixpkgs.nixlore.dev>
In-Reply-To: <592277@nixpkgs.nixlore.dev>
References: <592277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592277/commits/3676803618853cdecd16d49d077b847db39db464
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../vi/vita3k/install-datadir-assets.patch    |  40 ++++++
 pkgs/by-name/vi/vita3k/package.nix            | 129 +++++++++++++++---
 .../by-name/vi/vita3k/use-system-ffmpeg.patch |  62 +++++++++
 pkgs/by-name/vi/vita3k/use-system-sdl3.patch  |  49 +++++++
 4 files changed, 258 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/vi/vita3k/install-datadir-assets.patch
 create mode 100644 pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch
 create mode 100644 pkgs/by-name/vi/vita3k/use-system-sdl3.patch

diff --git a/pkgs/by-name/vi/vita3k/install-datadir-assets.patch b/pkgs/by-name/vi/vita3k/install-datadir-assets.patch
new file mode 100644
index 000000000000..ce4a70672a85
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/install-datadir-assets.patch
@@ -0,0 +1,40 @@
+From 4319a8bcd05364ce389fe55c04c7581b66b729c4 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 17:37:56 -0300
+Subject: [PATCH 3/5] app: Look for static assets in the install data directory
+
+---
+ vita3k/app/CMakeLists.txt   | 4 ++++
+ vita3k/app/src/app_init.cpp | 3 +++
+ 2 files changed, 7 insertions(+)
+
+diff --git a/vita3k/app/CMakeLists.txt b/vita3k/app/CMakeLists.txt
+index 3d9cca4e..ced7c9ca 100644
+--- a/vita3k/app/CMakeLists.txt
++++ b/vita3k/app/CMakeLists.txt
+@@ -27,4 +27,8 @@ endif()
+ if (LINUX)
+     find_package(X11 REQUIRED)
+     target_link_libraries(app PRIVATE ${X11_LIBRARIES})
++
++    # Where the static assets are installed, for prefixes other than /usr and /usr/local
++    include(GNUInstallDirs)
++    target_compile_definitions(app PRIVATE "VITA3K_INSTALL_DATADIR=\"${CMAKE_INSTALL_FULL_DATADIR}/Vita3K\"")
+ endif()
+diff --git a/vita3k/app/src/app_init.cpp b/vita3k/app/src/app_init.cpp
+index ad44ecdf..81e930c2 100644
+--- a/vita3k/app/src/app_init.cpp
++++ b/vita3k/app/src/app_init.cpp
+@@ -366,6 +366,9 @@ bool init_paths(Root &root_paths) {
+         }
+ 
+         const constexpr char *static_asset_paths[] = {
++#ifdef VITA3K_INSTALL_DATADIR
++            VITA3K_INSTALL_DATADIR,
++#endif
+             "/usr/local/share/Vita3K",
+             "/usr/share/Vita3K",
+             "/app/share/Vita3K",
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index a625b15b7d8f..50598d77e8a0 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -1,36 +1,121 @@
 {
   lib,
-  appimageTools,
-  makeWrapper,
-  nix-update-script,
-  fetchurl,
+  alsa-lib,
+  boost,
+  clangStdenv,
+  cmake,
+  common-updater-scripts,
+  curl,
+  fetchFromGitHub,
+  ffmpeg_7,
+  jq,
+  libpulseaudio,
+  ninja,
+  openssl,
+  pkg-config,
+  python3,
+  qt6,
+  sdl3,
+  vulkan-loader,
+  writeShellScript,
 }:
 
-appimageTools.wrapType2 (finalAttrs: {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "vita3k";
-  version = "4065";
+  version = "4403";
 
-  src = fetchurl {
-    url = "https://github.com/Vita3K/Vita3K-builds/releases/download/${finalAttrs.version}/Vita3K-x86_64.AppImage";
-    sha256 = "sha256-jgypzFZgQeBvtuEuw51ex6r7tOqTYaIJAE3JzDRMcWI=";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Vita3K";
+    repo = "Vita3K";
+    rev = "a631dd35d46747fdb27d7715a0524ea67b0b1a89";
+    fetchSubmodules = true;
+    hash = "sha256-QJNtfYf9Zwt6e8+v25yy9Q96nLRp4nF5lzpLq9ciA6U=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  patches = [
+    # https://github.com/Vita3K/Vita3K/pull/4457
+    ./use-system-sdl3.patch
+    ./use-system-ffmpeg.patch
+    ./install-datadir-assets.patch
+  ];
+
+  postPatch = ''
+    # the build number comes from git; a branch other than master keeps the self-updater off
+    substituteInPlace cmake/version.cmake \
+      --replace-fail 'if(GIT_HASH STREQUAL "")' '
+        set(GIT_COUNT "${finalAttrs.version}")
+        set(GIT_HASH "${builtins.substring 0 8 finalAttrs.src.rev}")
+        set(GIT_REPO "Vita3K")
+        set(GIT_BRANCH "nixpkgs")
+        if(GIT_HASH STREQUAL "")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
 
-  extraPkgs = pkgs: [ pkgs.sdl3 ];
+  buildInputs = [
+    alsa-lib
+    boost
+    curl
+    ffmpeg_7
+    libpulseaudio
+    openssl
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtsvg
+    sdl3
+  ];
 
-  extraInstallCommands = ''
-    install -Dm444 ${finalAttrs.contents}/vita3k.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/vita3k.desktop \
-      --replace-fail "Exec=Vita3K" "Exec=vita3k"
-    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
-    wrapProgram $out/bin/vita3k \
-      --set APPIMAGE 1 \
-      --unset QT_PLUGIN_PATH \
-      --unset QML2_IMPORT_PATH
+  cmakeFlags = [
+    # clang-scan-deps runs outside the cc wrapper and can't find the headers
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
+    (lib.cmakeBool "FMT_MODULE" false)
+    (lib.cmakeBool "USE_DISCORD_RICH_PRESENCE" false)
+    (lib.cmakeBool "VITA3K_FORCE_SYSTEM_BOOST" true)
+    (lib.cmakeBool "VITA3K_USE_SYSTEM_FFMPEG" true)
+    (lib.cmakeBool "VITA3K_USE_SYSTEM_SDL" true)
+  ];
+
+  postInstall = ''
+    # headers, static libraries and CMake files of the bundled dependencies
+    rm -r $out/include $out/lib $out/share/cmake
+    # the command of the AppImage-based package
+    ln -s Vita3K $out/bin/vita3k
   '';
 
-  passthru.updateScript = nix-update-script { };
+  # libvulkan.so.1 is loaded with dlopen
+  qtWrapperArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ vulkan-loader ])
+  ];
+
+  # versions are build numbers; the release notes of each build name its commit
+  passthru.updateScript = writeShellScript "update-vita3k" ''
+    set -euo pipefail
+    PATH=${
+      lib.makeBinPath [
+        common-updater-scripts
+        curl
+        jq
+      ]
+    }:$PATH
+    release=$(curl -sSfL ''${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+      https://api.github.com/repos/Vita3K/Vita3K-builds/releases/latest)
+    version=$(jq -r .tag_name <<< "$release")
+    rev=$(jq -r .body <<< "$release" | grep -oE 'Vita3K/Vita3K/commit/[0-9a-f]{40}' | head -1 | cut -d/ -f4)
+    update-source-version vita3k "$version" --rev="$rev"
+  '';
 
   meta = {
     description = "Experimental PlayStation Vita emulator";
@@ -38,6 +123,6 @@ appimageTools.wrapType2 (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ ekisu ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "vita3k";
+    mainProgram = "Vita3K";
   };
 })
diff --git a/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch b/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch
new file mode 100644
index 000000000000..3630d90e316e
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch
@@ -0,0 +1,62 @@
+From cee1aac7c6e5b75057b930316d50d09c458ad5f7 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 17:37:48 -0300
+Subject: [PATCH 2/5] cmake: Allow using the system FFmpeg
+
+---
+ CMakeLists.txt          |  6 ++++++
+ external/CMakeLists.txt | 20 +++++++++++++++++---
+ 2 files changed, 23 insertions(+), 3 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 03c415d8..65abe4a4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -141,6 +141,12 @@ if(VITA3K_USE_SYSTEM_SDL)
+ 	find_package(SDL3 3.4 REQUIRED CONFIG)
+ endif()
+ 
++############################
++########## FFmpeg ##########
++############################
++
++option(VITA3K_USE_SYSTEM_FFMPEG "Use the FFmpeg version in the system instead of downloading the prebuilt one" OFF)
++
+ if(WIN32)
+ 	add_compile_definitions("_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS" "_CRT_SECURE_NO_WARNINGS" "NOMINMAX")
+ endif()
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index afb0f550..e0ab3289 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -270,10 +270,24 @@ target_include_directories(vma INTERFACE
+ 	"${CMAKE_CURRENT_SOURCE_DIR}/VulkanMemoryAllocator-Hpp/include"
+ 	"${CMAKE_CURRENT_SOURCE_DIR}/VulkanMemoryAllocator-Hpp/VulkanMemoryAllocator/include")
+ 
+-if(ANDROID)
+-	set(USE_STATIC_ANDROID_FFMPEG ON)
++if(VITA3K_USE_SYSTEM_FFMPEG)
++	find_package(PkgConfig REQUIRED)
++	pkg_check_modules(FFMPEG REQUIRED IMPORTED_TARGET
++		libavformat libavcodec libswscale libavutil libavfilter libswresample)
++	# The AAC decoder uses libavcodec internals (codec_internal.h), which are not installed,
++	# so the headers that come with the prebuilts are used and the versions must match
++	if(NOT FFMPEG_libavcodec_VERSION MATCHES "^61\\.19\\.")
++		message(FATAL_ERROR "The system FFmpeg must be FFmpeg 7.1 (libavcodec 61.19), found libavcodec ${FFMPEG_libavcodec_VERSION}")
++	endif()
++	add_library(ffmpeg INTERFACE)
++	target_include_directories(ffmpeg INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/ffmpeg/include")
++	target_link_libraries(ffmpeg INTERFACE PkgConfig::FFMPEG)
++else()
++	if(ANDROID)
++		set(USE_STATIC_ANDROID_FFMPEG ON)
++	endif()
++	add_subdirectory(ffmpeg)
+ endif()
+-add_subdirectory(ffmpeg)
+ if(MINGW)
+ 	# libavutil needs bcrypt; Boost.Filesystem used to pull it in
+ 	target_link_libraries(ffmpeg INTERFACE bcrypt)
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/vi/vita3k/use-system-sdl3.patch b/pkgs/by-name/vi/vita3k/use-system-sdl3.patch
new file mode 100644
index 000000000000..57e1898e29ee
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/use-system-sdl3.patch
@@ -0,0 +1,49 @@
+From 1e45f2ce30fb14eaaf6be82a6cbffbda8d380dd0 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 17:37:30 -0300
+Subject: [PATCH 1/5] cmake: Allow using the system SDL3
+
+---
+ CMakeLists.txt          | 10 ++++++++++
+ external/CMakeLists.txt |  4 +++-
+ 2 files changed, 13 insertions(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 548dfe9d..03c415d8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -131,6 +131,16 @@ endmacro(get_boost)
+ 
+ get_boost()
+ 
++############################
++########### SDL ############
++############################
++
++option(VITA3K_USE_SYSTEM_SDL "Use the SDL3 version in the system instead of building the one included with Vita3K" OFF)
++
++if(VITA3K_USE_SYSTEM_SDL)
++	find_package(SDL3 3.4 REQUIRED CONFIG)
++endif()
++
+ if(WIN32)
+ 	add_compile_definitions("_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS" "_CRT_SECURE_NO_WARNINGS" "NOMINMAX")
+ endif()
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index 26ed6ed5..afb0f550 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -80,7 +80,9 @@ add_subdirectory(libfat16)
+ add_library(miniz STATIC miniz/miniz.c miniz/miniz.h)
+ target_include_directories(miniz PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/miniz")
+ 
+-add_subdirectory(sdl)
++if(NOT VITA3K_USE_SYSTEM_SDL)
++	add_subdirectory(sdl)
++endif()
+ 
+ # Cubeb setup, from https://github.com/RPCS3/rpcs3/blob/master/3rdparty/cubeb/CMakeLists.txt
+ set(BUILD_SHARED_LIBS FALSE CACHE BOOL "Don't build shared libs")
+-- 
+2.56.0
+
