From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] soi: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:26 +0000
Message-ID: <455402.patch.4dc22b276cce@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/4dc22b276cceb42866327d92909e06635587241a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soi/cmake-4-build.patch | 60 +++++++++++++++++++++++++
 pkgs/by-name/so/soi/package.nix         | 52 +++++++++++++++++++++
 pkgs/games/soi/cmake-4-build.patch      | 60 -------------------------
 pkgs/games/soi/default.nix              | 52 ---------------------
 pkgs/top-level/all-packages.nix         |  4 --
 5 files changed, 112 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/so/soi/cmake-4-build.patch
 create mode 100644 pkgs/by-name/so/soi/package.nix
 delete mode 100644 pkgs/games/soi/cmake-4-build.patch
 delete mode 100644 pkgs/games/soi/default.nix

diff --git a/pkgs/by-name/so/soi/cmake-4-build.patch b/pkgs/by-name/so/soi/cmake-4-build.patch
new file mode 100644
index 000000000000..e0d18c3a70cd
--- /dev/null
+++ b/pkgs/by-name/so/soi/cmake-4-build.patch
@@ -0,0 +1,60 @@
+diff --git i/CMakeLists.txt w/CMakeLists.txt
+index 1298088..73a5c2d 100644
+--- i/CMakeLists.txt
++++ w/CMakeLists.txt
+@@ -1,11 +1,11 @@
+ #CMake script for Spheres of Influence
+ #Run 'cmake <source_directory>' to generate a makefile
+-cmake_minimum_required(VERSION 2.6)
++cmake_minimum_required(VERSION 3.10)
+ 
+ #definitions
+ set(PROJECT_NAME "Spheres\ of\ Influence")
+ set(APP_NAME soi)
+-set(PROJECT_VERSION 0 1 2)
++set(PROJECT_VERSION "0.1.2")
+ set(DESCRIPTION "A physics-based 3D puzzle game")
+ set(README README.txt)
+ set(LICENSE ${README})
+@@ -52,7 +52,7 @@ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH}
+     "${CMAKE_SOURCE_DIR}/${EXTRA_MODULES_IN}")
+ 
+ #declare the project
+-project(${PROJECT_NAME})
++project(${PROJECT_NAME} VERSION ${PROJECT_VERSION})
+ 
+ #grab source files
+ file(GLOB_RECURSE HEADERS ${CMAKE_SOURCE_DIR}/src/*.h)
+@@ -105,18 +105,13 @@ endif()
+ #declare the target program
+ add_executable(${APP_NAME} ${SOURCES} ${EXTRA_SOURCES} ${HEADERS})
+ 
+-#extract the proper versioning breakdown
+-list(GET PROJECT_VERSION 0 VERSION_MAJOR )
+-list(GET PROJECT_VERSION 1 VERSION_MINOR )
+-list(GET PROJECT_VERSION 2 VERSION_PATCH )
+-
+ #add some useful preprocessor defines
+ set_property(
+     TARGET ${APP_NAME} PROPERTY COMPILE_DEFINITIONS
+     ${COMPILEDEFS}
+ #     PROJECT_NAME="${PROJECT_NAME}"
+ #     AUTHOR_NAMES="${AUTHORS}"
+-#     PROJECT_VERSION="${VERSION_MAJOR}.${VERSION_MINOR}.${VERSION_PATCH}"
++#     PROJECT_VERSION="${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${PROJECT_VERSION_PATCH}"
+ )
+ 
+ #pass on the flags
+@@ -168,9 +163,9 @@ set(CPACK_PACKAGE_INSTALL_DIRECTORY ${PROJECT_NAME})
+ set(CPACK_PACKAGE_DESCRIPTION_FILE ${README})
+ set(CPACK_PACKAGE_DESCRIPTION_SUMMARY ${DESCRIPTION})
+ set(CPACK_PACKAGE_DESCRIPTION ${DESCRIPTION})
+-set(CPACK_PACKAGE_VERSION_MAJOR ${VERSION_MAJOR})
+-set(CPACK_PACKAGE_VERSION_MINOR ${VERSION_MINOR})
+-set(CPACK_PACKAGE_VERSION_PATCH ${VERSION_PATCH})
++set(CPACK_PACKAGE_PROJECT_VERSION_MAJOR ${PROJECT_VERSION_MAJOR})
++set(CPACK_PACKAGE_PROJECT_VERSION_MINOR ${PROJECT_VERSION_MINOR})
++set(CPACK_PACKAGE_PROJECT_VERSION_PATCH ${PROJECT_VERSION_PATCH})
+ #set(CPACK_PACKAGE_EXECUTABLES "${APP_NAME}";${PROJECT_NAME})
+ set(CPACK_RESOURCE_FILE_README ${README})
+ set(CPACK_RESOURCE_FILE_LICENSE ${CMAKE_SOURCE_DIR}/${LICENSE})
diff --git a/pkgs/by-name/so/soi/package.nix b/pkgs/by-name/so/soi/package.nix
new file mode 100644
index 000000000000..fdf1a2995284
--- /dev/null
+++ b/pkgs/by-name/so/soi/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  boost,
+  eigen2,
+  lua5_1,
+  luabind,
+  libGLU,
+  libGL,
+  SDL,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soi";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/soi/Spheres%20of%20Influence-${finalAttrs.version}-Source.tar.bz2";
+    name = "soi-${finalAttrs.version}.tar.bz2";
+    sha256 = "03c3wnvhd42qh8mi68lybf8nv6wzlm1nx16d6pdcn2jzgx1j2lzd";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost
+    lua5_1
+    luabind
+    libGLU
+    libGL
+    SDL
+  ];
+
+  cmakeFlags = [
+    "-DEIGEN_INCLUDE_DIR=${eigen2}/include/eigen2"
+    "-DLUABIND_LIBRARY=${luabind}/lib/libluabind09.a"
+  ];
+
+  # CMake 2.6 is deprecated and is no longer supported by CMake > 4
+  # https://github.com/NixOS/nixpkgs/issues/445447
+  patches = [ ./cmake-4-build.patch ];
+
+  meta = {
+    description = "Physics-based puzzle game";
+    mainProgram = "soi";
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.free;
+    downloadPage = "https://sourceforge.net/projects/soi/files/";
+  };
+})
diff --git a/pkgs/games/soi/cmake-4-build.patch b/pkgs/games/soi/cmake-4-build.patch
deleted file mode 100644
index e0d18c3a70cd..000000000000
--- a/pkgs/games/soi/cmake-4-build.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-diff --git i/CMakeLists.txt w/CMakeLists.txt
-index 1298088..73a5c2d 100644
---- i/CMakeLists.txt
-+++ w/CMakeLists.txt
-@@ -1,11 +1,11 @@
- #CMake script for Spheres of Influence
- #Run 'cmake <source_directory>' to generate a makefile
--cmake_minimum_required(VERSION 2.6)
-+cmake_minimum_required(VERSION 3.10)
- 
- #definitions
- set(PROJECT_NAME "Spheres\ of\ Influence")
- set(APP_NAME soi)
--set(PROJECT_VERSION 0 1 2)
-+set(PROJECT_VERSION "0.1.2")
- set(DESCRIPTION "A physics-based 3D puzzle game")
- set(README README.txt)
- set(LICENSE ${README})
-@@ -52,7 +52,7 @@ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH}
-     "${CMAKE_SOURCE_DIR}/${EXTRA_MODULES_IN}")
- 
- #declare the project
--project(${PROJECT_NAME})
-+project(${PROJECT_NAME} VERSION ${PROJECT_VERSION})
- 
- #grab source files
- file(GLOB_RECURSE HEADERS ${CMAKE_SOURCE_DIR}/src/*.h)
-@@ -105,18 +105,13 @@ endif()
- #declare the target program
- add_executable(${APP_NAME} ${SOURCES} ${EXTRA_SOURCES} ${HEADERS})
- 
--#extract the proper versioning breakdown
--list(GET PROJECT_VERSION 0 VERSION_MAJOR )
--list(GET PROJECT_VERSION 1 VERSION_MINOR )
--list(GET PROJECT_VERSION 2 VERSION_PATCH )
--
- #add some useful preprocessor defines
- set_property(
-     TARGET ${APP_NAME} PROPERTY COMPILE_DEFINITIONS
-     ${COMPILEDEFS}
- #     PROJECT_NAME="${PROJECT_NAME}"
- #     AUTHOR_NAMES="${AUTHORS}"
--#     PROJECT_VERSION="${VERSION_MAJOR}.${VERSION_MINOR}.${VERSION_PATCH}"
-+#     PROJECT_VERSION="${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${PROJECT_VERSION_PATCH}"
- )
- 
- #pass on the flags
-@@ -168,9 +163,9 @@ set(CPACK_PACKAGE_INSTALL_DIRECTORY ${PROJECT_NAME})
- set(CPACK_PACKAGE_DESCRIPTION_FILE ${README})
- set(CPACK_PACKAGE_DESCRIPTION_SUMMARY ${DESCRIPTION})
- set(CPACK_PACKAGE_DESCRIPTION ${DESCRIPTION})
--set(CPACK_PACKAGE_VERSION_MAJOR ${VERSION_MAJOR})
--set(CPACK_PACKAGE_VERSION_MINOR ${VERSION_MINOR})
--set(CPACK_PACKAGE_VERSION_PATCH ${VERSION_PATCH})
-+set(CPACK_PACKAGE_PROJECT_VERSION_MAJOR ${PROJECT_VERSION_MAJOR})
-+set(CPACK_PACKAGE_PROJECT_VERSION_MINOR ${PROJECT_VERSION_MINOR})
-+set(CPACK_PACKAGE_PROJECT_VERSION_PATCH ${PROJECT_VERSION_PATCH})
- #set(CPACK_PACKAGE_EXECUTABLES "${APP_NAME}";${PROJECT_NAME})
- set(CPACK_RESOURCE_FILE_README ${README})
- set(CPACK_RESOURCE_FILE_LICENSE ${CMAKE_SOURCE_DIR}/${LICENSE})
diff --git a/pkgs/games/soi/default.nix b/pkgs/games/soi/default.nix
deleted file mode 100644
index d46f093092e1..000000000000
--- a/pkgs/games/soi/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  boost,
-  eigen2,
-  lua,
-  luabind,
-  libGLU,
-  libGL,
-  SDL,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "soi";
-  version = "0.1.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/soi/Spheres%20of%20Influence-${version}-Source.tar.bz2";
-    name = "${pname}-${version}.tar.bz2";
-    sha256 = "03c3wnvhd42qh8mi68lybf8nv6wzlm1nx16d6pdcn2jzgx1j2lzd";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    boost
-    lua
-    luabind
-    libGLU
-    libGL
-    SDL
-  ];
-
-  cmakeFlags = [
-    "-DEIGEN_INCLUDE_DIR=${eigen2}/include/eigen2"
-    "-DLUABIND_LIBRARY=${luabind}/lib/libluabind09.a"
-  ];
-
-  # CMake 2.6 is deprecated and is no longer supported by CMake > 4
-  # https://github.com/NixOS/nixpkgs/issues/445447
-  patches = [ ./cmake-4-build.patch ];
-
-  meta = with lib; {
-    description = "Physics-based puzzle game";
-    mainProgram = "soi";
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-    license = licenses.free;
-    downloadPage = "https://sourceforge.net/projects/soi/files/";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6395d07aee7..9aa120f61dbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13341,10 +13341,6 @@ with pkgs;
   # get binaries without data built by Hydra
   simutrans_binaries = lowPrio simutrans.binaries;
 
-  soi = callPackage ../games/soi {
-    lua = lua5_1;
-  };
-
   steam-run = steam.run;
   steam-run-free = steam.run-free;
 
