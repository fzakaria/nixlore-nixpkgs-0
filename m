From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: 4403 -> 4437
Date: Wed, 25 Nov 2026 16:25:56 +0000
Message-ID: <593148.patch.8581003ccd5d@nixpkgs.nixlore.dev>
In-Reply-To: <593148@nixpkgs.nixlore.dev>
References: <593148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593148/commits/8581003ccd5d25de2f36a4fcf7e82eff7a520f7d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../vi/vita3k/install-datadir-assets.patch    | 40 ----------
 .../vi/vita3k/optional-macos-tools.patch      |  4 +-
 pkgs/by-name/vi/vita3k/package.nix            | 15 ++--
 .../by-name/vi/vita3k/use-system-ffmpeg.patch | 14 ++--
 .../vi/vita3k/use-system-moltenvk.patch       | 75 -------------------
 pkgs/by-name/vi/vita3k/use-system-sdl3.patch  | 49 ------------
 6 files changed, 18 insertions(+), 179 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vita3k/install-datadir-assets.patch
 delete mode 100644 pkgs/by-name/vi/vita3k/use-system-moltenvk.patch
 delete mode 100644 pkgs/by-name/vi/vita3k/use-system-sdl3.patch

diff --git a/pkgs/by-name/vi/vita3k/install-datadir-assets.patch b/pkgs/by-name/vi/vita3k/install-datadir-assets.patch
deleted file mode 100644
index ce4a70672a85..000000000000
--- a/pkgs/by-name/vi/vita3k/install-datadir-assets.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 4319a8bcd05364ce389fe55c04c7581b66b729c4 Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Mon, 23 Nov 2026 17:37:56 -0300
-Subject: [PATCH 3/5] app: Look for static assets in the install data directory
-
----
- vita3k/app/CMakeLists.txt   | 4 ++++
- vita3k/app/src/app_init.cpp | 3 +++
- 2 files changed, 7 insertions(+)
-
-diff --git a/vita3k/app/CMakeLists.txt b/vita3k/app/CMakeLists.txt
-index 3d9cca4e..ced7c9ca 100644
---- a/vita3k/app/CMakeLists.txt
-+++ b/vita3k/app/CMakeLists.txt
-@@ -27,4 +27,8 @@ endif()
- if (LINUX)
-     find_package(X11 REQUIRED)
-     target_link_libraries(app PRIVATE ${X11_LIBRARIES})
-+
-+    # Where the static assets are installed, for prefixes other than /usr and /usr/local
-+    include(GNUInstallDirs)
-+    target_compile_definitions(app PRIVATE "VITA3K_INSTALL_DATADIR=\"${CMAKE_INSTALL_FULL_DATADIR}/Vita3K\"")
- endif()
-diff --git a/vita3k/app/src/app_init.cpp b/vita3k/app/src/app_init.cpp
-index ad44ecdf..81e930c2 100644
---- a/vita3k/app/src/app_init.cpp
-+++ b/vita3k/app/src/app_init.cpp
-@@ -366,6 +366,9 @@ bool init_paths(Root &root_paths) {
-         }
- 
-         const constexpr char *static_asset_paths[] = {
-+#ifdef VITA3K_INSTALL_DATADIR
-+            VITA3K_INSTALL_DATADIR,
-+#endif
-             "/usr/local/share/Vita3K",
-             "/usr/share/Vita3K",
-             "/app/share/Vita3K",
--- 
-2.56.0
-
diff --git a/pkgs/by-name/vi/vita3k/optional-macos-tools.patch b/pkgs/by-name/vi/vita3k/optional-macos-tools.patch
index 1fc1037f991f..691a459caaf6 100644
--- a/pkgs/by-name/vi/vita3k/optional-macos-tools.patch
+++ b/pkgs/by-name/vi/vita3k/optional-macos-tools.patch
@@ -1,7 +1,7 @@
-From cee59f33391e20011ccfda55507f8e74d01b5363 Mon Sep 17 00:00:00 2001
+From 6ec2d518ed5ae6f3dae3872d6a118d26a9d39a68 Mon Sep 17 00:00:00 2001
 From: Rafael Ieda <git@ieda.me>
 Date: Mon, 23 Nov 2026 17:38:32 -0300
-Subject: [PATCH 5/5] cmake: Skip the macOS icon and signing when the tools are
+Subject: [PATCH 2/2] cmake: Skip the macOS icon and signing when the tools are
  missing
 
 ---
diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 77ec4379ceb3..fbf67fd2ee55 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -27,7 +27,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "vita3k";
-  version = "4403";
+  version = "4437";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,17 +35,20 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Vita3K";
     repo = "Vita3K";
-    rev = "a631dd35d46747fdb27d7715a0524ea67b0b1a89";
+    rev = "b123d9ddc974a5e81fdfba92f0eed9c4428d11d4";
     fetchSubmodules = true;
-    hash = "sha256-QJNtfYf9Zwt6e8+v25yy9Q96nLRp4nF5lzpLq9ciA6U=";
+    hash = "sha256-PK5WP6O+NnXRjPGt5vTwhFzqI8mRyIH5mg+ojxyWolo=";
   };
 
   patches = [
+    # Not upstreamable: the AAC decoder uses libavcodec internals, which upstream only
+    # supports with its static FFmpeg. The store path pins the libavcodec it was built
+    # against, and the patch checks the libavcodec version at configure time
     # https://github.com/Vita3K/Vita3K/pull/4457
-    ./use-system-sdl3.patch
     ./use-system-ffmpeg.patch
-    ./install-datadir-assets.patch
-    ./use-system-moltenvk.patch
+    # sips, iconutil and codesign aren't in the darwin sandbox, upstream relies on them
+    # being present on macOS
+    # https://github.com/Vita3K/Vita3K/pull/4457
     ./optional-macos-tools.patch
   ];
 
