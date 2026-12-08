From: "DrymarchonShaun" <40149778+drymarchonshaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arma3-unix-launcher: 420 -> 461, modernize
Date: Tue, 08 Dec 2026 07:04:47 +0000
Message-ID: <599093.patch.27134f7aa753@nixpkgs.nixlore.dev>
In-Reply-To: <599093@nixpkgs.nixlore.dev>
References: <599093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599093/commits/27134f7aa753b1e29442c452695a145d047277a9
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 .../dont_fetch_dependencies.patch             | 115 ----------------
 .../ar/arma3-unix-launcher/package.nix        | 128 +++++++++++-------
 2 files changed, 82 insertions(+), 161 deletions(-)
 delete mode 100644 pkgs/by-name/ar/arma3-unix-launcher/dont_fetch_dependencies.patch

diff --git a/pkgs/by-name/ar/arma3-unix-launcher/dont_fetch_dependencies.patch b/pkgs/by-name/ar/arma3-unix-launcher/dont_fetch_dependencies.patch
deleted file mode 100644
index 4d40190c38ea..000000000000
--- a/pkgs/by-name/ar/arma3-unix-launcher/dont_fetch_dependencies.patch
+++ /dev/null
@@ -1,115 +0,0 @@
-diff --git a/cmake/external_dependencies.cmake b/cmake/external_dependencies.cmake
-index 76648b2..145e978 100644
---- a/cmake/external_dependencies.cmake
-+++ b/cmake/external_dependencies.cmake
-@@ -3,7 +3,7 @@ include(FetchContent)
-
- function(setup_library SOURCE_TO_TEST)
-     set(boolArgs HEADER_ONLY)
--    set(oneValueArgs NAME CXX_FLAGS GIT_REPOSITORY GIT_TAG TEST_DEFINITIONS TEST_LINK_LIBS)
-+    set(oneValueArgs NAME CXX_FLAGS URL GIT_TAG TEST_DEFINITIONS TEST_LINK_LIBS)
-     set(multiValueArgs WHEN)
-     cmake_parse_arguments(LIB_SETUP "${boolArgs}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})
-
-@@ -26,12 +26,11 @@ function(setup_library SOURCE_TO_TEST)
-     endif()
-
-     FetchContent_Declare(${LIB_SETUP_NAME}
--                         GIT_REPOSITORY ${LIB_SETUP_GIT_REPOSITORY}
--                         GIT_TAG ${LIB_SETUP_GIT_TAG})
-+        URL ${LIB_SETUP_URL})
-     FetchContent_GetProperties(${LIB_SETUP_NAME})
-     set(POPULATED "${LIB_SETUP_NAME}_POPULATED")
-     if (NOT "${POPULATED}")
--        message("-- Downloading ${LIB_SETUP_NAME} from ${LIB_SETUP_GIT_REPOSITORY}")
-+        message("-- Downloading ${LIB_SETUP_NAME} from ${LIB_SETUP_URL}")
-         FetchContent_Populate(${LIB_SETUP_NAME})
-         set(SRCDIR "${LIB_SETUP_NAME}_SOURCE_DIR")
-         set(BINDIR "${LIB_SETUP_NAME}_BINARY_DIR")
-@@ -50,8 +49,7 @@ function(setup_argparse)
-             }")
-     setup_library("${CHECK_SOURCE}"
-                   NAME argparse
--                  GIT_REPOSITORY https://github.com/p-ranav/argparse.git
--                  GIT_TAG 45664c4
-+                  URL @argparse_src@
-                   HEADER_ONLY
-                   )
-     if (NOT TARGET argparse::argparse)
-@@ -63,7 +61,7 @@ function(setup_curlpp)
-     set(CHECK_SOURCE "#error unimplemented}")
-     setup_library("${CHECK_SOURCE}"
-                   NAME curlpp
--                  GIT_REPOSITORY https://github.com/jpbarrette/curlpp.git
-+                  URL @curlpp_src@
-                   )
-     if (NOT APPLE)
-         set(CURLPP_LIB_PATH1 "${curlpp_BINARY_DIR}/libcurlpp.so" PARENT_SCOPE)
-@@ -79,7 +77,7 @@ function(setup_doctest)
-                       #include <doctest/doctest.h>")
-     setup_library("${CHECK_SOURCE}"
-                   NAME doctest
--                  GIT_REPOSITORY https://github.com/onqtam/doctest.git
-+                  URL @doctest_src@
-                   HEADER_ONLY
-                   )
-     add_library(doctest::doctest ALIAS doctest)
-@@ -100,8 +98,7 @@ function(setup_fmt)
-         }")
-     setup_library("${CHECK_SOURCE}"
-                   NAME fmt
--                  GIT_REPOSITORY https://github.com/fmtlib/fmt.git
--                  GIT_TAG 8.1.1
-+                  URL @fmt_src@
-                   TEST_LINK_LIBS fmt
-                   )
-
-@@ -126,7 +123,7 @@ function(setup_nlohmann_json)
-         add_library(nlohmann_json INTERFACE)
-     else()
-         FetchContent_Declare(nlohmann_json
--                             URL https://github.com/nlohmann/json/releases/download/v3.7.3/include.zip)
-+                             URL @nlohmann_json_src@)
-         FetchContent_GetProperties(nlohmann_json)
-         if (NOT nlohmann_json_POPULATED)
-             FetchContent_Populate(nlohmann_json)
-@@ -146,8 +143,7 @@ function(setup_pugixml)
-         }")
-     setup_library("${CHECK_SOURCE}"
-                   NAME pugixml
--                  GIT_REPOSITORY https://github.com/muttleyxd/pugixml.git
--                  GIT_TAG simple-build-for-a3ul
-+                  URL @pugixml_src@
-                   TEST_LINK_LIBS pugixml
-                   )
-     get_target_property(TARGET_TYPE pugixml TYPE)
-@@ -188,8 +184,7 @@ function(setup_spdlog)
-
-     setup_library("${CHECK_SOURCE}"
-                   NAME spdlog
--                  GIT_REPOSITORY https://github.com/gabime/spdlog.git
--                  GIT_TAG v1.x
-+                  URL @spdlog_src@
-                   TEST_DEFINITIONS -DSPDLOG_FMT_EXTERNAL
-                   TEST_LINK_LIBS ${FMT_TARGET_NAME}
-                   CXX_FLAGS "-Wno-attributes -Wno-reorder -Wno-redundant-move"
-@@ -198,8 +193,7 @@ endfunction()
-
- function(setup_steamworkssdk)
-     FetchContent_Declare(steamworkssdk
--        URL https://github.com/julianxhokaxhiu/SteamworksSDKCI/releases/download/1.53/SteamworksSDK-v1.53.0_x64.zip
--        URL_HASH MD5=322c2c90c3ab76201c92f4a2c443f664
-+        URL @steamworkssdk_src@
-         CONFIGURE_COMMAND ""
-         BUILD_COMMAND ""
-         )
-@@ -241,8 +235,7 @@ function(setup_trompeloeil)
-                       int main() { }")
-     setup_library("${CHECK_SOURCE}"
-                   NAME trompeloeil
--                  GIT_REPOSITORY https://github.com/rollbear/trompeloeil.git
--                  GIT_TAG 64fd171
-+                  URL @trompeloeil_src@
-                   HEADER_ONLY
-                   )
-     add_library(trompeloeil::trompeloeil ALIAS trompeloeil)
diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
index 9529c24486b7..c4845e32cc42 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -1,59 +1,70 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  runCommand,
+  writeTextDir,
+  nix-update-script,
+  replaceVars,
   cmake,
   curl,
   curlpp,
-  srcOnly,
-  fetchFromGitHub,
-  fetchurl,
+  argparse,
   fmt,
   nlohmann_json,
-  qt5,
+  pugixml,
+  qt6,
   spdlog,
   steam-run,
-  replaceVars,
   buildDayZLauncher ? false,
 }:
