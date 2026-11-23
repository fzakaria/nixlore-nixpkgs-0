From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vita3k: enable on aarch64-darwin
Date: Mon, 23 Nov 2026 21:37:06 +0000
Message-ID: <592277.patch.cd7c19b1cc57@nixpkgs.nixlore.dev>
In-Reply-To: <592277@nixpkgs.nixlore.dev>
References: <592277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592277/commits/cd7c19b1cc576d8991a05b208653bc1d94b54bce
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../vi/vita3k/optional-macos-tools.patch      | 87 +++++++++++++++++++
 pkgs/by-name/vi/vita3k/package.nix            | 52 +++++++++--
 .../vi/vita3k/use-system-moltenvk.patch       | 75 ++++++++++++++++
 3 files changed, 209 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/vi/vita3k/optional-macos-tools.patch
 create mode 100644 pkgs/by-name/vi/vita3k/use-system-moltenvk.patch

diff --git a/pkgs/by-name/vi/vita3k/optional-macos-tools.patch b/pkgs/by-name/vi/vita3k/optional-macos-tools.patch
new file mode 100644
index 000000000000..1fc1037f991f
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/optional-macos-tools.patch
@@ -0,0 +1,87 @@
+From cee59f33391e20011ccfda55507f8e74d01b5363 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 17:38:32 -0300
+Subject: [PATCH 5/5] cmake: Skip the macOS icon and signing when the tools are
+ missing
+
+---
+ vita3k/CMakeLists.txt | 26 +++++++++++++++++---------
+ 1 file changed, 17 insertions(+), 9 deletions(-)
+
+diff --git a/vita3k/CMakeLists.txt b/vita3k/CMakeLists.txt
+index a364b3c1..5d0134d7 100644
+--- a/vita3k/CMakeLists.txt
++++ b/vita3k/CMakeLists.txt
+@@ -212,6 +212,9 @@ if(APPLE)
+ 		endif()
+ 	endif()
+ 
++	find_program(SIPS_EXECUTABLE sips)
++	find_program(ICONUTIL_EXECUTABLE iconutil)
++
+ 	if(XCODE_VERSION VERSION_GREATER_EQUAL "26.0")
+ 		if(CMAKE_GENERATOR STREQUAL "Xcode")
+ 			# If Xcode generator AND have Xcode 26 or greater, have Xcode compile the icon
+@@ -252,7 +255,7 @@ if(APPLE)
+ 				COMMENT "Setting CFBundleIconName for Assets.car icon"
+ 				VERBATIM)
+ 		endif()
+-	else()
++	elseif(SIPS_EXECUTABLE AND ICONUTIL_EXECUTABLE)
+ 		# Otherwise if Xcode tools are less than 26, generate an .icns from the svg so at least there's something
+ 		set(VITA3K_ICONSET "${MAC_ICON_OUT}/Vita3K.iconset")
+ 		set(VITA3K_ICON_1024 "${MAC_ICON_OUT}/icon_1024.png")
+@@ -262,9 +265,9 @@ if(APPLE)
+ 		foreach(size 16 32 128 256 512)
+ 			math(EXPR size2x "${size} * 2")
+ 			list(APPEND VITA3K_ICON_CMDS	# builds a command list
+-				COMMAND sips -z ${size} ${size} "${VITA3K_ICON_1024}"
++				COMMAND "${SIPS_EXECUTABLE}" -z ${size} ${size} "${VITA3K_ICON_1024}"
+ 					--out "${VITA3K_ICONSET}/icon_${size}x${size}.png"
+-				COMMAND sips -z ${size2x} ${size2x} "${VITA3K_ICON_1024}"
++				COMMAND "${SIPS_EXECUTABLE}" -z ${size2x} ${size2x} "${VITA3K_ICON_1024}"
+ 					--out "${VITA3K_ICONSET}/icon_${size}x${size}@2x.png")
+ 		endforeach()
+ 
+@@ -272,9 +275,9 @@ if(APPLE)
+ 			OUTPUT "${VITA3K_ICNS}"
+ 			COMMAND ${CMAKE_COMMAND} -E make_directory "${VITA3K_ICONSET}"
+ 			# sips can only convert from svg on macos 13+ which is our minimum version target anyhow
+-			COMMAND sips -s format png -z 1024 1024 "${VITA3K_ICON_SVG}" --out "${VITA3K_ICON_1024}"
++			COMMAND "${SIPS_EXECUTABLE}" -s format png -z 1024 1024 "${VITA3K_ICON_SVG}" --out "${VITA3K_ICON_1024}"
+ 			${VITA3K_ICON_CMDS}	# executes commands list
+-			COMMAND iconutil -c icns -o "${VITA3K_ICNS}" "${VITA3K_ICONSET}"
++			COMMAND "${ICONUTIL_EXECUTABLE}" -c icns -o "${VITA3K_ICNS}" "${VITA3K_ICONSET}"
+ 			DEPENDS "${VITA3K_ICON_SVG}"
+ 			COMMENT "Manually building ${VITA3K_APP_ID}.svg into Vita3K.icns"
+ 			VERBATIM)
+@@ -282,6 +285,8 @@ if(APPLE)
+ 			GENERATED TRUE MACOSX_PACKAGE_LOCATION "Resources")
+ 		target_sources(vita3k PRIVATE "${VITA3K_ICNS}")
+ 		set(MACOSX_BUNDLE_ICON_FILE "Vita3K")
++	else()
++		message(WARNING "sips or iconutil not found, the app bundle will have no icon")
+ 	endif()
+ 
+ 	add_custom_command(
+@@ -318,10 +323,13 @@ if(APPLE)
+ 			COMMAND "${MACDEPLOYQT_EXECUTABLE}" "$<TARGET_FILE_DIR:vita3k>/../.." "$<$<CONFIG:Debug,RelWithDebInfo>:-no-strip>")
+ 	endif()
+ 
+-	add_custom_command(
+-		TARGET vita3k
+-		POST_BUILD
+-		COMMAND codesign --force --deep --preserve-metadata=entitlements,requirements,flags,runtime --sign - "$<TARGET_FILE_DIR:vita3k>/../..")
++	find_program(CODESIGN_EXECUTABLE codesign)
++	if(CODESIGN_EXECUTABLE)
++		add_custom_command(
++			TARGET vita3k
++			POST_BUILD
++			COMMAND "${CODESIGN_EXECUTABLE}" --force --deep --preserve-metadata=entitlements,requirements,flags,runtime --sign - "$<TARGET_FILE_DIR:vita3k>/../..")
++	endif()
+ elseif(LINUX)
+ 	include("${CMAKE_SOURCE_DIR}/cmake/generate_metainfo.cmake")
+ 	set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,-rpath='$ORIGIN'")
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 1107512533c2..72cd57b5a1d1 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -6,10 +6,15 @@
   cmake,
   common-updater-scripts,
   curl,