diff --git a/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch b/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch
index 3630d90e316e..5eacac897850 100644
--- a/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch
+++ b/pkgs/by-name/vi/vita3k/use-system-ffmpeg.patch
@@ -1,7 +1,7 @@
-From cee1aac7c6e5b75057b930316d50d09c458ad5f7 Mon Sep 17 00:00:00 2001
+From e94fdc4e13a4b7608cb212671a6e7e1f38e5e7a1 Mon Sep 17 00:00:00 2001
 From: Rafael Ieda <git@ieda.me>
 Date: Mon, 23 Nov 2026 17:37:48 -0300
-Subject: [PATCH 2/5] cmake: Allow using the system FFmpeg
+Subject: [PATCH 1/2] cmake: Allow using the system FFmpeg
 
 ---
  CMakeLists.txt          |  6 ++++++
@@ -9,11 +9,11 @@ Subject: [PATCH 2/5] cmake: Allow using the system FFmpeg
  2 files changed, 23 insertions(+), 3 deletions(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 03c415d8..65abe4a4 100644
+index 5a3611f5..6ba69a9a 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -141,6 +141,12 @@ if(VITA3K_USE_SYSTEM_SDL)
- 	find_package(SDL3 3.4 REQUIRED CONFIG)
+@@ -141,6 +141,12 @@ if(APPLE)
+ 	option(VITA3K_USE_SYSTEM_MOLTENVK "Use the MoltenVK version in the system instead of downloading the prebuilt one" OFF)
  endif()
  
 +############################
@@ -26,10 +26,10 @@ index 03c415d8..65abe4a4 100644
  	add_compile_definitions("_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS" "_CRT_SECURE_NO_WARNINGS" "NOMINMAX")
  endif()
 diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index afb0f550..e0ab3289 100644
+index 290be42e..cf97dcd9 100644
 --- a/external/CMakeLists.txt
 +++ b/external/CMakeLists.txt
-@@ -270,10 +270,24 @@ target_include_directories(vma INTERFACE
+@@ -277,10 +277,24 @@ target_include_directories(vma INTERFACE
  	"${CMAKE_CURRENT_SOURCE_DIR}/VulkanMemoryAllocator-Hpp/include"
  	"${CMAKE_CURRENT_SOURCE_DIR}/VulkanMemoryAllocator-Hpp/VulkanMemoryAllocator/include")
  
diff --git a/pkgs/by-name/vi/vita3k/use-system-moltenvk.patch b/pkgs/by-name/vi/vita3k/use-system-moltenvk.patch
deleted file mode 100644
index 929766a68627..000000000000
--- a/pkgs/by-name/vi/vita3k/use-system-moltenvk.patch
+++ /dev/null
@@ -1,75 +0,0 @@
-From acf51c32164704dbb72f79eed513adf76066408a Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Mon, 23 Nov 2026 17:38:12 -0300
-Subject: [PATCH 4/5] cmake: Allow using the system MoltenVK
-
----
- CMakeLists.txt          |  8 ++++++++
- external/CMakeLists.txt | 31 +++++++++++++++++++------------
- 2 files changed, 27 insertions(+), 12 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 65abe4a4..6a82629c 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -147,6 +147,14 @@ endif()
- 
- option(VITA3K_USE_SYSTEM_FFMPEG "Use the FFmpeg version in the system instead of downloading the prebuilt one" OFF)
- 
-+############################
-+######### MoltenVK #########
-+############################
-+
-+if(APPLE)
-+	option(VITA3K_USE_SYSTEM_MOLTENVK "Use the MoltenVK version in the system instead of downloading the prebuilt one" OFF)
-+endif()
-+
- if(WIN32)
- 	add_compile_definitions("_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS" "_CRT_SECURE_NO_WARNINGS" "NOMINMAX")
- endif()
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index e0ab3289..3ac592cb 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -228,19 +228,26 @@ target_include_directories(CLI11 INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/cli11")
- add_library(vulkan INTERFACE)
- target_include_directories(vulkan INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/VulkanMemoryAllocator-Hpp/Vulkan-Headers/include")
- if(APPLE)
--	if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar")
--		message(STATUS "Downloading MoltenVK...")
--		file(DOWNLOAD https://github.com/KhronosGroup/MoltenVK/releases/download/v1.4.1/MoltenVK-macos.tar
--			"${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar"
--			SHOW_PROGRESS
--			EXPECTED_HASH SHA256=5ea0c259df7ded9a275444820f09cced54d6e5a7c7a31d262de62a5cdb7e15cf)
--	endif()
--	if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK")
--		execute_process(COMMAND tar xf "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar" --strip-components=1 MoltenVK/MoltenVK 
--			WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/external")
-+	if(VITA3K_USE_SYSTEM_MOLTENVK)
-+		find_path(MOLTENVK_INCLUDE_DIR MoltenVK/mvk_vulkan.h REQUIRED)
-+		find_library(MOLTENVK_LIBRARY MoltenVK REQUIRED)
-+		target_include_directories(vulkan INTERFACE "${MOLTENVK_INCLUDE_DIR}")
-+		set(MOLTENVK_DYLIB "${MOLTENVK_LIBRARY}" PARENT_SCOPE)
-+	else()
-+		if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar")
-+			message(STATUS "Downloading MoltenVK...")
-+			file(DOWNLOAD https://github.com/KhronosGroup/MoltenVK/releases/download/v1.4.1/MoltenVK-macos.tar
-+				"${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar"
-+				SHOW_PROGRESS
-+				EXPECTED_HASH SHA256=5ea0c259df7ded9a275444820f09cced54d6e5a7c7a31d262de62a5cdb7e15cf)
-+		endif()
-+		if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK")
-+			execute_process(COMMAND tar xf "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar" --strip-components=1 MoltenVK/MoltenVK 
-+				WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/external")
-+		endif()
-+		target_include_directories(vulkan INTERFACE "${CMAKE_BINARY_DIR}/external/MoltenVK/include")
-+		set(MOLTENVK_DYLIB "${CMAKE_BINARY_DIR}/external/MoltenVK/dylib/macOS/libMoltenVK.dylib" PARENT_SCOPE)
- 	endif()
--	target_include_directories(vulkan INTERFACE "${CMAKE_BINARY_DIR}/external/MoltenVK/include")
--	set(MOLTENVK_DYLIB "${CMAKE_BINARY_DIR}/external/MoltenVK/dylib/macOS/libMoltenVK.dylib" PARENT_SCOPE)
- elseif(ANDROID AND NOT (CMAKE_BUILD_TYPE STREQUAL "Release"))
- 	# add validation layer
- 	if (NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../android/prebuilt/${ANDROID_ABI}/libVkLayer_khronos_validation.so")
--- 
-2.56.0
-
diff --git a/pkgs/by-name/vi/vita3k/use-system-sdl3.patch b/pkgs/by-name/vi/vita3k/use-system-sdl3.patch
deleted file mode 100644
index 57e1898e29ee..000000000000
--- a/pkgs/by-name/vi/vita3k/use-system-sdl3.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 1e45f2ce30fb14eaaf6be82a6cbffbda8d380dd0 Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Mon, 23 Nov 2026 17:37:30 -0300
-Subject: [PATCH 1/5] cmake: Allow using the system SDL3
-
----
- CMakeLists.txt          | 10 ++++++++++
- external/CMakeLists.txt |  4 +++-
- 2 files changed, 13 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 548dfe9d..03c415d8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -131,6 +131,16 @@ endmacro(get_boost)
- 
- get_boost()
- 
-+############################
-+########### SDL ############
-+############################
-+
-+option(VITA3K_USE_SYSTEM_SDL "Use the SDL3 version in the system instead of building the one included with Vita3K" OFF)
-+
-+if(VITA3K_USE_SYSTEM_SDL)
-+	find_package(SDL3 3.4 REQUIRED CONFIG)
-+endif()
-+
- if(WIN32)
- 	add_compile_definitions("_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS" "_CRT_SECURE_NO_WARNINGS" "NOMINMAX")
- endif()
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index 26ed6ed5..afb0f550 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -80,7 +80,9 @@ add_subdirectory(libfat16)
- add_library(miniz STATIC miniz/miniz.c miniz/miniz.h)
- target_include_directories(miniz PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/miniz")
- 
--add_subdirectory(sdl)
-+if(NOT VITA3K_USE_SYSTEM_SDL)
-+	add_subdirectory(sdl)
-+endif()
- 
- # Cubeb setup, from https://github.com/RPCS3/rpcs3/blob/master/3rdparty/cubeb/CMakeLists.txt
- set(BUILD_SHARED_LIBS FALSE CACHE BOOL "Don't build shared libs")
--- 
-2.56.0
-
