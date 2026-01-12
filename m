From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] cctag: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:27 +0000
Message-ID: <479415.patch.3e1214876010@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/3e1214876010df660d7f0e5c3500bd42fe344589
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../cc/cctag/cmake-install-include-dir.patch  | 11 +++
 .../cc/cctag/cmake-no-apple-rpath.patch       | 26 +++++++
 pkgs/by-name/cc/cctag/package.nix             | 78 +++++++++++++++++++
 .../cctag/cmake-install-include-dir.patch     | 11 ---
 .../cctag/cmake-no-apple-rpath.patch          | 26 -------
 pkgs/development/libraries/cctag/default.nix  | 76 ------------------
 pkgs/top-level/all-packages.nix               |  4 -
 7 files changed, 115 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/cc/cctag/cmake-install-include-dir.patch
 create mode 100644 pkgs/by-name/cc/cctag/cmake-no-apple-rpath.patch
 create mode 100644 pkgs/by-name/cc/cctag/package.nix
 delete mode 100644 pkgs/development/libraries/cctag/cmake-install-include-dir.patch
 delete mode 100644 pkgs/development/libraries/cctag/cmake-no-apple-rpath.patch
 delete mode 100644 pkgs/development/libraries/cctag/default.nix

diff --git a/pkgs/by-name/cc/cctag/cmake-install-include-dir.patch b/pkgs/by-name/cc/cctag/cmake-install-include-dir.patch
new file mode 100644
index 000000000000..ae708e55d3e7
--- /dev/null
+++ b/pkgs/by-name/cc/cctag/cmake-install-include-dir.patch
@@ -0,0 +1,11 @@
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -209,7 +209,7 @@
+   target_include_directories(CCTag
+                            PUBLIC "$<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}>"
+                                   "$<BUILD_INTERFACE:${generated_dir}>"
+-                                  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>"
++                                  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>"
+                            PUBLIC ${Boost_INCLUDE_DIRS} ${OpenCV_INCLUDE_DIRS})
+ 
+   # just for testing
diff --git a/pkgs/by-name/cc/cctag/cmake-no-apple-rpath.patch b/pkgs/by-name/cc/cctag/cmake-no-apple-rpath.patch
new file mode 100644
index 000000000000..5884e39ad651
--- /dev/null
+++ b/pkgs/by-name/cc/cctag/cmake-no-apple-rpath.patch
@@ -0,0 +1,26 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d0e35b6..fc19477 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -96,20 +96,6 @@ endif()
+ # set the path where we can find the findXXX.cmake
+ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} "${PROJECT_SOURCE_DIR}/cmake")
+ 
+-if(APPLE)
+-
+-  # avoid the cmake policy warning about @rpath in MacOSX
+-  cmake_policy(SET CMP0042 NEW)
+-
+-  SET(CMAKE_MACOSX_RPATH TRUE) # initialize the MACOSX_RPATH property on all targets
+-  SET(CMAKE_SKIP_BUILD_RPATH  FALSE) # don't skip the full RPATH for the build tree
+-  # SET(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE) # when building, don't use the install RPATH already
+-  SET(CMAKE_BUILD_WITH_INSTALL_RPATH TRUE) # when building, use the install RPATH already
+-                                           # probably not needed
+-  # SET(CMAKE_INSTALL_RPATH "") # the RPATH to be used when installing
+-  SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE) # LC_RPATH for CUDA and OpenCV etc written into executable
+-endif(APPLE)
+-
+ # FIND BOOST
+ set(BOOST_REQUIRED_COMPONENTS "atomic;chrono;date_time;filesystem;program_options;serialization;system;thread;timer;math_c99")
+ if(WIN32)
+
diff --git a/pkgs/by-name/cc/cctag/package.nix b/pkgs/by-name/cc/cctag/package.nix
new file mode 100644
index 000000000000..37cb19617b65
--- /dev/null
+++ b/pkgs/by-name/cc/cctag/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+
+  cmake,
+  boost,
+  eigen,
+  opencv,
+  onetbb,
+
+  avx2Support ? clangStdenv.hostPlatform.avx2Support,
+}:
+let
+  stdenv = clangStdenv;
+in
+stdenv.mkDerivation rec {
+  pname = "cctag";
+  version = "1.0.4";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "CCTag";
+    rev = "v${version}";
+    hash = "sha256-M35KGTTmwGwXefsFWB2UKAKveUQyZBW7V8ejgOAJpXk=";
+  };
+
+  cmakeFlags = [
+    # Feel free to create a PR to add CUDA support
+    "-DCCTAG_WITH_CUDA=OFF"
+
+    "-DCCTAG_ENABLE_SIMD_AVX2=${if avx2Support then "ON" else "OFF"}"
+
+    "-DCCTAG_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DCCTAG_BUILD_APPS=OFF"
+  ];
+
+  patches = [
+    ./cmake-install-include-dir.patch
+    ./cmake-no-apple-rpath.patch
+  ];
+
+  # darwin boost doesn't have math_c99 libraries
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt --replace-warn ";math_c99" ""
+    substituteInPlace src/CMakeLists.txt --replace-warn "Boost::math_c99" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    onetbb
+  ];
+
+  buildInputs = [
+    boost
+    eigen
+    opencv.cxxdev
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Detection of CCTag markers made up of concentric circles";
+    homepage = "https://cctag.readthedocs.io";
+    downloadPage = "https://github.com/alicevision/CCTag";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/development/libraries/cctag/cmake-install-include-dir.patch b/pkgs/development/libraries/cctag/cmake-install-include-dir.patch
deleted file mode 100644
index ae708e55d3e7..000000000000
--- a/pkgs/development/libraries/cctag/cmake-install-include-dir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -209,7 +209,7 @@
-   target_include_directories(CCTag
-                            PUBLIC "$<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}>"
-                                   "$<BUILD_INTERFACE:${generated_dir}>"
--                                  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>"
-+                                  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>"
-                            PUBLIC ${Boost_INCLUDE_DIRS} ${OpenCV_INCLUDE_DIRS})
- 
-   # just for testing
diff --git a/pkgs/development/libraries/cctag/cmake-no-apple-rpath.patch b/pkgs/development/libraries/cctag/cmake-no-apple-rpath.patch
deleted file mode 100644
index 5884e39ad651..000000000000
--- a/pkgs/development/libraries/cctag/cmake-no-apple-rpath.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index d0e35b6..fc19477 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -96,20 +96,6 @@ endif()
- # set the path where we can find the findXXX.cmake
- set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} "${PROJECT_SOURCE_DIR}/cmake")
- 
--if(APPLE)
--
--  # avoid the cmake policy warning about @rpath in MacOSX
--  cmake_policy(SET CMP0042 NEW)
--
--  SET(CMAKE_MACOSX_RPATH TRUE) # initialize the MACOSX_RPATH property on all targets
--  SET(CMAKE_SKIP_BUILD_RPATH  FALSE) # don't skip the full RPATH for the build tree
--  # SET(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE) # when building, don't use the install RPATH already
--  SET(CMAKE_BUILD_WITH_INSTALL_RPATH TRUE) # when building, use the install RPATH already
--                                           # probably not needed
--  # SET(CMAKE_INSTALL_RPATH "") # the RPATH to be used when installing
--  SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE) # LC_RPATH for CUDA and OpenCV etc written into executable
--endif(APPLE)
--
- # FIND BOOST
- set(BOOST_REQUIRED_COMPONENTS "atomic;chrono;date_time;filesystem;program_options;serialization;system;thread;timer;math_c99")
- if(WIN32)
-
diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
deleted file mode 100644
index 60de365c149e..000000000000
--- a/pkgs/development/libraries/cctag/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  cmake,
-  boost,
-  eigen,
-  opencv,
-  onetbb,
-
-  avx2Support ? stdenv.hostPlatform.avx2Support,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cctag";
-  version = "1.0.4";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "alicevision";
-    repo = "CCTag";
-    rev = "v${version}";
-    hash = "sha256-M35KGTTmwGwXefsFWB2UKAKveUQyZBW7V8ejgOAJpXk=";
-  };
-
-  cmakeFlags = [
-    # Feel free to create a PR to add CUDA support
-    "-DCCTAG_WITH_CUDA=OFF"
-
-    "-DCCTAG_ENABLE_SIMD_AVX2=${if avx2Support then "ON" else "OFF"}"
-
-    "-DCCTAG_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
-    "-DCCTAG_BUILD_APPS=OFF"
-  ];
-
-  patches = [
-    ./cmake-install-include-dir.patch
-    ./cmake-no-apple-rpath.patch
-  ];
-
-  # darwin boost doesn't have math_c99 libraries
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace CMakeLists.txt --replace-warn ";math_c99" ""
-    substituteInPlace src/CMakeLists.txt --replace-warn "Boost::math_c99" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  propagatedBuildInputs = [
-    onetbb
-  ];
-
-  buildInputs = [
-    boost
-    eigen
-    opencv.cxxdev
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Detection of CCTag markers made up of concentric circles";
-    homepage = "https://cctag.readthedocs.io";
-    downloadPage = "https://github.com/alicevision/CCTag";
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ tmarkus ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2227666ee75..f922de41f537 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6645,10 +6645,6 @@ with pkgs;
 
   ormolu = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.ormolu);
 
-  cctag = callPackage ../development/libraries/cctag {
-    stdenv = clangStdenv;
-  };
-
   ceedling = callPackage ../development/tools/ceedling { };
 
   celt = callPackage ../development/libraries/celt { };