+  darwin,
   fetchFromGitHub,
   ffmpeg_7,
   jq,
+  libicns,
   libpulseaudio,
+  librsvg,
+  makeWrapper,
+  moltenvk,
   ninja,
   openssl,
   pkg-config,
@@ -40,6 +45,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     ./use-system-sdl3.patch
     ./use-system-ffmpeg.patch
     ./install-datadir-assets.patch
+    ./use-system-moltenvk.patch
+    ./optional-macos-tools.patch
   ];
 
   postPatch = ''
@@ -60,20 +67,30 @@ clangStdenv.mkDerivation (finalAttrs: {
     python3
     qt6.qttools
     qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+    # mig, for dynarmic's macOS exception handler
+    darwin.bootstrap_cmds
+    libicns
+    librsvg
+    makeWrapper
   ];
 
   buildInputs = [
-    alsa-lib
     boost
     curl
     ffmpeg_7
-    libpulseaudio
     openssl
     qt6.qtbase
     qt6.qtmultimedia
     qt6.qtsvg
     sdl3
-  ];
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+    alsa-lib
+    libpulseaudio
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ moltenvk ];
 
   cmakeFlags = [
     # clang-scan-deps runs outside the cc wrapper and can't find the headers
@@ -83,17 +100,41 @@ clangStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "VITA3K_FORCE_SYSTEM_BOOST" true)
     (lib.cmakeBool "VITA3K_USE_SYSTEM_FFMPEG" true)
     (lib.cmakeBool "VITA3K_USE_SYSTEM_SDL" true)
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "VITA3K_USE_SYSTEM_MOLTENVK" true)
+    # macdeployqt would copy Qt into the bundle, and the linker already signs it
+    (lib.cmakeBool "CODESIGN_EXECUTABLE" false)
+    (lib.cmakeBool "MACDEPLOYQT_EXECUTABLE" false)
+    # the icon is built in postInstall
+    (lib.cmakeBool "ICONUTIL_EXECUTABLE" false)
+    (lib.cmakeBool "SIPS_EXECUTABLE" false)
+    (lib.cmakeFeature "MACOSX_BUNDLE_ICON_FILE" "Vita3K")
   ];
 
   postInstall = ''
     # headers, static libraries and CMake files of the bundled dependencies
     rm -r $out/include $out/lib $out/share/cmake
-    # the command of the AppImage-based package
+  ''
+  # upstream's CMake only installs on Linux; on macOS the bundle stays in the build directory
+  + lib.optionalString clangStdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r bin/Vita3K.app $out/Applications
+    # so wrapQtAppsHook doesn't take the library for a program
+    chmod -x $out/Applications/Vita3K.app/Contents/Frameworks/libMoltenVK.dylib
+    for size in 16 32 128 256 512 1024; do
+      rsvg-convert -w $size -h $size ../vita3k/org.vita3k.vita3k.svg -o icon_$size.png
+    done
+    png2icns $out/Applications/Vita3K.app/Contents/Resources/Vita3K.icns icon_*.png
+    makeWrapper $out/Applications/Vita3K.app/Contents/MacOS/Vita3K $out/bin/Vita3K
+  ''
+  # the command of the AppImage-based package; macOS file systems ignore case
+  + lib.optionalString clangStdenv.hostPlatform.isLinux ''
     ln -s Vita3K $out/bin/vita3k
   '';
 
   # libvulkan.so.1 is loaded with dlopen
