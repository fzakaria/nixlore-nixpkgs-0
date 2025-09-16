From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] proj: move to `by-name`
Date: Tue, 16 Sep 2025 03:17:37 +0000
Message-ID: <443325.patch.5fc1d4322e3e@nixpkgs.nixlore.dev>
In-Reply-To: <443325@nixpkgs.nixlore.dev>
References: <443325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443325/commits/5fc1d4322e3ea2374c0a9e3e04aee33af2c7fdf2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../only-add-curl-for-static-builds.patch     | 37 ++++++++
 pkgs/by-name/pr/proj/package.nix              | 93 +++++++++++++++++++
 pkgs/by-name/pr/proj/tests.nix                | 10 ++
 pkgs/development/libraries/proj/default.nix   | 93 -------------------
 .../only-add-curl-for-static-builds.patch     | 37 --------
 pkgs/development/libraries/proj/tests.nix     | 10 --
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 140 insertions(+), 142 deletions(-)
 create mode 100644 pkgs/by-name/pr/proj/only-add-curl-for-static-builds.patch
 create mode 100644 pkgs/by-name/pr/proj/package.nix
 create mode 100644 pkgs/by-name/pr/proj/tests.nix
 delete mode 100644 pkgs/development/libraries/proj/default.nix
 delete mode 100644 pkgs/development/libraries/proj/only-add-curl-for-static-builds.patch
 delete mode 100644 pkgs/development/libraries/proj/tests.nix

