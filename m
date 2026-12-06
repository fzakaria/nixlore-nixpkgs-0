From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arma3-unix-launcher: 420 -> 461
Date: Sun, 06 Dec 2026 20:55:42 +0000
Message-ID: <598455.patch.c63d73b91424@nixpkgs.nixlore.dev>
In-Reply-To: <598455@nixpkgs.nixlore.dev>
References: <598455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598455/commits/c63d73b91424fb3ef7476b2ca936c2310da274e7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/muttleyxd/arma3-unix-launcher/compare/commit-420...commit-461

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../dont_fetch_dependencies.patch             | 115 ------------------
 .../ar/arma3-unix-launcher/package.nix        |  82 +++++++------
 .../ar/arma3-unix-launcher/steam-run.patch    |  60 +++++++--
 3 files changed, 99 insertions(+), 158 deletions(-)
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
index 5016165c6551..8ca065272414 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -3,23 +3,27 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  argparse,
   cmake,
   curl,
   curlpp,
+  doctest,
   fmt,
   nix-update-script,
   nlohmann_json,
-  qt5,
+  pugixml,
+  qt6,
   replaceVars,
   spdlog,
   srcOnly,
   steam-run,
+  trompeloeil,
   buildDayZLauncher ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "arma3-unix-launcher";
-  version = "420";
+  version = "461";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,63 +32,69 @@ stdenv.mkDerivation (finalAttrs: {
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
     })
   ];
 
+  # https://github.com/muttleyxd/arma3-unix-launcher/issues/269
+  # doctest 2.5 moved color_to_stream
+  postPatch = ''
+    substituteInPlace cmake/external_dependencies.cmake \
+      --replace-fail "${finalAttrs.passthru.steamworks-sdk.url}" "${finalAttrs.passthru.steamworks-sdk}" \
+      --replace-fail "target_compile_options(curlpp_static PRIVATE -fpermissive)" \
+        "target_compile_options(curlpp_static PRIVATE -fpermissive)
+         target_include_directories(curlpp_static PUBLIC \''${curlpp_SOURCE_DIR}/include)"
+    substituteInPlace tests/unit/default_test_reporter.hpp \
+      --replace-fail "doctest::color_to_stream" "doctest::detail::color_to_stream"
+  '';
+
   nativeBuildInputs = [
     cmake
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
+    argparse
     curl
-    curlpp
     fmt
-    qt5.qtbase
-    qt5.qtsvg
+    nlohmann_json
+    pugixml
+    qt6.qtbase
+    qt6.qtsvg
     spdlog
   ];
 
   cmakeFlags = [
-    "-Wno-dev"
     (lib.cmakeBool "BUILD_DAYZ_LAUNCHER" buildDayZLauncher)
+    (lib.cmakeBool "RUN_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CURLPP" "${srcOnly curlpp}")
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    doctest
+    trompeloeil
   ];
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=commit-(.*)" ]; };
+  # bundled curlpp installs itself
+  postInstall = ''
+    rm -r $out/bin/curlpp-config $out/include $out/lib
+  '';
+
+  passthru = {
+    steamworks-sdk = fetchurl {
+      url = "https://github.com/julianxhokaxhiu/SteamworksSDKCI/releases/download/1.53/SteamworksSDK-v1.53.0_x64.zip";
+      hash = "sha256-6PQGaPsaxBg/MHVWw2ynYW6LaNSrE9Rd9Q9ZLKFGPFA=";
+    };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=commit-(.*)" ]; };
+  };
 
   meta = {
     description = "Clean, intuitive Arma 3 + DayZ SA Launcher";
diff --git a/pkgs/by-name/ar/arma3-unix-launcher/steam-run.patch b/pkgs/by-name/ar/arma3-unix-launcher/steam-run.patch
index 6c6651766df1..dfe3ea11088b 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/steam-run.patch
+++ b/pkgs/by-name/ar/arma3-unix-launcher/steam-run.patch
@@ -1,8 +1,7 @@
 diff --git a/src/arma3-unix-launcher-library/arma3client.cpp b/src/arma3-unix-launcher-library/arma3client.cpp
-index dbb17d0..ee8853c 100644
 --- a/src/arma3-unix-launcher-library/arma3client.cpp
 +++ b/src/arma3-unix-launcher-library/arma3client.cpp
-@@ -63,7 +63,7 @@ namespace
+@@ -64,7 +64,7 @@ namespace
                        disable_esync);
          if (!is_proton)
          {
@@ -11,8 +10,8 @@ index dbb17d0..ee8853c 100644
                                               arma_path.string());
              return;
          }