+let
+  # Upstream always builds curlpp from source (its "system curlpp" check is a
+  # hard-coded failure) and then expects a `curlpp_static` target, which it gives
+  # PRIVATE compile options, so it can't be an IMPORTED or INTERFACE library.
+  # Hand it a stand-in project instead that links the nixpkgs curlpp.
+  curlppShim = writeTextDir "CMakeLists.txt" ''
+    cmake_minimum_required(VERSION 3.21)
+    project(curlpp-nixpkgs-shim LANGUAGES CXX)
+    find_package(CURL REQUIRED)
+    file(WRITE "''${CMAKE_CURRENT_BINARY_DIR}/empty.cpp" "")
+    add_library(curlpp_static OBJECT "''${CMAKE_CURRENT_BINARY_DIR}/empty.cpp")
+    target_link_libraries(curlpp_static INTERFACE curlpp CURL::libcurl)
+  '';
+
+  # The zip uses backslash path separators, which makes `unzip` (and therefore
+  # fetchzip) bail out. CMake's extractor handles it fine.
+  steamworksSdk =
+    runCommand "steamworks-sdk-1.53"
+      {
+        nativeBuildInputs = [ cmake ];
+        src = fetchurl {
+          url = "https://github.com/julianxhokaxhiu/SteamworksSDKCI/releases/download/1.53/SteamworksSDK-v1.53.0_x64.zip";
+          hash = "sha256-6PQGaPsaxBg/MHVWw2ynYW6LaNSrE9Rd9Q9ZLKFGPFA=";
+        };
+      }
+      ''
+        mkdir -p $out
+        cd $out
+        cmake -E tar xf $src
+      '';
+in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "arma3-unix-launcher";
-  version = "420";
+  pname = if buildDayZLauncher then "dayz-linux-launcher" else "arma3-unix-launcher";
+  version = "461";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "muttleyxd";
     repo = "arma3-unix-launcher";
     tag = "commit-${finalAttrs.version}";