diff --git a/pkgs/by-name/pr/proj/only-add-curl-for-static-builds.patch b/pkgs/by-name/pr/proj/only-add-curl-for-static-builds.patch
new file mode 100644
index 000000000000..394476787a91
--- /dev/null
+++ b/pkgs/by-name/pr/proj/only-add-curl-for-static-builds.patch
@@ -0,0 +1,37 @@
+From 54b1dbc550b3daa2a7834a9bfd73a0c2f8aeba6a Mon Sep 17 00:00:00 2001
+From: Even Rouault <even.rouault@spatialys.com>
+Date: Tue, 5 Jul 2022 19:40:53 +0200
+Subject: [PATCH] proj-config.cmake generation: only add find_dependency(CURL)
+ for static builds
+
+---
+ cmake/project-config.cmake.in | 12 ++++++++----
+ 1 file changed, 8 insertions(+), 4 deletions(-)
+
+diff --git a/cmake/project-config.cmake.in b/cmake/project-config.cmake.in
+index 3f359668..db886396 100644
+--- a/cmake/project-config.cmake.in
++++ b/cmake/project-config.cmake.in
+@@ -19,11 +19,15 @@ include(CMakeFindDependencyMacro)
+ # Cf https://gitlab.kitware.com/cmake/cmake/-/issues/17612
+ cmake_policy(PUSH)
+ cmake_policy(SET CMP0012 NEW)
+-if("@ENABLE_TIFF@")
+-    set(PROJ_CONFIG_FIND_TIFF_DEP ON)
++if(NOT "@BUILD_SHARED_LIBS@")
++    if("@ENABLE_TIFF@")
++        set(PROJ_CONFIG_FIND_TIFF_DEP ON)
++    endif()
+ endif()
+-if("@CURL_ENABLED@")
+-    set(PROJ_CONFIG_FIND_CURL_DEP ON)
++if(NOT "@BUILD_SHARED_LIBS@")
++    if("@CURL_ENABLED@")
++        set(PROJ_CONFIG_FIND_CURL_DEP ON)
++    endif()
+ endif()
+ cmake_policy(POP)
+ 
+-- 
+2.41.0
+
diff --git a/pkgs/by-name/pr/proj/package.nix b/pkgs/by-name/pr/proj/package.nix
new file mode 100644
index 000000000000..be79b8659203
--- /dev/null
+++ b/pkgs/by-name/pr/proj/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  buildPackages,
+  callPackage,
+  sqlite,
+  libtiff,
+  curl,
+  gtest,
+  nlohmann_json,
+  python3,
+  cacert,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "proj";
+  version = "9.6.1";
+
+  src = fetchFromGitHub {
+    owner = "OSGeo";
+    repo = "PROJ";
+    rev = finalAttrs.version;
+    hash = "sha256-81wrwBB11SKhq2dTBrvbuUd97iYkTYYrYyKpk2IlHAA=";
+  };
+
+  patches = [
+    # https://github.com/OSGeo/PROJ/pull/3252
+    ./only-add-curl-for-static-builds.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+    libtiff
+    curl
+    nlohmann_json
+  ];
+
+  nativeCheckInputs = [
+    cacert
+    gtest
+  ];
+
+  cmakeFlags = [
+    "-DUSE_EXTERNAL_GTEST=ON"
+    "-DRUN_NETWORK_DEPENDENT_TESTS=OFF"
+    "-DNLOHMANN_JSON_ORIGIN=external"
+    "-DEXE_SQLITE3=${buildPackages.sqlite}/bin/sqlite3"
+  ];
+  CXXFLAGS = [
+    # GCC 13: error: 'int64_t' in namespace 'std' does not name a type
+    "-include cstdint"
+  ];
+
+  preCheck =
+    let
+      libPathEnvVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+    in
+    ''
+      export HOME=$TMPDIR
+      export TMP=$TMPDIR
+      export ${libPathEnvVar}=$PWD/lib
+    '';
+
+  doCheck = true;
+
+  passthru.tests = {
+    python = python3.pkgs.pyproj;
+    proj = callPackage ./tests.nix { proj = finalAttrs.finalPackage; };
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/OSGeo/PROJ/blob/${finalAttrs.src.rev}/NEWS.md";
+    description = "Cartographic Projections Library";
+    homepage = "https://proj.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dotlambda ];
+    teams = [ teams.geospatial ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/pr/proj/tests.nix b/pkgs/by-name/pr/proj/tests.nix
new file mode 100644
index 000000000000..93ec7e17a72b
--- /dev/null
+++ b/pkgs/by-name/pr/proj/tests.nix
@@ -0,0 +1,10 @@
+{ runCommand, proj }:
+
+let
+  inherit (proj) pname;
+in
+runCommand "${pname}-tests" { meta.timeout = 60; } ''
+  ${proj}/bin/projinfo EPSG:4326 \
+    | grep '+proj=longlat +datum=WGS84 +no_defs +type=crs'
+  touch $out
+''
diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
deleted file mode 100644
index be79b8659203..000000000000
--- a/pkgs/development/libraries/proj/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  buildPackages,
-  callPackage,
-  sqlite,
-  libtiff,
-  curl,
-  gtest,
-  nlohmann_json,
-  python3,
-  cacert,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "proj";
-  version = "9.6.1";
-
-  src = fetchFromGitHub {
-    owner = "OSGeo";
-    repo = "PROJ";
-    rev = finalAttrs.version;
-    hash = "sha256-81wrwBB11SKhq2dTBrvbuUd97iYkTYYrYyKpk2IlHAA=";
-  };
-
-  patches = [
-    # https://github.com/OSGeo/PROJ/pull/3252
-    ./only-add-curl-for-static-builds.patch
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    sqlite
-    libtiff
-    curl
-    nlohmann_json
-  ];
-
-  nativeCheckInputs = [
-    cacert
-    gtest
-  ];
-
-  cmakeFlags = [
-    "-DUSE_EXTERNAL_GTEST=ON"
-    "-DRUN_NETWORK_DEPENDENT_TESTS=OFF"
-    "-DNLOHMANN_JSON_ORIGIN=external"
-    "-DEXE_SQLITE3=${buildPackages.sqlite}/bin/sqlite3"
-  ];
-  CXXFLAGS = [
-    # GCC 13: error: 'int64_t' in namespace 'std' does not name a type
-    "-include cstdint"
-  ];
-
-  preCheck =
-    let
-      libPathEnvVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-    in
-    ''
-      export HOME=$TMPDIR
-      export TMP=$TMPDIR
-      export ${libPathEnvVar}=$PWD/lib
-    '';
-
-  doCheck = true;
-
-  passthru.tests = {
-    python = python3.pkgs.pyproj;
-    proj = callPackage ./tests.nix { proj = finalAttrs.finalPackage; };
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/OSGeo/PROJ/blob/${finalAttrs.src.rev}/NEWS.md";
-    description = "Cartographic Projections Library";
-    homepage = "https://proj.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
-    teams = [ teams.geospatial ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/development/libraries/proj/only-add-curl-for-static-builds.patch b/pkgs/development/libraries/proj/only-add-curl-for-static-builds.patch
deleted file mode 100644
index 394476787a91..000000000000
--- a/pkgs/development/libraries/proj/only-add-curl-for-static-builds.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 54b1dbc550b3daa2a7834a9bfd73a0c2f8aeba6a Mon Sep 17 00:00:00 2001
-From: Even Rouault <even.rouault@spatialys.com>
-Date: Tue, 5 Jul 2022 19:40:53 +0200
-Subject: [PATCH] proj-config.cmake generation: only add find_dependency(CURL)
- for static builds
-
----
- cmake/project-config.cmake.in | 12 ++++++++----
- 1 file changed, 8 insertions(+), 4 deletions(-)
-
-diff --git a/cmake/project-config.cmake.in b/cmake/project-config.cmake.in
-index 3f359668..db886396 100644
---- a/cmake/project-config.cmake.in
-+++ b/cmake/project-config.cmake.in
-@@ -19,11 +19,15 @@ include(CMakeFindDependencyMacro)
- # Cf https://gitlab.kitware.com/cmake/cmake/-/issues/17612
- cmake_policy(PUSH)
- cmake_policy(SET CMP0012 NEW)
--if("@ENABLE_TIFF@")
--    set(PROJ_CONFIG_FIND_TIFF_DEP ON)
-+if(NOT "@BUILD_SHARED_LIBS@")
-+    if("@ENABLE_TIFF@")
-+        set(PROJ_CONFIG_FIND_TIFF_DEP ON)
-+    endif()
- endif()
--if("@CURL_ENABLED@")
--    set(PROJ_CONFIG_FIND_CURL_DEP ON)
-+if(NOT "@BUILD_SHARED_LIBS@")
-+    if("@CURL_ENABLED@")
-+        set(PROJ_CONFIG_FIND_CURL_DEP ON)
-+    endif()
- endif()
- cmake_policy(POP)
- 
--- 
-2.41.0
-
diff --git a/pkgs/development/libraries/proj/tests.nix b/pkgs/development/libraries/proj/tests.nix
deleted file mode 100644
index 93ec7e17a72b..000000000000
--- a/pkgs/development/libraries/proj/tests.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ runCommand, proj }:
-
-let
-  inherit (proj) pname;
-in
-runCommand "${pname}-tests" { meta.timeout = 60; } ''
-  ${proj}/bin/projinfo EPSG:4326 \
-    | grep '+proj=longlat +datum=WGS84 +no_defs +type=crs'
-  touch $out
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1e0bed5e8a7..158a68831710 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8639,8 +8639,6 @@ with pkgs;
     utils = true;
   };
 
-  proj = callPackage ../development/libraries/proj { };
-
   prospector = callPackage ../development/tools/prospector { };
 
   protobuf = protobuf_32;