-@@ -83,7 +83,7 @@ namespace
-
+@@ -84,7 +84,7 @@ namespace
+ 
              auto const environment = fmt::format(R"env({} SteamGameId={} LD_PRELOAD={} STEAM_COMPAT_DATA_PATH="{}")env",
                                                   get_esync_prefix(disable_esync), arma3_id, ld_preload_path, steam_compat_data_path.string());
 -            auto const command = fmt::format(R"command(env {} {} {} {} {} "{}" {})command", environment, user_environment_variables,
@@ -21,11 +20,10 @@ index dbb17d0..ee8853c 100644
                                               get_verb(compatibility_tool.second), executable_path.string(), arguments);
              spdlog::info("Running Arma:\n{}\n", command);
 diff --git a/src/dayz-linux-launcher-library/dayzclient.cpp b/src/dayz-linux-launcher-library/dayzclient.cpp
-index 5fc9027..d2b9e92 100644
 --- a/src/dayz-linux-launcher-library/dayzclient.cpp
 +++ b/src/dayz-linux-launcher-library/dayzclient.cpp
-@@ -76,7 +76,7 @@ namespace
-
+@@ -77,7 +77,7 @@ namespace
+ 
              auto const environment = fmt::format(R"env({} SteamGameId={} LD_PRELOAD={} STEAM_COMPAT_DATA_PATH="{}")env",
                                                   get_esync_prefix(disable_esync), dayz_id, ld_preload_path, steam_compat_data_path.string());
 -            auto const command = fmt::format(R"command(env {} {} {} {} {} "{}" {})command", environment, user_environment_variables,
@@ -33,3 +31,51 @@ index 5fc9027..d2b9e92 100644
                                               optional_steam_runtime(steam_utils), compatibility_tool.first,
                                               get_verb(compatibility_tool.second), executable_path.string(), arguments);
              spdlog::info("Running DayZ:\n{}\n", command);
