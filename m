From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mlx: use nlohmann_json from nixpkgs
Date: Sun, 25 Jan 2026 20:25:23 +0000
Message-ID: <483750.patch.fe3ec7768c40@nixpkgs.nixlore.dev>
In-Reply-To: <483750@nixpkgs.nixlore.dev>
References: <483750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483750/commits/fe3ec7768c405476cc09e4ffa63accbad1db0140
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlx/default.nix            |  5 +++--
 .../python-modules/mlx/dont-fetch-json.patch  | 20 +++++++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/mlx/dont-fetch-json.patch

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index f146911a9974..2cddc0359c93 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -52,8 +52,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   patches = [
-    # Use system nanobind instead of fetching its sources
+    # Use nix packages instead of fetching their sources
     ./dont-fetch-nanobind.patch
+    ./dont-fetch-json.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./darwin-build-fixes.patch {
@@ -88,7 +89,7 @@ buildPythonPackage (finalAttrs: {
       (lib.cmakeBool "MLX_BUILD_METAL" false)
       (lib.cmakeBool "USE_SYSTEM_FMT" true)
       (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
-      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
+      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
 
       # Cmake cannot find nanobind-config.cmake by itself
       (lib.cmakeFeature "nanobind_DIR" "${nanobind}/${python.sitePackages}/nanobind/cmake")
diff --git a/pkgs/development/python-modules/mlx/dont-fetch-json.patch b/pkgs/development/python-modules/mlx/dont-fetch-json.patch
new file mode 100644
index 000000000000..e134d25d2cd3
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/dont-fetch-json.patch
@@ -0,0 +1,20 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2451aa65..f88d4889 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -241,14 +241,6 @@ else()
+   set(MLX_BUILD_ACCELERATE OFF)
+ endif()
+ 
+-message(STATUS "Downloading json")
+-FetchContent_Declare(
+-  json
+-  URL https://github.com/nlohmann/json/releases/download/v3.11.3/json.tar.xz)
+-FetchContent_MakeAvailable(json)
+-target_include_directories(
+-  mlx PRIVATE $<BUILD_INTERFACE:${json_SOURCE_DIR}/single_include/nlohmann>)
+-
+ add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/mlx)
+ 
+ target_include_directories(
+
