From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] np2kai: 0.86rev22-unstable-2026-02-08 -> 0.86rev22-unstable-2026-04-12
Date: Sat, 18 Apr 2026 12:49:09 +0000
Message-ID: <511148.patch.ccc8e89957c6@nixpkgs.nixlore.dev>
In-Reply-To: <511148@nixpkgs.nixlore.dev>
References: <511148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511148/commits/ccc8e89957c6a14c5197c0b37e3025952a4257f9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...t-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch |  33 -----
 pkgs/by-name/np/np2kai/1001-fixes.patch       | 127 ++++++++++++++++++
 ...l-x-fontmng.c-Fix-GlyphMetrics-calls.patch |  72 ----------
 ...ong-order-of-arguments-to-fgets-call.patch |  27 ----
 pkgs/by-name/np/np2kai/package.nix            |  21 ++-
 5 files changed, 135 insertions(+), 145 deletions(-)
 delete mode 100644 pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
 create mode 100644 pkgs/by-name/np/np2kai/1001-fixes.patch
 delete mode 100644 pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
 delete mode 100644 pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch

diff --git a/pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch b/pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
deleted file mode 100644
index 7762e0a27f48..000000000000
--- a/pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 3d23274eefcf9c494358662539c29eebd8996cbf Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 23 Feb 2026 17:00:24 +0100
-Subject: [PATCH 1/3] CMakeLists.txt: Fix CMAKE_CXX_FLAGS_{RELEASE,DEBUG} being
- lists of strings
-
-g++ /* ... */ -O2 -Wall -DNDEBUG;-Wno-implicit-function-declaration -Wno-incompatible-pointer-types /* ... */ -o CMakeFiles/sdlnp2kai_sdl2.dir/sound/fmgen/fmgen_file.cpp.o -c /build/source/sound/fmgen/fmgen_file.cpp
-ld: <glibc>/lib/Scrt1.o: in function `_start':
-(.text+0x1b): undefined reference to `main'
-collect2: error: ld returned 1 exit status
-bash: line 1: -Wno-implicit-function-declaration: command not found
----
- CMakeLists.txt | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 5a9884f..9c14d94 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -323,8 +323,8 @@ if(NOT CMAKE_BUILD_TYPE)
- endif()
- if(NOT EMSCRIPTEN)
- set(COMMON_C_CXX_FLAGS "-Wno-implicit-function-declaration -Wno-incompatible-pointer-types -Wno-incompatible-function-pointer-types -Wno-int-conversion -fno-sized-deallocation")
--set(CMAKE_CXX_FLAGS_DEBUG "-O0 -g -Wall -DDEBUG -DTRACE" ${COMMON_C_CXX_FLAGS})
--set(CMAKE_CXX_FLAGS_RELEASE "-O2 -Wall -DNDEBUG" ${COMMON_C_CXX_FLAGS})
-+set(CMAKE_CXX_FLAGS_DEBUG "-O0 -g -Wall -DDEBUG -DTRACE ${COMMON_C_CXX_FLAGS}")
-+set(CMAKE_CXX_FLAGS_RELEASE "-O2 -Wall -DNDEBUG ${COMMON_C_CXX_FLAGS}")
- set(CMAKE_CXX_FLAGS_MINSIZEREL "-Os -Wall")
- set(CMAKE_CXX_FLAGS_RELWITHDEBINFO "-Og -g -Wall -DNDEBUG")
- endif()
--- 
-2.52.0
-
diff --git a/pkgs/by-name/np/np2kai/1001-fixes.patch b/pkgs/by-name/np/np2kai/1001-fixes.patch
new file mode 100644
index 000000000000..62070abba6dd
--- /dev/null
+++ b/pkgs/by-name/np/np2kai/1001-fixes.patch
@@ -0,0 +1,127 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 106c3e9..20f1a5c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -619,6 +619,18 @@ if(NOT CMAKE_CROSSCOMPILING)
+ 	# temporaly glib-2.0 is static link
+ 	list(FILTER GTK2_LIBRARIES EXCLUDE REGEX ".*glib-2.0.so$")
+ 
++	# OpenSSL
++	if(NOT MSVC_VERSION)
++		if(CMAKE_HOST_APPLE)
++			IF(EXISTS "/usr/local/opt/openssl@1.1")
++				set(OPENSSL_ROOT_DIR "/usr/local/opt/openssl@1.1")
++				set(OPENSSL_LIBRARIES "/usr/local/opt/openssl@1.1/lib")
++			endif()
++		endif()
++		find_package(OpenSSL REQUIRED)
++		list(APPEND NP2kai_OpenSSL_definitions "SUPPORT_OPENSSL" "SUPPORT_DEBUGSS")
++	endif()
++
+ 	# cmd-f to toggle fullscreen mode
+ 	if(CMAKE_HOST_APPLE)
+ 		add_compile_definitions(CMD_F_FSTOGGLE)
+@@ -841,53 +853,53 @@ else()
+ 	if(BUILD_SDL AND (USE_SDL EQUAL 1))
+ 		add_library(NP2kai_SDL1_base INTERFACE)
+ 		target_sources(NP2kai_SDL1_base INTERFACE ${NP2kai_SDL_sources} ${NP2kai_Thread_sources} ${NP2kai_TickCount_sources} ${NP2kai_Network_sources})
+-		target_compile_definitions(NP2kai_SDL1_base INTERFACE ${NP2kai_SDL_definitions} "USE_SDL=1" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${libcdio_definitions} ${libusb_1_definitions})
++		target_compile_definitions(NP2kai_SDL1_base INTERFACE ${NP2kai_SDL_definitions} "USE_SDL=1" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${NP2kai_OpenSSL_definitions} ${libcdio_definitions} ${libusb_1_definitions})
+ 		target_include_directories(NP2kai_SDL1_base INTERFACE ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
+ 		if(MINGW OR MSYS OR CYGWIN)
+-	  	target_link_libraries(NP2kai_SDL1_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL::SDL SDL_ttf::SDL_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries} dxguid mad)
++	  	target_link_libraries(NP2kai_SDL1_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL::SDL SDL_ttf::SDL_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries} dxguid mad)
+ 		else()
+-	  	target_link_libraries(NP2kai_SDL1_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL::SDL SDL_ttf::SDL_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
++	  	target_link_libraries(NP2kai_SDL1_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL::SDL SDL_ttf::SDL_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
+ 		endif()
+ 	elseif(BUILD_SDL AND (USE_SDL EQUAL 2))
+ 		add_library(NP2kai_SDL2_base INTERFACE)
+ 		target_sources(NP2kai_SDL2_base INTERFACE ${NP2kai_SDL_sources} ${NP2kai_Thread_sources} ${NP2kai_TickCount_sources} ${NP2kai_Network_sources})
+-		target_compile_definitions(NP2kai_SDL2_base INTERFACE ${NP2kai_SDL_definitions} "USE_SDL=2" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${libcdio_definitions} ${libusb_1_definitions})
++		target_compile_definitions(NP2kai_SDL2_base INTERFACE ${NP2kai_SDL_definitions} "USE_SDL=2" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${NP2kai_OpenSSL_definitions} ${libcdio_definitions} ${libusb_1_definitions})
+ 		target_include_directories(NP2kai_SDL2_base INTERFACE ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
+ 		if(MINGW OR MSYS OR CYGWIN)
+-	  	target_link_libraries(NP2kai_SDL2_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL2::SDL2 SDL2_ttf::SDL2_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries} dxguid mad)
++	  	target_link_libraries(NP2kai_SDL2_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL2::SDL2 SDL2_ttf::SDL2_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries} dxguid mad)
+ 		else()
+-	  	target_link_libraries(NP2kai_SDL2_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL2::SDL2 SDL2_ttf::SDL2_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
++	  	target_link_libraries(NP2kai_SDL2_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL2::SDL2 SDL2_ttf::SDL2_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
+ 		endif()
+ 	elseif(BUILD_SDL AND (USE_SDL EQUAL 3))
+ 		add_library(NP2kai_SDL3_base INTERFACE)
+ 		target_sources(NP2kai_SDL3_base INTERFACE ${NP2kai_SDL_sources} ${NP2kai_Thread_sources} ${NP2kai_TickCount_sources} ${NP2kai_Network_sources})
+-		target_compile_definitions(NP2kai_SDL3_base INTERFACE ${NP2kai_SDL_definitions} "USE_SDL=3" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${libcdio_definitions} ${libusb_1_definitions})
++		target_compile_definitions(NP2kai_SDL3_base INTERFACE ${NP2kai_SDL_definitions} "USE_SDL=3" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${NP2kai_OpenSSL_definitions} ${libcdio_definitions} ${libusb_1_definitions})
+ 		target_include_directories(NP2kai_SDL3_base INTERFACE ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
+ 		if(MINGW OR MSYS OR CYGWIN)
+-	  	target_link_libraries(NP2kai_SDL3_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL3::SDL3 SDL3_ttf::SDL3_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries} dxguid mad)
++	  	target_link_libraries(NP2kai_SDL3_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL3::SDL3 SDL3_ttf::SDL3_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries} dxguid mad)
+ 		else()
+-	  	target_link_libraries(NP2kai_SDL3_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL3::SDL3 SDL3_ttf::SDL3_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
++	  	target_link_libraries(NP2kai_SDL3_base INTERFACE ${lib_math_libraries} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL3::SDL3 SDL3_ttf::SDL3_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
+ 		endif()
+ 	endif()
+ 
+ 	if(BUILD_X AND (USE_SDL EQUAL 1))
+ 		add_library(NP2kai_X_SDL1_base INTERFACE)
+ 		target_sources(NP2kai_X_SDL1_base INTERFACE ${NP2kai_X_sources} ${NP2kai_Thread_sources} ${NP2kai_TickCount_sources} ${NP2kai_Network_sources})
+-		target_compile_definitions(NP2kai_X_SDL1_base INTERFACE ${NP2kai_X_definitions} "USE_SDL=1" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${GTK2_DEFINITIONS} ${libcdio_definitions} ${libusb_1_definitions} "SYSRESPATH=\"resources\"")
+-		target_include_directories(NP2kai_X_SDL1_base INTERFACE ${NP2kai_X_include_dirs} ${lib_glib_include_dirs} ${lib_glibconfig_include_dirs} ${GTK2_INCLUDE_DIRS} ${X11_INCLUDE_DIRS} ${Freetype_INCLUDE_DIRS} ${Fontconfig_INCLUDE_DIRS} ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
+-		target_link_libraries(NP2kai_X_SDL1_base INTERFACE ${lib_math_libraries} ${lib_glib_libraries} ${GTK2_LIBRARIES} ${X11_LIBRARIES} ${Freetype_LIBRARIES} ${Fontconfig_LIBRARIES} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL::SDL SDL_ttf::SDL_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
++		target_compile_definitions(NP2kai_X_SDL1_base INTERFACE ${NP2kai_X_definitions} "USE_SDL=1" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${GTK2_DEFINITIONS} ${NP2kai_OpenSSL_definitions} ${libcdio_definitions} ${libusb_1_definitions} "SYSRESPATH=\"resources\"")
++		target_include_directories(NP2kai_X_SDL1_base INTERFACE ${NP2kai_X_include_dirs} ${lib_glib_include_dirs} ${lib_glibconfig_include_dirs} ${GTK2_INCLUDE_DIRS} ${X11_INCLUDE_DIRS} ${Freetype_INCLUDE_DIRS} ${Fontconfig_INCLUDE_DIRS} ${OPENSSL_INCLUDE_DIRS} ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
++		target_link_libraries(NP2kai_X_SDL1_base INTERFACE ${lib_math_libraries} ${lib_glib_libraries} ${GTK2_LIBRARIES} ${X11_LIBRARIES} ${Freetype_LIBRARIES} ${Fontconfig_LIBRARIES} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL::SDL SDL_ttf::SDL_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
+ 	elseif(BUILD_X AND (USE_SDL EQUAL 2))
+ 		add_library(NP2kai_X_SDL2_base INTERFACE)
+ 		target_sources(NP2kai_X_SDL2_base INTERFACE ${NP2kai_X_sources} ${NP2kai_Thread_sources} ${NP2kai_TickCount_sources} ${NP2kai_Network_sources})
+-		target_compile_definitions(NP2kai_X_SDL2_base INTERFACE ${NP2kai_X_definitions} "USE_SDL=2" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${GTK2_DEFINITIONS} ${libcdio_definitions} ${libusb_1_definitions} "SYSRESPATH=\"resources\"")
+-		target_include_directories(NP2kai_X_SDL2_base INTERFACE ${NP2kai_X_include_dirs} ${lib_glib_include_dirs} ${lib_glibconfig_include_dirs} ${GTK2_INCLUDE_DIRS} ${X11_INCLUDE_DIRS} ${Fontconfig_INCLUDE_DIRS} ${Freetype_INCLUDE_DIRS} ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
+-		target_link_libraries(NP2kai_X_SDL2_base INTERFACE ${lib_math_libraries} ${lib_glib_libraries} ${GTK2_LIBRARIES} ${X11_LIBRARIES} ${Fontconfig_LIBRARIES} ${Freetype_LIBRARIES} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL2::SDL2 SDL2_ttf::SDL2_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
++		target_compile_definitions(NP2kai_X_SDL2_base INTERFACE ${NP2kai_X_definitions} "USE_SDL=2" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${GTK2_DEFINITIONS} ${NP2kai_OpenSSL_definitions} ${libcdio_definitions} ${libusb_1_definitions} "SYSRESPATH=\"resources\"")
++		target_include_directories(NP2kai_X_SDL2_base INTERFACE ${NP2kai_X_include_dirs} ${lib_glib_include_dirs} ${lib_glibconfig_include_dirs} ${GTK2_INCLUDE_DIRS} ${X11_INCLUDE_DIRS} ${Fontconfig_INCLUDE_DIRS} ${OPENSSL_INCLUDE_DIRS} ${Freetype_INCLUDE_DIRS} ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
++		target_link_libraries(NP2kai_X_SDL2_base INTERFACE ${lib_math_libraries} ${lib_glib_libraries} ${GTK2_LIBRARIES} ${X11_LIBRARIES} ${Fontconfig_LIBRARIES} ${Freetype_LIBRARIES} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL2::SDL2 SDL2_ttf::SDL2_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
+ 	elseif(BUILD_X AND (USE_SDL EQUAL 3))
+ 		add_library(NP2kai_X_SDL3_base INTERFACE)
+ 		target_sources(NP2kai_X_SDL3_base INTERFACE ${NP2kai_X_sources} ${NP2kai_Thread_sources} ${NP2kai_TickCount_sources} ${NP2kai_Network_sources})
+-		target_compile_definitions(NP2kai_X_SDL3_base INTERFACE ${NP2kai_X_definitions} "USE_SDL=3" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${GTK2_DEFINITIONS} ${libcdio_definitions} ${libusb_1_definitions} "SYSRESPATH=\"resources\"")
+-		target_include_directories(NP2kai_X_SDL3_base INTERFACE ${NP2kai_X_include_dirs} ${lib_glib_include_dirs} ${lib_glibconfig_include_dirs} ${GTK2_INCLUDE_DIRS} ${X11_INCLUDE_DIRS} ${Fontconfig_INCLUDE_DIRS} ${Freetype_INCLUDE_DIRS} ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
+-		target_link_libraries(NP2kai_X_SDL3_base INTERFACE ${lib_math_libraries} ${lib_glib_libraries} ${GTK2_LIBRARIES} ${X11_LIBRARIES} ${Fontconfig_LIBRARIES} ${Freetype_LIBRARIES} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL3::SDL3 SDL3_ttf::SDL3_ttf ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
++		target_compile_definitions(NP2kai_X_SDL3_base INTERFACE ${NP2kai_X_definitions} "USE_SDL=3" "SUPPORT_SDL_AUDIO" ${lib_SDL_ttf_definitions} ${NP2kai_extra_definitions} ${NP2kai_LinkBreak_definitions} ${NP2kai_TickCount_definitions} ${NP2kai_Network_definitions} ${GTK2_DEFINITIONS} ${NP2kai_OpenSSL_definitions} ${libcdio_definitions} ${libusb_1_definitions} "SYSRESPATH=\"resources\"")
++		target_include_directories(NP2kai_X_SDL3_base INTERFACE ${NP2kai_X_include_dirs} ${lib_glib_include_dirs} ${lib_glibconfig_include_dirs} ${GTK2_INCLUDE_DIRS} ${X11_INCLUDE_DIRS} ${Fontconfig_INCLUDE_DIRS} ${Freetype_INCLUDE_DIRS} ${OPENSSL_INCLUDE_DIRS} ${LIBCDIO_INCLUDE_DIRS} ${LIBUSB_1_INCLUDE_DIRS} ${lib_vst3sdk_include_dirs})
++		target_link_libraries(NP2kai_X_SDL3_base INTERFACE ${lib_math_libraries} ${lib_glib_libraries} ${GTK2_LIBRARIES} ${X11_LIBRARIES} ${Fontconfig_LIBRARIES} ${Freetype_LIBRARIES} ${lib_vst3sdk_libraries} ${lib_Threads_libraries} SDL3::SDL3 SDL3_ttf::SDL3_ttf ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_dl_libraries})
+ 	endif()
+ 
+ 	if(MSVC_VERSION)
+@@ -908,10 +920,10 @@ else()
+ 		target_link_directories(NP2kai_Windows_base INTERFACE "${WDK_ROOT}\\Lib\\${WDK_VERSION}\\ucrt\\x64" "${WDK_ROOT}\\Lib\\${WDK_VERSION}\\um\\x64" "${WDK_ROOT}\\Lib\\${WDK_VERSION}\\km\\x64")
+ 		if(CMAKE_BUILD_TYPE STREQUAL "Debug")
+ #			target_link_libraries(NP2kai_Windows_base INTERFACE NP2kai_windows_932 NP2kai_windows_936 NP2kai_windows_950 NP2kai_windows_1252 shlwapi comctl32 atlsd libcmtd libucrtd libvcruntimed libcpmtd dxguid d3d9 ddraw dinput8 dsound ws2_32 ${lib_Threads_libraries} ${LIBUSB_1_LINK_LIBRARIES} ${lib_vst3sdk_libraries})
+-			target_link_libraries(NP2kai_Windows_base INTERFACE winmm shlwapi comctl32 atls libcmtd libucrtd libvcruntimed libcpmtd dxguid d3d9 ddraw dinput8 dsound ws2_32 ${lib_Threads_libraries} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_vst3sdk_libraries})
++			target_link_libraries(NP2kai_Windows_base INTERFACE winmm shlwapi comctl32 atls libcmtd libucrtd libvcruntimed libcpmtd dxguid d3d9 ddraw dinput8 dsound ws2_32 ${lib_Threads_libraries} ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_vst3sdk_libraries})
+ 		else()
+ #			target_link_libraries(NP2kai_Windows_base INTERFACE NP2kai_windows_932 NP2kai_windows_936 NP2kai_windows_950 NP2kai_windows_1252 shlwapi comctl32 atls libcmt libucrt libvcruntime libcpmt dxguid d3d9 ddraw dinput8 dsound ws2_32 ${lib_Threads_libraries} ${LIBUSB_1_LIBRARIES} ${lib_vst3sdk_libraries})
+-			target_link_libraries(NP2kai_Windows_base INTERFACE winmm shlwapi comctl32 atls libcmt libucrt libvcruntime libcpmt dxguid d3d9 ddraw dinput8 dsound ws2_32 ${lib_Threads_libraries} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_vst3sdk_libraries})
++			target_link_libraries(NP2kai_Windows_base INTERFACE winmm shlwapi comctl32 atls libcmt libucrt libvcruntime libcpmt dxguid d3d9 ddraw dinput8 dsound ws2_32 ${lib_Threads_libraries} ${OPENSSL_LIBRARIES} ${LIBCDIO_LINK_LIBRARIES} ${LIBUSB_1_LINK_LIBRARIES} ${lib_vst3sdk_libraries})
+ 		endif()
+ 	endif()
+ 
+diff --git a/sdl/fontmng.c b/sdl/fontmng.c
+index aa3fdde..6897c70 100644
+--- a/sdl/fontmng.c
++++ b/sdl/fontmng.c
+@@ -14,6 +14,14 @@
+ 
+ #if defined(SUPPORT_SDL_TTF)		/* use TTF */
+ 
++#if USE_SDL >= 3
++#include <SDL3_ttf/SDL_ttf.h>
++#elif USE_SDL == 2
++#include <SDL2_ttf/SDL_ttf.h>
++#elif USE_SDL == 1
++#include <SDL_ttf/SDL_ttf.h>
++#endif
++
+ #define FONTMNG_CACHE		64						/*!< Cache count */
+ 
+ /*! White */
diff --git a/pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch b/pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
deleted file mode 100644
index 0cb6c396a30f..000000000000
--- a/pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-From a6b3a5d71c9c31b690f8045ba2fd6d9c529da92c Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 23 Feb 2026 17:18:58 +0100
-Subject: [PATCH 2/3] {sdl,x}/fontmng.c: Fix GlyphMetrics calls
-
-/build/source/sdl/fontmng.c:503:58: error: passing argument 2 of 'TTF_GlyphMetrics' makes integer from pointer without a cast [-Wint-conversion]
-In file included from /build/source/sdl/fontmng.c:20:
-<SDL2_ttf>/include/SDL2/SDL_ttf.h:800:69: note: expected 'Uint16' {aka 'short unsigned int'} but argument is of type 'SDL_Surface *'
----
- sdl/fontmng.c | 8 ++++----
- x/fontmng.c   | 8 ++++----
- 2 files changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/sdl/fontmng.c b/sdl/fontmng.c
-index 487e563..27b7a47 100644
---- a/sdl/fontmng.c
-+++ b/sdl/fontmng.c
-@@ -498,9 +498,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		{
- #if !defined(_WINDOWS)
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- #endif
- 			for (y = 0; y < fdat->height; y++)
-@@ -532,9 +532,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		{
- #if !defined(_WINDOWS)
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- #endif
- 			for (y = 0; y < fdat->height; y++)
-diff --git a/x/fontmng.c b/x/fontmng.c
-index a284ba6..01ed817 100755
---- a/x/fontmng.c
-+++ b/x/fontmng.c
-@@ -484,9 +484,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		if (_this->fonttype & FDAT_ALIAS)
- 		{
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- 			for (y = 0; y < fdat->height; y++)
- 			{
-@@ -510,9 +510,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		else
- 		{
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- 			for (y = 0; y < fdat->height; y++)
- 			{
--- 
-2.52.0
-
diff --git a/pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch b/pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
deleted file mode 100644
index d7a06cccc55a..000000000000
--- a/pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 697fac371b414212526aae25e7c9774f167f4ef3 Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 23 Feb 2026 17:26:26 +0100
-Subject: [PATCH 3/3] sdl/np2.c: Fix wrong order of arguments to fgets call
-
-/build/source/sdl/np2.c:373:19: error: passing argument 2 of 'fgets' makes integer from pointer without a cast [-Wint-conversion]
-/build/source/sdl/np2.c:373:25: error: passing argument 3 of 'fgets' makes pointer from integer without a cast [-Wint-conversion]
----
- sdl/np2.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/sdl/np2.c b/sdl/np2.c
-index 6712ac1..002ee33 100755
---- a/sdl/np2.c
-+++ b/sdl/np2.c
-@@ -370,7 +370,7 @@ char np2_main_read_m3u(const char *file)
- #if defined(__LIBRETRO__)
-   while (filestream_gets(f, line, sizeof(line)) && np2_main_disk_images_count < sizeof(np2_main_disk_images_paths) / MAX_PATH)
- #else
--  while (fgets(f, line, sizeof(line)) && np2_main_disk_images_count < sizeof(np2_main_disk_images_paths) / MAX_PATH)
-+  while (fgets(f, sizeof(line), line) && np2_main_disk_images_count < sizeof(np2_main_disk_images_paths) / MAX_PATH)
- #endif
-   {
-     if (line[0] == '#')
--- 
-2.52.0
-
diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index 3245c09ad3fb..dba31d62afd6 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -9,6 +9,7 @@
   freetype,
   glib,
   gtk2,
+  libcdio,
   libusb1,
   libx11,
   openssl,
@@ -22,20 +23,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "np2kai";
-  version = "0.86rev22-unstable-2026-02-08";
+  version = "0.86rev22-unstable-2026-04-12";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "44c8a8c61640f2d5476af5224dbd88a36079f45d";
-    hash = "sha256-zLhUkUojsjMYN75jsPa3OHOdv79MmMVvwlvuYC6NZqA=";
+    rev = "5d47f3a04b0b8ea78f625eeec354ac132c80df06";
+    hash = "sha256-R21FCSkL1BbwlZsxpQKSxdYqD3+72m1SX+rXOI4TYKU=";
   };
 
   patches = [
-    # https://github.com/AZO234/NP2kai/pull/202
-    ./1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
-    ./1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
-    ./1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
+    ./1001-fixes.patch
   ];
 
   # - Don't require Git
@@ -74,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libcdio
     libusb1
     openssl
     SDL2
@@ -93,9 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.strings.cmakeBool "BUILD_I286" enable16Bit)
     (lib.strings.cmakeBool "BUILD_HAXM" false)
 
-    (lib.strings.cmakeBool "USE_SDL3" false) # WIP, doesn't really seem to build yet
-    (lib.strings.cmakeBool "USE_SDL2" true)
-    (lib.strings.cmakeBool "USE_SDL" true)
+    (lib.strings.cmakeFeature "USE_SDL" "2")
     (lib.strings.cmakeBool "USE_SDL_TTF" true)
     (lib.strings.cmakeBool "USE_X" enableX11)
     (lib.strings.cmakeBool "USE_HAXM" false)
@@ -104,8 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     NP2KAI_VERSION = finalAttrs.version;
     NP2KAI_HASH = builtins.substring 0 7 finalAttrs.src.rev;
-    # GCC 14 incompatibility
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
   };
 
   passthru.updateScript = unstableGitUpdater {
@@ -123,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AZO234/NP2kai";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ OPNA2608 ];
-    mainProgram = "${if enableX11 then "x" else "sdl"}np21kai";
+    mainProgram = "${if enableX11 then "x" else "sdl"}np21kai_sdl2";
     platforms = lib.platforms.x86;
   };
 })