-  qtWrapperArgs = [
+  qtWrapperArgs = lib.optionals clangStdenv.hostPlatform.isLinux [
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
@@ -123,6 +164,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ ekisu ];
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
diff --git a/pkgs/by-name/vi/vita3k/use-system-moltenvk.patch b/pkgs/by-name/vi/vita3k/use-system-moltenvk.patch
new file mode 100644
index 000000000000..929766a68627
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/use-system-moltenvk.patch
@@ -0,0 +1,75 @@
+From acf51c32164704dbb72f79eed513adf76066408a Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 17:38:12 -0300
+Subject: [PATCH 4/5] cmake: Allow using the system MoltenVK
+
+---
+ CMakeLists.txt          |  8 ++++++++
+ external/CMakeLists.txt | 31 +++++++++++++++++++------------
+ 2 files changed, 27 insertions(+), 12 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 65abe4a4..6a82629c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -147,6 +147,14 @@ endif()
+ 
+ option(VITA3K_USE_SYSTEM_FFMPEG "Use the FFmpeg version in the system instead of downloading the prebuilt one" OFF)
+ 
++############################
++######### MoltenVK #########
++############################
++
++if(APPLE)
++	option(VITA3K_USE_SYSTEM_MOLTENVK "Use the MoltenVK version in the system instead of downloading the prebuilt one" OFF)
++endif()
++
+ if(WIN32)
+ 	add_compile_definitions("_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS" "_CRT_SECURE_NO_WARNINGS" "NOMINMAX")
+ endif()
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index e0ab3289..3ac592cb 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -228,19 +228,26 @@ target_include_directories(CLI11 INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/cli11")
+ add_library(vulkan INTERFACE)
+ target_include_directories(vulkan INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/VulkanMemoryAllocator-Hpp/Vulkan-Headers/include")
+ if(APPLE)
+-	if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar")
+-		message(STATUS "Downloading MoltenVK...")
+-		file(DOWNLOAD https://github.com/KhronosGroup/MoltenVK/releases/download/v1.4.1/MoltenVK-macos.tar
+-			"${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar"
+-			SHOW_PROGRESS
+-			EXPECTED_HASH SHA256=5ea0c259df7ded9a275444820f09cced54d6e5a7c7a31d262de62a5cdb7e15cf)
+-	endif()
+-	if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK")
+-		execute_process(COMMAND tar xf "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar" --strip-components=1 MoltenVK/MoltenVK 
+-			WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/external")
++	if(VITA3K_USE_SYSTEM_MOLTENVK)
++		find_path(MOLTENVK_INCLUDE_DIR MoltenVK/mvk_vulkan.h REQUIRED)
++		find_library(MOLTENVK_LIBRARY MoltenVK REQUIRED)
++		target_include_directories(vulkan INTERFACE "${MOLTENVK_INCLUDE_DIR}")
++		set(MOLTENVK_DYLIB "${MOLTENVK_LIBRARY}" PARENT_SCOPE)
++	else()
++		if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar")
++			message(STATUS "Downloading MoltenVK...")
++			file(DOWNLOAD https://github.com/KhronosGroup/MoltenVK/releases/download/v1.4.1/MoltenVK-macos.tar
++				"${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar"
++				SHOW_PROGRESS
++				EXPECTED_HASH SHA256=5ea0c259df7ded9a275444820f09cced54d6e5a7c7a31d262de62a5cdb7e15cf)
++		endif()
++		if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/MoltenVK")
++			execute_process(COMMAND tar xf "${CMAKE_BINARY_DIR}/external/MoltenVK-macos.tar" --strip-components=1 MoltenVK/MoltenVK 
++				WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/external")
++		endif()
++		target_include_directories(vulkan INTERFACE "${CMAKE_BINARY_DIR}/external/MoltenVK/include")
++		set(MOLTENVK_DYLIB "${CMAKE_BINARY_DIR}/external/MoltenVK/dylib/macOS/libMoltenVK.dylib" PARENT_SCOPE)
+ 	endif()
+-	target_include_directories(vulkan INTERFACE "${CMAKE_BINARY_DIR}/external/MoltenVK/include")
+-	set(MOLTENVK_DYLIB "${CMAKE_BINARY_DIR}/external/MoltenVK/dylib/macOS/libMoltenVK.dylib" PARENT_SCOPE)
+ elseif(ANDROID AND NOT (CMAKE_BUILD_TYPE STREQUAL "Release"))
+ 	# add validation layer
+ 	if (NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../android/prebuilt/${ANDROID_ABI}/libVkLayer_khronos_validation.so")
+-- 
+2.56.0
+
