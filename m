From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] obs-studio: broke patches into actual patch files
Date: Tue, 10 Mar 2026 23:14:00 +0000
Message-ID: <498663.patch.176ebc260dca@nixpkgs.nixlore.dev>
In-Reply-To: <498663@nixpkgs.nixlore.dev>
References: <498663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498663/commits/176ebc260dca1ec417f899d5a7d34a3b91f28899
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/darwin-cmake-fixes.patch | 82 +++++++++++++++++++
 pkgs/applications/video/obs-studio/darwin.nix | 45 +---------
 2 files changed, 83 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/darwin-cmake-fixes.patch

diff --git a/pkgs/applications/video/obs-studio/darwin-cmake-fixes.patch b/pkgs/applications/video/obs-studio/darwin-cmake-fixes.patch
new file mode 100644
index 000000000000..d1221b8ea4a5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/darwin-cmake-fixes.patch
@@ -0,0 +1,82 @@
+diff --git a/frontend/CMakeLists.txt b/frontend/CMakeLists.txt
+index e1a0c64..97082b2 100644
+--- a/frontend/CMakeLists.txt
++++ b/frontend/CMakeLists.txt
+@@ -27,6 +27,8 @@ if(NOT TARGET OBS::bpm)
+ 
+ add_executable(obs-studio)
+ add_executable(OBS::studio ALIAS obs-studio)
++if(OS_MACOS)
++  target_link_options(obs-studio PRIVATE LINKER:-headerpad_max_install_names)
++endif()
+ 
+ target_link_libraries(
+   obs-studio
+@@ -86,7 +88,7 @@ foreach(graphics_library IN ITEMS opengl metal d3d11)
+     target_compile_definitions(
+       obs-studio
+       PRIVATE
+-        DL_${graphics_library_U}="$<$<IF:$<PLATFORM_ID:Windows>,TARGET_FILE_NAME,TARGET_SONAME_FILE_NAME>:OBS::libobs-${graphics_library}>"
++        DL_${graphics_library_U}="$<$<PLATFORM_ID:Darwin>:@executable_path/../Frameworks/$<TARGET_SONAME_FILE_NAME:OBS::libobs-${graphics_library}>>$<$<PLATFORM_ID:Windows>:$<TARGET_FILE_NAME:OBS::libobs-${graphics_library}>>$<$<AND:$<NOT:$<PLATFORM_ID:Windows>>,$<NOT:$<PLATFORM_ID:Darwin>>>:$<TARGET_SONAME_FILE_NAME:OBS::libobs-${graphics_library}>>"
+     )
+   else()
+     target_compile_definitions(obs-studio PRIVATE DL_${graphics_library_U}="")
+diff --git a/libobs-metal/CMakeLists.txt b/libobs-metal/CMakeLists.txt
+index c844044..404f731 100644
+--- a/libobs-metal/CMakeLists.txt
++++ b/libobs-metal/CMakeLists.txt
+@@ -41,6 +41,19 @@ target_sources(
+ 
+ target_link_libraries(libobs-metal PRIVATE OBS::libobs)
+ 
++target_compile_options(
++  libobs-metal
++  PRIVATE
++    "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-import-objc-header ${CMAKE_CURRENT_SOURCE_DIR}/libobs-metal-Bridging-Header.h>"
++    "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fmodules>"
++    "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fcxx-modules>"
++)
++
++set_target_properties(
++  libobs-metal
++  PROPERTIES
++    Swift_LANGUAGE_VERSION 5
++    Swift_MODULE_NAME libobs_metal
++)
++
+ target_enable_feature(libobs "Metal renderer")
+ 
+ set_property(SOURCE OBSMetalRenderer.swift APPEND PROPERTY COMPILE_FLAGS -emit-objc-header)
+diff --git a/plugins/mac-avcapture/CMakeLists.txt b/plugins/mac-avcapture/CMakeLists.txt
+index 87e30fa..0ea7784 100644
+--- a/plugins/mac-avcapture/CMakeLists.txt
++++ b/plugins/mac-avcapture/CMakeLists.txt
+@@ -5,6 +5,7 @@ add_library(OBS::avcapture-legacy ALIAS mac-avcapture-legacy)
+ 
+ target_sources(mac-avcapture-legacy PRIVATE legacy/av-capture.mm legacy/left-right.hpp legacy/scope-guard.hpp)
+ target_include_directories(mac-avcapture-legacy PRIVATE legacy)
++target_compile_options(mac-avcapture-legacy PRIVATE -fobjc-arc)
+ 
+ target_link_libraries(
+   mac-avcapture-legacy
+@@ -40,6 +41,7 @@ target_sources(
+ )
+ 
+ target_link_libraries(mac-avcapture PRIVATE OBS::libobs)
++target_compile_options(mac-avcapture PRIVATE -fobjc-arc -fmodules)
+ 
+ set_target_properties_obs(
+   mac-avcapture
+diff --git a/plugins/obs-ffmpeg/ffmpeg-mux/CMakeLists.txt b/plugins/obs-ffmpeg/ffmpeg-mux/CMakeLists.txt
+index 9ab14d5..f118e27 100644
+--- a/plugins/obs-ffmpeg/ffmpeg-mux/CMakeLists.txt
++++ b/plugins/obs-ffmpeg/ffmpeg-mux/CMakeLists.txt
+@@ -6,6 +6,9 @@ find_package(FFmpeg REQUIRED COMPONENTS avcodec avutil avformat)
+ 
+ add_executable(obs-ffmpeg-mux)
+ add_executable(OBS::ffmpeg-mux ALIAS obs-ffmpeg-mux)
++if(OS_MACOS)
++  target_link_options(obs-ffmpeg-mux PRIVATE LINKER:-headerpad_max_install_names)
++endif()
+ 
+ target_sources(obs-ffmpeg-mux PRIVATE ffmpeg-mux.c ffmpeg-mux.h)
diff --git a/pkgs/applications/video/obs-studio/darwin.nix b/pkgs/applications/video/obs-studio/darwin.nix
index 9265c4d31370..29dd18355c38 100644
--- a/pkgs/applications/video/obs-studio/darwin.nix
+++ b/pkgs/applications/video/obs-studio/darwin.nix
@@ -38,6 +38,7 @@ in
   inherit cef;
 
   patches = [
+    ./darwin-cmake-fixes.patch
     ./darwin-source-fixes.patch
   ];
 
@@ -73,50 +74,6 @@ in
                   --replace-fail 'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL})' \
                              'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL} LANGUAGES C CXX OBJC OBJCXX Swift)'
 
-                substituteInPlace frontend/CMakeLists.txt \
-                  --replace-fail 'add_executable(OBS::studio ALIAS obs-studio)' 'add_executable(OBS::studio ALIAS obs-studio)
-
-        target_link_options(obs-studio PRIVATE LINKER:-headerpad_max_install_names)'
-
-                substituteInPlace frontend/CMakeLists.txt \
-                  --replace-fail '        DL_''${graphics_library_U}="$<$<IF:$<PLATFORM_ID:Windows>,TARGET_FILE_NAME,TARGET_SONAME_FILE_NAME>:OBS::libobs-''${graphics_library}>"
-    ' '        DL_''${graphics_library_U}="$<$<PLATFORM_ID:Darwin>:@executable_path/../Frameworks/$<TARGET_SONAME_FILE_NAME:OBS::libobs-''${graphics_library}>>$<$<PLATFORM_ID:Windows>:$<TARGET_FILE_NAME:OBS::libobs-''${graphics_library}>>$<$<AND:$<NOT:$<PLATFORM_ID:Windows>>,$<NOT:$<PLATFORM_ID:Darwin>>>:$<TARGET_SONAME_FILE_NAME:OBS::libobs-''${graphics_library}>>"
-    '
-
-                substituteInPlace plugins/obs-ffmpeg/ffmpeg-mux/CMakeLists.txt \
-                  --replace-fail 'add_executable(OBS::ffmpeg-mux ALIAS obs-ffmpeg-mux)' 'add_executable(OBS::ffmpeg-mux ALIAS obs-ffmpeg-mux)
-
-        target_link_options(obs-ffmpeg-mux PRIVATE LINKER:-headerpad_max_install_names)'
-
-                substituteInPlace libobs-metal/CMakeLists.txt \
-                  --replace-fail 'target_link_libraries(libobs-metal PRIVATE OBS::libobs)' 'target_link_libraries(libobs-metal PRIVATE OBS::libobs)
-
-            target_compile_options(
-              libobs-metal
-              PRIVATE
-                "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-import-objc-header ''${CMAKE_CURRENT_SOURCE_DIR}/libobs-metal-Bridging-Header.h>"
-                "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fmodules>"
-                "$<$<COMPILE_LANGUAGE:Swift>:SHELL:-Xcc -fcxx-modules>"
-            )
-
-            set_target_properties(
-              libobs-metal
-              PROPERTIES
-                Swift_LANGUAGE_VERSION 5
-                Swift_MODULE_NAME libobs_metal
-            )'
-
-                # Upstream relies on Xcode target attributes to turn on Objective-C ARC and
-                # modules for the macOS capture plugins. With Ninja we need real compiler
-                # flags or @import-based sources fail to compile.
-                substituteInPlace plugins/mac-avcapture/CMakeLists.txt \
-                  --replace-fail 'target_include_directories(mac-avcapture-legacy PRIVATE legacy)' 'target_include_directories(mac-avcapture-legacy PRIVATE legacy)
-
-            target_compile_options(mac-avcapture-legacy PRIVATE -fobjc-arc)' \
-                  --replace-fail 'target_link_libraries(mac-avcapture PRIVATE OBS::libobs)' 'target_link_libraries(mac-avcapture PRIVATE OBS::libobs)
-
-            target_compile_options(mac-avcapture PRIVATE -fobjc-arc -fmodules)'
-
                 substituteInPlace cmake/macos/helpers.cmake \
                   --replace-fail '        COMMAND /bin/ln -fs obs-frontend-api.dylib libobs-frontend-api.1.dylib' '        COMMAND "''${CMAKE_COMMAND}" -E true' \
                   --replace-fail '        WORKING_DIRECTORY "$<TARGET_BUNDLE_CONTENT_DIR:''${target}>/Frameworks"' "" \
