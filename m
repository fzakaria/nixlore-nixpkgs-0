From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] redisearch: init at 8.8.0
Date: Sat, 30 May 2026 19:16:45 +0000
Message-ID: <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
In-Reply-To: <526088@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088/commits/84b882e0c0f42cf40d94c61cd2e0bd9f38f7ce1f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 .../devendor-vectorsimilarity.patch           |  29 +++++
 .../by-name/re/redisearch/external-libs.patch |  50 +++++++++
 pkgs/by-name/re/redisearch/package.nix        | 101 ++++++++++++++++++
 3 files changed, 180 insertions(+)
 create mode 100644 pkgs/by-name/re/redisearch/devendor-vectorsimilarity.patch
 create mode 100644 pkgs/by-name/re/redisearch/external-libs.patch
 create mode 100644 pkgs/by-name/re/redisearch/package.nix

diff --git a/pkgs/by-name/re/redisearch/devendor-vectorsimilarity.patch b/pkgs/by-name/re/redisearch/devendor-vectorsimilarity.patch
new file mode 100644
index 000000000000..75a0bc0c59bf
--- /dev/null
+++ b/pkgs/by-name/re/redisearch/devendor-vectorsimilarity.patch
@@ -0,0 +1,29 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -307,7 +307,6 @@
+     ${root}/src/redisearch_rs/headers
+     ${root}/deps/libuv/include
+     ${root}/deps
+-    ${root}/deps/VectorSimilarity/src
+     ${root}/deps/rmalloc
+     ${root}/src/ttl_table
+     ${BOOST_DIR}
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -47,8 +47,6 @@
+     target_compile_options(uv_a PRIVATE $<$<COMPILE_LANGUAGE:C>:-Wno-error=incompatible-pointer-types-discards-qualifiers>)
+ endif()
+ 
+-option(VECSIM_BUILD_TESTS "Build vecsim tests" OFF)
+-add_subdirectory(${root}/deps/VectorSimilarity ${CMAKE_CURRENT_BINARY_DIR}/VectorSimilarity)
+ 
+ # Workaround: fmt 11.2.0 is missing <cstdlib> include, which is needed for clang 21+ on macOS
+ # This was fixed in fmt 12.0.0, but that requires patching several levels upstream.
+@@ -147,7 +145,6 @@
+     ttl_table
+     ${HIREDIS_LIBS})
+ 
+-add_dependencies(redisearch_c VectorSimilarity)
+ add_dependencies(redisearch_c generate_command_info)
+ 
+ #----------------------------------------------------------------------------------------------
diff --git a/pkgs/by-name/re/redisearch/external-libs.patch b/pkgs/by-name/re/redisearch/external-libs.patch
new file mode 100644
index 000000000000..9fcf22c859b9
--- /dev/null
+++ b/pkgs/by-name/re/redisearch/external-libs.patch
@@ -0,0 +1,50 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index be6f2cb91..064f67879 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -289,9 +289,6 @@ if (NOT DEFINED BOOST_DIR)
+ endif()
+ 
+ include(${root}/build/boost/boost.cmake)
+-if (NOT IS_DIRECTORY ${BOOST_DIR})
+-    message(FATAL_ERROR "BOOST_DIR is not defined or does not point to a valid directory ${BOOST_DIR}")
+-endif()
+ 
+ message(STATUS "BOOST_DIR: ${BOOST_DIR}")
+ set(BOOST_ROOT ${BOOST_DIR})
+@@ -310,7 +307,6 @@ include_directories(
+     ${root}/deps/VectorSimilarity/src
+     ${root}/deps/rmalloc
+     ${root}/src/ttl_table
+-    ${BOOST_DIR}
+     ${root})
+ 
+ #----------------------------------------------------------------------------------------------
+diff --git a/build/boost/boost.cmake b/build/boost/boost.cmake
+index 1bee3ecef..85cc40f52 100644
+--- a/build/boost/boost.cmake
++++ b/build/boost/boost.cmake
+@@ -13,22 +13,5 @@ else()
+     message(STATUS "BOOST_DIR '${BOOST_DIR}' is not a valid boost directory path")
+     set(BOOST_ENABLE_CMAKE ON)
+ 
+-    message(STATUS "fetching boost")
+-
+-    include(FetchContent)
+-    # we want to see the progress of the download, so we set FETCHCONTENT_QUIET to false
+-    Set(FETCHCONTENT_QUIET FALSE)
+-    FetchContent_Declare(
+-            Boost
+-            URL https://github.com/boostorg/boost/releases/download/boost-1.88.0/boost-1.88.0-b2-nodocs.tar.gz
+-            USES_TERMINAL_DOWNLOAD TRUE
+-            DOWNLOAD_NO_EXTRACT FALSE
+-            DOWNLOAD_EXTRACT_TIMESTAMP TRUE
+-    )
+-    FetchContent_MakeAvailable(Boost)
+-
+-    message(STATUS "boost fetched")
+-    message(STATUS "boost source dir: ${boost_SOURCE_DIR}")
+-    message(STATUS "boost binary dir: ${boost_BINARY_DIR}")
+-    set(BOOST_DIR ${boost_SOURCE_DIR})
++    find_package(Boost REQUIRED)
+ endif()
diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
new file mode 100644
index 000000000000..5ace8983182f
--- /dev/null
+++ b/pkgs/by-name/re/redisearch/package.nix
@@ -0,0 +1,101 @@
+{
+  boost,
+  cargo,
+  cctools,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libxcrypt,
+  nix-update-script,
+  openssl,
+  redis,
+  rustPlatform,
+  stdenv,
+  vectorsimilarity,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "redisearch";
+  version = "8.8.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "RediSearch";
+    repo = "RediSearch";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Wc7KHCoK2LUXvH8kQkGhABfsZd+hw/Nq9aLDKD9gNjQ=";
+    leaveDotGit = true;
+    postFetch = ''
+      # Fetcher fails to remove the `.git/modules` directory due it
+      # not being empty after all submodules have been initialized.
+      rm -rf $out/.git
+
+      # Remove unused submodules for legal compliance.
+      rm -rf $out/deps/{googletest,VectorSimilarity}
+    '';
+  };
+
+  cargoRoot = "src/redisearch_rs";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) cargoRoot src;
+    hash = "sha256-YnlIOHRRBSan6uPVR9oYs9epRSLWKDXsKl0GmMWsc2s=";
+  };
+
+  patches = [
+    ./external-libs.patch
+    ./devendor-vectorsimilarity.patch
+  ];
+
+  makeFlags = [
+    "IGNORE_MISSING_DEPS=1"
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  postPatch = ''
+    # RediSearch needs a `.git` file to find the git root.
+    touch .git
+
+    patchShebangs build.sh
+  '';
+
+  nativeBuildInputs = [
+    cargo
+    cmake
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+  ]
+  # Required for creating the combined library on darwin.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];
+
+  buildInputs = [
+    boost
+    libxcrypt
+    openssl
+    vectorsimilarity
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp bin/*/*/*.so $out/lib
+
+    runHook postInstall
+  '';
+
+  # Try to keep redis modules in sync with the version of redis.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=${redis.version}" ];
+  };
+
+  meta = {
+    description = "Query and indexing engine for Redis";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
+  };
+})