+diff --git a/tests/unit/arma3-unix-launcher-library/test_arma3client.cpp b/tests/unit/arma3-unix-launcher-library/test_arma3client.cpp
+--- a/tests/unit/arma3-unix-launcher-library/test_arma3client.cpp
++++ b/tests/unit/arma3-unix-launcher-library/test_arma3client.cpp
+@@ -362,7 +362,7 @@ TEST_CASE_FIXTURE(ARMA3ClientTests, "Start_Linux_DirectLaunch")
+ 
+             WHEN("User environment variables are not specified")
+             {
+-                std::string const launch_command = fmt::format("env  \"{}\" {}", executable_path, arguments);
++                std::string const launch_command = fmt::format("@steamRun@ env  \"{}\" {}", executable_path, arguments);
+                 REQUIRE_CALL(stdUtilsMock, StartBackgroundProcess(launch_command, working_directory));
+ 
+                 WHEN("esync is disabled")
+@@ -384,7 +384,7 @@ TEST_CASE_FIXTURE(ARMA3ClientTests, "Start_Linux_DirectLaunch")
+             WHEN("User environment variables are specified")
+             {
+                 std::string const user_environment_variables = "SOME_NICE_ENV_VAR=1";
+-                std::string const launch_command = fmt::format("env {} \"{}\" {}", user_environment_variables, executable_path, arguments);
++                std::string const launch_command = fmt::format("@steamRun@ env {} \"{}\" {}", user_environment_variables, executable_path, arguments);
+                 REQUIRE_CALL(stdUtilsMock, StartBackgroundProcess(launch_command, working_directory));
+ 
+                 THEN("Arma is started with passed arguments")
+@@ -423,7 +423,7 @@ TEST_CASE_FIXTURE(ARMA3ClientTests, "Start_Linux_DirectLaunch")
+                     unsetenv("LD_PRELOAD");
+                     THEN("Arma is started with passed arguments")
+                     {
+-                        constexpr char const* launch_command = R"command(env  SteamGameId=107410 LD_PRELOAD=/steam_path/ubuntu12_64/gameoverlayrenderer.so STEAM_COMPAT_DATA_PATH="/steam_path/steamapps/compatdata/107410"   "/proton_dir/proton" run "/arma_path/arma3_x64.exe" some random arguments)command";
++                        constexpr char const* launch_command = R"command(@steamRun@ env  SteamGameId=107410 LD_PRELOAD=/steam_path/ubuntu12_64/gameoverlayrenderer.so STEAM_COMPAT_DATA_PATH="/steam_path/steamapps/compatdata/107410"   "/proton_dir/proton" run "/arma_path/arma3_x64.exe" some random arguments)command";
+ 
+                         REQUIRE_CALL(stdUtilsMock, StartBackgroundProcess(launch_command, working_directory));
+                         a3c.Start(arguments, "", true, false);
+@@ -435,7 +435,7 @@ TEST_CASE_FIXTURE(ARMA3ClientTests, "Start_Linux_DirectLaunch")
+                     setenv("LD_PRELOAD", "somelib.so", true);
+                     THEN("Arma is started with passed arguments and LD_PRELOAD value is preserved, along with gameoverlayrenderer.so")
+                     {
+-                        constexpr char const* launch_command = R"command(env  SteamGameId=107410 LD_PRELOAD=/steam_path/ubuntu12_64/gameoverlayrenderer.so:somelib.so STEAM_COMPAT_DATA_PATH="/steam_path/steamapps/compatdata/107410"   "/proton_dir/proton" run "/arma_path/arma3_x64.exe" some random arguments)command";
++                        constexpr char const* launch_command = R"command(@steamRun@ env  SteamGameId=107410 LD_PRELOAD=/steam_path/ubuntu12_64/gameoverlayrenderer.so:somelib.so STEAM_COMPAT_DATA_PATH="/steam_path/steamapps/compatdata/107410"   "/proton_dir/proton" run "/arma_path/arma3_x64.exe" some random arguments)command";
+ 
+                         REQUIRE_CALL(stdUtilsMock, StartBackgroundProcess(launch_command, working_directory));
+                         a3c.Start(arguments, "", true, false);
+@@ -453,7 +453,7 @@ TEST_CASE_FIXTURE(ARMA3ClientTests, "Start_Linux_DirectLaunch")
+                 // LD_PRELOAD preservation applies here, but no need to repeat the code
+                 THEN("Arma is started with passed arguments and PROTON_NO_ESYNC environment variable set to 1")
+                 {
+-                    constexpr char const* launch_command = R"command(env PROTON_NO_ESYNC=1 SteamGameId=107410 LD_PRELOAD=/steam_path/ubuntu12_64/gameoverlayrenderer.so STEAM_COMPAT_DATA_PATH="/steam_path/steamapps/compatdata/107410"   "/proton_dir/proton" run "/arma_path/arma3_x64.exe" some random arguments)command";
++                    constexpr char const* launch_command = R"command(@steamRun@ env PROTON_NO_ESYNC=1 SteamGameId=107410 LD_PRELOAD=/steam_path/ubuntu12_64/gameoverlayrenderer.so STEAM_COMPAT_DATA_PATH="/steam_path/steamapps/compatdata/107410"   "/proton_dir/proton" run "/arma_path/arma3_x64.exe" some random arguments)command";
+ 
+                     REQUIRE_CALL(stdUtilsMock, StartBackgroundProcess(launch_command, working_directory));
+                     a3c.Start(arguments, "", true, true);
