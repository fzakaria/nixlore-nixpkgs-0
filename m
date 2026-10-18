From: "Dan Paulat" <dpaulat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercell-wx: 0.6.1 -> 0.6.2
Date: Sun, 18 Oct 2026 02:37:45 +0000
Message-ID: <575467.patch.c2ae2f9744ce@nixpkgs.nixlore.dev>
In-Reply-To: <575467@nixpkgs.nixlore.dev>
References: <575467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575467/commits/c2ae2f9744ced90bf98693b9c1b7312e480a7203
X-GitHub-Login: dpaulat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dpaulat/supercell-wx/releases#release-v0.6.2-release
---
 pkgs/by-name/su/supercell-wx/package.nix      | 21 ++--
 .../patches/boost-1.89-compat.patch           | 12 ---
 .../patches/explicit-link-aws-crt.patch       | 12 ---
 .../patches/fix-cmake-install.patch           | 62 ++++++++++--
 .../su/supercell-wx/patches/libtiff-cxx.patch | 14 +--
 .../supercell-wx/patches/memcpy-cstring.patch | 12 ---
 .../patches/skip-git-versioning.patch         | 99 -------------------
 .../patches/use-find-package.patch            | 43 --------
 8 files changed, 68 insertions(+), 207 deletions(-)
 delete mode 100644 pkgs/by-name/su/supercell-wx/patches/boost-1.89-compat.patch
 delete mode 100644 pkgs/by-name/su/supercell-wx/patches/explicit-link-aws-crt.patch
 delete mode 100644 pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch
 delete mode 100644 pkgs/by-name/su/supercell-wx/patches/skip-git-versioning.patch

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index e54c68693016..96461b3b4748 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -65,34 +65,26 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "supercell-wx";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "dpaulat";
     repo = "supercell-wx";
     tag = "v${finalAttrs.version}-release";
     fetchSubmodules = true;
-    hash = "sha256-wvtLu5K0bz0X7WzUCUH4/vAYtJsHJ2UOv5Q06uMMlyw=";
+    hash = "sha256-SB24gcGuzuw1ISPRuI0dp7wRDsa79bJq2zxirEmXBi4=";
   };
 
   patches = [
     # These are for Nix compatibility {{{
     ./patches/use-find-package.patch # Replace some vendored dependencies with Nix provided versions
-    (replaceVars ./patches/skip-git-versioning.patch {
-      # Skip tagging build with git version, and substitute it with the src revision (still uses current year timestamp)
-      rev = finalAttrs.src.rev;
-    })
+
     # Prevents using some Qt scripts that seemed to break the install step. Fixes missing link to some targets.
     ./patches/fix-cmake-install.patch
+
     # libtiff with C++ support is required
     ./patches/libtiff-cxx.patch
     # }}}
-
-    # These may be or already are submitted upstream {{{
-    ./patches/explicit-link-aws-crt.patch # fix missing symbols from aws-crt-cpp
-    # }}}
-    ./patches/boost-1.89-compat.patch
-    ./patches/memcpy-cstring.patch
   ];
 
   # This also may be submitted upstream to maplibre-native-qt, which is currently vendored
@@ -114,8 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
-    # v0.6.1 Release Date
-    (lib.cmakeFeature "SCWX_RELEASE_DATE" "2026-07-18")
+    # v0.6.2 Release Date
+    (lib.cmakeFeature "SCWX_RELEASE_DATE" "2026-10-17")
+    (lib.cmakeFeature "SCWX_COMMIT_STRING" "65e67897924510d47e6288ad297e46c3aaf87056")
 
     # CMake Error at external/aws-sdk-cpp/crt/aws-crt-cpp/cmake/EnforceSubmoduleVersions.cmake:18 (message):
     # ENFORCE_SUBMODULE_VERSIONS is ON but Git was not found.