-    hash = "sha256-QY3zDtfZt2ifF69Jzp0Ls1SpDCliKdkwLaGFXneT79o=";
+    hash = "sha256-UUkB/AVSOUVd78n/jAk6txQV0RsM5v6VMF9pGK1T5BQ=";
   };
 
   patches = [
-    # prevent CMake from trying to get libraries on the internet
-    (replaceVars ./dont_fetch_dependencies.patch {
-      argparse_src = fetchFromGitHub {
-        owner = "p-ranav";
-        repo = "argparse";
-        rev = "45664c4e9f05ff287731a9ff8b724d0c89fb6e77";
-        hash = "sha256-qLD9zD6hbItDn6ZHHWBXrAWhySvqcs40xA5+C/5Fkhw=";
-      };
-      curlpp_src = srcOnly curlpp;
-      fmt_src = fmt;
-      nlohmann_json_src = nlohmann_json;
-      pugixml_src = fetchFromGitHub {
-        owner = "muttleyxd";
-        repo = "pugixml";
-        rev = "simple-build-for-a3ul";
-        hash = "sha256-FpREdz6DbhnLDGOuQY9rU17SSd6ngA4WfO0kGHqGJPM=";
-      };
-      spdlog_src = spdlog;
-      steamworkssdk_src = fetchurl {
-        url = "https://github.com/julianxhokaxhiu/SteamworksSDKCI/releases/download/1.53/SteamworksSDK-v1.53.0_x64.zip";
-        hash = "sha256-6PQGaPsaxBg/MHVWw2ynYW6LaNSrE9Rd9Q9ZLKFGPFA=";
-      };
-      # Only required for testing?
-      doctest_src = null;
-      trompeloeil_src = null;
-    })
-
     # use steam-run when running the game directly
     (replaceVars ./steam-run.patch {
       steamRun = lib.getExe steam-run;
@@ -61,26 +72,51 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
     cmake
-    spdlog
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    argparse
     curl
     curlpp
+    fmt
+    nlohmann_json
+    pugixml
+    qt6.qtbase
+    qt6.qtsvg
+    spdlog
+  ];
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CURLPP" "${curlppShim}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_STEAMWORKSSDK" "${steamworksSdk}")
+    (lib.cmakeBool "BUILD_DAYZ_LAUNCHER" buildDayZLauncher)
   ];
 
-  cmakeFlags = [ "-Wno-dev" ] ++ lib.optionals buildDayZLauncher [ "-DBUILD_DAYZ_LAUNCHER=ON" ];
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=commit-(.*)" ]; };
 
   meta = {
     homepage = "https://github.com/muttleyxd/arma3-unix-launcher/";
-    description = "Clean, intuitive Arma 3 + DayZ SA Launcher";
-    license = with lib.licenses; [
-      # Launcher
-      mit
-      # Steamworks SDK
-      unfree
+    description =
+      if buildDayZLauncher then
+        "Clean, intuitive DayZ SA Launcher"
+      else
+        "Clean, intuitive Arma 3 Launcher";
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        valveSDK
+      ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
     ];
     maintainers = with lib.maintainers; [ DrymarchonShaun ];
-    mainProgram = "arma3-unix-launcher";
-    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = finalAttrs.pname;
+    platforms = [ "x86_64-linux" ];
   };
 })