diff --git a/pkgs/by-name/su/supercell-wx/patches/boost-1.89-compat.patch b/pkgs/by-name/su/supercell-wx/patches/boost-1.89-compat.patch
deleted file mode 100644
index 69f094d249ff..000000000000
--- a/pkgs/by-name/su/supercell-wx/patches/boost-1.89-compat.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/wxdata/source/scwx/provider/nws_level3_behavior.cpp b/wxdata/source/scwx/provider/nws_level3_behavior.cpp
-index 378c98d4..f95b6d80 100644
---- a/wxdata/source/scwx/provider/nws_level3_behavior.cpp
-+++ b/wxdata/source/scwx/provider/nws_level3_behavior.cpp
-@@ -12,6 +12,7 @@
- 
- #include <boost/algorithm/string/case_conv.hpp>
- #include <boost/unordered/unordered_flat_map.hpp>
-+#include <boost/url/parse.hpp>
- #include <boost/url/url.hpp>
- #include <cpr/cpr.h>
- #include <range/v3/range/conversion.hpp>
diff --git a/pkgs/by-name/su/supercell-wx/patches/explicit-link-aws-crt.patch b/pkgs/by-name/su/supercell-wx/patches/explicit-link-aws-crt.patch
deleted file mode 100644
index 2962d61db577..000000000000
--- a/pkgs/by-name/su/supercell-wx/patches/explicit-link-aws-crt.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/wxdata/wxdata.cmake b/wxdata/wxdata.cmake
-index 0624971d..1df079de 100644
---- a/wxdata/wxdata.cmake
-+++ b/wxdata/wxdata.cmake
-@@ -363,6 +363,7 @@ endif()
- 
- target_link_libraries(wxdata PUBLIC aws-cpp-sdk-core
-                                     aws-cpp-sdk-s3
-+                                    aws-crt-cpp
-                                     cpr::cpr
-                                     LibXml2::LibXml2
-                                     libzip::zip
diff --git a/pkgs/by-name/su/supercell-wx/patches/fix-cmake-install.patch b/pkgs/by-name/su/supercell-wx/patches/fix-cmake-install.patch
index 2b6c288e6a85..2727280c5608 100644
--- a/pkgs/by-name/su/supercell-wx/patches/fix-cmake-install.patch
+++ b/pkgs/by-name/su/supercell-wx/patches/fix-cmake-install.patch
@@ -1,8 +1,8 @@
 diff --git a/scwx-qt/scwx-qt.cmake b/scwx-qt/scwx-qt.cmake
-index ed40e428..8743b2ab 100644
+index f5230429..f5961df3 100644
 --- a/scwx-qt/scwx-qt.cmake
 +++ b/scwx-qt/scwx-qt.cmake
-@@ -859,6 +859,7 @@ target_link_libraries(scwx-qt PUBLIC Qt${QT_VERSION_MAJOR}::Widgets
+@@ -892,6 +892,7 @@ target_link_libraries(scwx-qt PUBLIC Qt${QT_VERSION_MAJOR}::Widgets
                                       Boost::timer
                                       Boost::atomic
                                       QMapLibre::Core
@@ -10,7 +10,7 @@ index ed40e428..8743b2ab 100644
                                       OpenGL::GLU
                                       $<$<CXX_COMPILER_ID:MSVC>:opengl32>
                                       $<$<CXX_COMPILER_ID:MSVC>:SetupAPI>
-@@ -891,18 +892,7 @@ if (WIN32)
+@@ -931,29 +932,7 @@ if (WIN32)
                         COMMENT "Running windeployqt for supercell-wx...")
  endif()
  
@@ -20,30 +20,76 @@ index ed40e428..8743b2ab 100644
 -    set_target_properties(supercell-wx PROPERTIES INSTALL_RPATH "\$ORIGIN/../lib")
 -endif()
 -
- install(TARGETS supercell-wx
--                MLNQtCore # QMapLibre::Core
+-# install(TARGETS RUNTIME_DEPENDENCIES) is rejected when CMAKE_CROSSCOMPILING.
+-# Qt's Windows ARM64 toolchain sets that on x64 hosts; copy imported runtime
+-# DLLs instead. windeployqt still deploys Qt.
+-if (NOT CMAKE_CROSSCOMPILING)
+-    set(_scwx_runtime_dependencies
 -        RUNTIME_DEPENDENCIES
 -          PRE_EXCLUDE_REGEXES "api-ms-" "ext-ms-" "qt6"
 -          POST_EXCLUDE_REGEXES ".*system32/.*\\.dll"
 -                               "^(/usr)?/lib/.*\\.so(\\..*)?"
+-    )
+-else()
+-    set(_scwx_runtime_dependencies)
+-endif()
+-
+ install(TARGETS supercell-wx
+-                MLNQtCore # QMapLibre::Core
+-        ${_scwx_runtime_dependencies}
          RUNTIME
            COMPONENT supercell-wx
          BUNDLE
-@@ -917,24 +907,6 @@ install(TARGETS supercell-wx
+@@ -968,59 +947,6 @@ install(TARGETS supercell-wx
            COMPONENT supercell-wx
            OPTIONAL)
  
+-if (WIN32 AND CMAKE_CROSSCOMPILING)
+-    # TARGET_RUNTIME_DLLS only lists direct link dependencies. Transitive
+-    # runtime DLLs (e.g. iconv-2.dll via fontconfig) are staged next to the
+-    # executable by conanfile.py generate() but are omitted from install
+-    # without RUNTIME_DEPENDENCIES (unsupported when cross-compiling).
+-    install(CODE "
+-        set(_scwx_runtime_dlls
+-            \"$<TARGET_RUNTIME_DLLS:supercell-wx>\"
+-            \"$<TARGET_RUNTIME_DLLS:MLNQtCore>\")
+-        file(GLOB _scwx_staged_dlls \"$<TARGET_FILE_DIR:supercell-wx>/*.dll\")
+-        list(APPEND _scwx_runtime_dlls \${_scwx_staged_dlls})
+-        list(REMOVE_DUPLICATES _scwx_runtime_dlls)
+-        foreach(_scwx_dll IN LISTS _scwx_runtime_dlls)
+-            if(_scwx_dll STREQUAL \"\")
+-                continue()
+-            endif()
+-            get_filename_component(_scwx_dll_name \"\${_scwx_dll}\" NAME)
+-            if(_scwx_dll_name MATCHES \"^[Qq]t6\" OR
+-               _scwx_dll_name MATCHES \"^(api-ms-|ext-ms-)\")
+-                continue()
+-            endif()
+-            file(INSTALL DESTINATION \"\${CMAKE_INSTALL_PREFIX}/bin\"
+-                 TYPE SHARED_LIBRARY
+-                 FILES \"\${_scwx_dll}\")
+-        endforeach()
+-        " COMPONENT supercell-wx)
+-endif()
+-
+-scwx_windeployqt_qtpaths_options(SCWX_DEPLOY_TOOL_OPTIONS)
+-
 -# NO_TRANSLATIONS is needed for Qt 6.5.0 (will be fixed in 6.5.1)
 -# https://bugreports.qt.io/browse/QTBUG-112204
+-# NO_COMPILER_RUNTIME: VC++ redistributable is installed by the NSIS bootstrapper
 -qt_generate_deploy_app_script(TARGET MLNQtCore # QMapLibre::Core
 -                              OUTPUT_SCRIPT deploy_script_qmaplibre_core
 -                              NO_TRANSLATIONS
--                              NO_UNSUPPORTED_PLATFORM_ERROR)
+-                              NO_COMPILER_RUNTIME
+-                              NO_UNSUPPORTED_PLATFORM_ERROR
+-                              DEPLOY_TOOL_OPTIONS ${SCWX_DEPLOY_TOOL_OPTIONS})
 -
 -qt_generate_deploy_app_script(TARGET supercell-wx
 -                              OUTPUT_SCRIPT deploy_script_scwx
 -                              NO_TRANSLATIONS
--                              NO_UNSUPPORTED_PLATFORM_ERROR)
+-                              NO_COMPILER_RUNTIME
+-                              NO_UNSUPPORTED_PLATFORM_ERROR
+-                              DEPLOY_TOOL_OPTIONS ${SCWX_DEPLOY_TOOL_OPTIONS})
 -
 -install(SCRIPT ${deploy_script_qmaplibre_core}
 -        COMPONENT supercell-wx)
diff --git a/pkgs/by-name/su/supercell-wx/patches/libtiff-cxx.patch b/pkgs/by-name/su/supercell-wx/patches/libtiff-cxx.patch
index 381f8dd5024b..0baf7cb83059 100644
--- a/pkgs/by-name/su/supercell-wx/patches/libtiff-cxx.patch
+++ b/pkgs/by-name/su/supercell-wx/patches/libtiff-cxx.patch
@@ -1,20 +1,20 @@
 diff --git a/scwx-qt/scwx-qt.cmake b/scwx-qt/scwx-qt.cmake
-index 8743b2ab..afa7c407 100644
+index f5961df3..c5d44dc5 100644
 --- a/scwx-qt/scwx-qt.cmake
 +++ b/scwx-qt/scwx-qt.cmake
-@@ -23,7 +23,7 @@ find_package(OpenGL REQUIRED)
- find_package(PNG)
+@@ -28,7 +28,7 @@ find_package(OpenGL REQUIRED)
+ find_package(PNG REQUIRED)
  find_package(Python COMPONENTS Interpreter)
- find_package(SQLite3)
--find_package(TIFF)
+ find_package(SQLite3 REQUIRED)
+-find_package(TIFF REQUIRED)
 +find_package(Tiff CONFIG REQUIRED)
  
  find_package(QT NAMES Qt6
               COMPONENTS Gui
-@@ -875,7 +875,7 @@ target_link_libraries(scwx-qt PUBLIC Qt${QT_VERSION_MAJOR}::Widgets
+@@ -908,7 +908,7 @@ target_link_libraries(scwx-qt PUBLIC Qt${QT_VERSION_MAJOR}::Widgets
+                                      qt6ct-common
                                       qt6ct-widgets
                                       SQLite::SQLite3
-                                      PNG::PNG
 -                                     TIFF::TIFF
 +                                     TIFF::tiffxx
                                       wxdata)
diff --git a/pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch b/pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch
deleted file mode 100644
index 1804e36f115f..000000000000
--- a/pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/wxdata/source/scwx/zip/zip_stream_writer.cpp b/wxdata/source/scwx/zip/zip_stream_writer.cpp
-index 3822ea20..a455f63b 100644
---- a/wxdata/source/scwx/zip/zip_stream_writer.cpp
-+++ b/wxdata/source/scwx/zip/zip_stream_writer.cpp
-@@ -2,6 +2,7 @@
- #include <scwx/util/logger.hpp>
- 
- #include <cstdlib>
-+#include <cstring>
- #include <fstream>
- 
- #include <zip.h>
diff --git a/pkgs/by-name/su/supercell-wx/patches/skip-git-versioning.patch b/pkgs/by-name/su/supercell-wx/patches/skip-git-versioning.patch
deleted file mode 100644
index 8747ed2713bd..000000000000
--- a/pkgs/by-name/su/supercell-wx/patches/skip-git-versioning.patch
+++ /dev/null
@@ -1,99 +0,0 @@
-diff --git a/scwx-qt/scwx-qt.cmake b/scwx-qt/scwx-qt.cmake
-index ed40e428..5d5676ad 100644
---- a/scwx-qt/scwx-qt.cmake
-+++ b/scwx-qt/scwx-qt.cmake
-@@ -642,6 +642,12 @@ else()
-     set(SCWX_BUILD_NUM 0)
- endif()
- 
-+if (NOT SCWX_RELEASE_DATE)
-+    message(FATAL_ERROR
-+            "SCWX_RELEASE_DATE must be set to YYYY-MM-DD "
-+            "(e.g. -DSCWX_RELEASE_DATE=2026-07-18)")
-+endif()
-+
- if (WIN32)
-     add_custom_command(OUTPUT  ${VERSIONS_HEADER}
-                                ${RESOURCE_OUTPUT}
-@@ -655,6 +661,7 @@ if (WIN32)
-                                -i ${VERSIONS_INPUT}
-                                -o ${VERSIONS_HEADER}
-                                -b ${SCWX_BUILD_NUM}
-+                               --release-date ${SCWX_RELEASE_DATE}
-                                --input-resource ${RESOURCE_INPUT}
-                                --output-resource ${RESOURCE_OUTPUT}
-                                --input-metainfo ${METAINFO_INPUT}
-@@ -671,6 +678,7 @@ else()
-                                -i ${VERSIONS_INPUT}
-                                -o ${VERSIONS_HEADER}
-                                -b ${SCWX_BUILD_NUM}
-+                               --release-date ${SCWX_RELEASE_DATE}
-                                --input-metainfo ${METAINFO_INPUT}
-                                --output-metainfo ${METAINFO_OUTPUT})
- endif()
-diff --git a/scwx-qt/tools/generate_versions.py b/scwx-qt/tools/generate_versions.py
-index 61b7cc1f..32ec482e 100644
---- a/scwx-qt/tools/generate_versions.py
-+++ b/scwx-qt/tools/generate_versions.py
-@@ -1,6 +1,5 @@
- import argparse
- import datetime
--import git
- import json
- import os
- import pathlib
-@@ -64,6 +63,13 @@ kKeys_ = [Keys.BuildNumber,
-           Keys.VersionCommas,
-           Keys.VersionString]
- 
-+def ParseReleaseDate(value: str) -> str:
-+    try:
-+        return datetime.date.fromisoformat(value).strftime("%Y-%m-%d")
-+    except ValueError as ex:
-+        raise argparse.ArgumentTypeError(
-+            f"invalid release date '{value}'; expected YYYY-MM-DD") from ex
-+
- def ParseArguments():
-     parser = argparse.ArgumentParser(description='Generate versions')
-     parser.add_argument("-c", "--cache",
-@@ -126,6 +132,12 @@ def ParseArguments():
-                         dest     = "version_",
-                         type     = str,
-                         required = True)
-+    parser.add_argument("--release-date",
-+                        metavar  = "YYYY-MM-DD",
-+                        help     = "release date (YYYY-MM-DD)",
-+                        dest     = "releaseDate_",
-+                        type     = ParseReleaseDate,
-+                        required = True)
-     return parser.parse_args()
- 
- def CollectVersionInfo(args):
-@@ -133,24 +145,12 @@ def CollectVersionInfo(args):
- 
-     versionInfo = VersionInfo()
- 
--    repo = git.Repo(args.gitRepo_, search_parent_directories = True)
--
--    commitString = str(repo.head.commit)[:10]
--    releaseDate  = datetime.datetime.fromtimestamp(
--        repo.head.commit.committed_date, tz=datetime.timezone.utc).strftime("%Y-%m-%d")
--
--    if not repo.is_dirty(submodules = False):
--        copyrightYear = datetime.datetime.fromtimestamp(repo.head.commit.committed_date).year
--    else:
--        commitString  = commitString + "+dirty"
--        copyrightYear = datetime.date.today().year
--
-     resourceDir = str(args.gitRepo_).replace("\\", "\\\\")
- 
-     versionInfo.buildNumber_   = args.buildNumber_
--    versionInfo.commitString_  = commitString
--    versionInfo.copyrightYear_ = copyrightYear
--    versionInfo.releaseDate_   = releaseDate
-+    versionInfo.commitString_  = "@rev@"
-+    versionInfo.copyrightYear_ = datetime.date.fromisoformat(args.releaseDate_).year
-+    versionInfo.releaseDate_   = args.releaseDate_
-     versionInfo.resourceDir_   = resourceDir
-     versionInfo.versionString_ = args.version_
- 
diff --git a/pkgs/by-name/su/supercell-wx/patches/use-find-package.patch b/pkgs/by-name/su/supercell-wx/patches/use-find-package.patch
index d6b062cc4118..c8d96b09c26b 100644
--- a/pkgs/by-name/su/supercell-wx/patches/use-find-package.patch
+++ b/pkgs/by-name/su/supercell-wx/patches/use-find-package.patch
@@ -21,46 +21,3 @@ index 570af425..f2e7b2c8 100644
  
 -set(STB_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/stb PARENT_SCOPE)
 +# Nix: set STB_INCLUDE_DIR in cmake flags
-diff --git a/scwx-qt/scwx-qt.cmake b/scwx-qt/scwx-qt.cmake
-index f73d70da..ed40e428 100644
---- a/scwx-qt/scwx-qt.cmake
-+++ b/scwx-qt/scwx-qt.cmake
-@@ -13,13 +13,14 @@ set(CMAKE_CXX_STANDARD_REQUIRED ON)
- 
- OPTION(SCWX_DISABLE_CONSOLE "Disables the Windows console in release mode" ON)
- 
--find_package(Boost)
-+find_package(Boost REQUIRED COMPONENTS json timer atomic program_options)
- find_package(Fontconfig)
--find_package(geographiclib)
-+find_package(GeographicLib)
- find_package(geos)
- find_package(glm)
- find_package(JPEG)
- find_package(OpenGL REQUIRED)
-+find_package(PNG)
- find_package(Python COMPONENTS Interpreter)
- find_package(SQLite3)
- find_package(TIFF)
-@@ -872,6 +873,7 @@ target_link_libraries(scwx-qt PUBLIC Qt${QT_VERSION_MAJOR}::Widgets
-                                      qt6ct-common
-                                      qt6ct-widgets
-                                      SQLite::SQLite3
-+                                     PNG::PNG
-                                      TIFF::TIFF
-                                      wxdata)
- 
-diff --git a/wxdata/wxdata.cmake b/wxdata/wxdata.cmake
-index 07fe8464..0624971d 100644
---- a/wxdata/wxdata.cmake
-+++ b/wxdata/wxdata.cmake
-@@ -4,7 +4,8 @@ project(scwx-data)
- 
- include(CheckCXXSymbolExists)
- 
--find_package(Boost)
-+find_package(Boost REQUIRED COMPONENTS iostreams url)
-+find_package(BZip2)
- find_package(cpr)
- find_package(LibXml2)
- find_package(libzip)
