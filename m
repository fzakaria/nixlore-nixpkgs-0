From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] jetbrains.*: move libdbm to new top-level pkg jetbrains-libdbm
Date: Sun, 16 Aug 2026 13:50:12 +0000
Message-ID: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
In-Reply-To: <553326@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326/commits/d31d4cc946cc22f490abb983e264dbc258883f84
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally removes the passthrough of fsnotifier and libdbm from the binary IDEs.
This means the binary IDEs now no longer depend on the source IDE build files.
---
 .../editors/jetbrains/builder/default.nix     |  6 +-
 .../editors/jetbrains/builder/linux.nix       |  4 +-
 .../editors/jetbrains/default.nix             |  3 -
 .../editors/jetbrains/ides/clion.nix          |  4 +-
 .../editors/jetbrains/ides/datagrip.nix       |  4 +-
 .../editors/jetbrains/ides/dataspell.nix      |  4 +-
 .../editors/jetbrains/ides/gateway.nix        |  4 +-
 .../editors/jetbrains/ides/goland.nix         |  4 +-
 .../editors/jetbrains/ides/idea-oss.nix       |  7 +-
 .../editors/jetbrains/ides/idea.nix           |  4 +-
 .../editors/jetbrains/ides/mps.nix            |  4 +-
 .../editors/jetbrains/ides/phpstorm.nix       |  4 +-
 .../editors/jetbrains/ides/pycharm-oss.nix    |  7 +-
 .../editors/jetbrains/ides/pycharm.nix        |  4 +-
 .../editors/jetbrains/ides/rider.nix          |  4 +-
 .../editors/jetbrains/ides/ruby-mine.nix      |  4 +-
 .../editors/jetbrains/ides/rust-rover.nix     |  4 +-
 .../editors/jetbrains/ides/webstorm.nix       |  4 +-
 .../jetbrains/patches/libdbm-headers.patch    | 52 ----------
 .../editors/jetbrains/source/build.nix        | 63 +-----------
 .../by-name/je/jetbrains-libdbm/headers.patch | 52 ++++++++++
 .../je/jetbrains-libdbm/libdbusmenu.nix       | 96 +++++++++++++++++++
 pkgs/by-name/je/jetbrains-libdbm/package.nix  | 68 +++++++++++++
 .../je/jetbrains-libdbm/requires-glib.patch   | 11 +++
 24 files changed, 271 insertions(+), 150 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch
 create mode 100644 pkgs/by-name/je/jetbrains-libdbm/headers.patch
 create mode 100644 pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
 create mode 100644 pkgs/by-name/je/jetbrains-libdbm/package.nix
 create mode 100644 pkgs/by-name/je/jetbrains-libdbm/requires-glib.patch

diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
index b710bb9cc0d9..b177af488630 100644
--- a/pkgs/applications/editors/jetbrains/builder/default.nix
+++ b/pkgs/applications/editors/jetbrains/builder/default.nix
@@ -25,7 +25,7 @@ lib.extendMkDerivation {
       "productShort"
       "buildNumber"
       "wmClass"
-      "libdbm"
+      "jetbrains-libdbm"
       "fsnotifier"
       "extraLdPath"
       "extraWrapperArgs"
@@ -39,7 +39,7 @@ lib.extendMkDerivation {
       buildNumber,
       product,
 
-      libdbm,
+      jetbrains-libdbm,
       fsnotifier,
 
       meta ? { },
@@ -51,7 +51,7 @@ lib.extendMkDerivation {
         inherit
           buildNumber
           product
-          libdbm
+          jetbrains-libdbm
           fsnotifier
           ;
 
diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index cf744d729c4c..51e9eacf0ec0 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -62,7 +62,7 @@ lib.extendMkDerivation {
       productShort ? product,
       wmClass,
 
-      libdbm,
+      jetbrains-libdbm,
       fsnotifier,
 
       extraLdPath ? [ ],
@@ -185,7 +185,7 @@ lib.extendMkDerivation {
         cp -a . $out/$pname
         [[ -f $out/$pname/bin/${loName}.png ]] && ln -s $out/$pname/bin/${loName}.png $out/share/icons/hicolor/128x128/apps/${pname}.png
         [[ -f $out/$pname/bin/${loName}.svg ]] && ln -s $out/$pname/bin/${loName}.svg $out/share/icons/hicolor/scalable/apps/${pname}.svg
-        cp ${libdbm}/lib/libdbm.so $out/$pname/bin/libdbm.so
+        cp ${jetbrains-libdbm}/lib/libdbm.so $out/$pname/bin/libdbm.so
         cp ${fsnotifier}/bin/fsnotifier $out/$pname/bin/fsnotifier
 
         jdk=${jdk.home}
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 0d004327ea5b..ef72555b3072 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -30,14 +30,11 @@ let
 
   _idea-oss = mkSrcIde ./ides/idea-oss.nix { };
 
-  # The binary builds use the same libdbm and fsnotifier as the current idea-oss source build.
   mkBinIde =
     path: extras:
     callPackage path (
       {
         mkJetBrainsProduct = jetbrainsBuilder jetbrains.jdk-no-jcef;
-        libdbm = _idea-oss.libdbm;
-        fsnotifier = _idea-oss.fsnotifier;
       }
       // extras
     );
diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index f9cd822bd322..728d6c883bb9 100644
--- a/pkgs/applications/editors/jetbrains/ides/clion.nix
+++ b/pkgs/applications/editors/jetbrains/ides/clion.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   patchSharedLibs,
   dotnetCorePackages,
@@ -36,7 +36,7 @@ let
   # update-script-end: urls
 in
 (mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "clion";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/datagrip.nix b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
index a7be622c29ee..d71bacde35ef 100644
--- a/pkgs/applications/editors/jetbrains/ides/datagrip.nix
+++ b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
 
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "datagrip";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/dataspell.nix b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
index b37ebb6e76d2..7d8801e3aa61 100644
--- a/pkgs/applications/editors/jetbrains/ides/dataspell.nix
+++ b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   libgcc,
   runCommand,
@@ -29,7 +29,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "dataspell";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/gateway.nix b/pkgs/applications/editors/jetbrains/ides/gateway.nix
index 975da1d53b71..d69ba08f88f6 100644
--- a/pkgs/applications/editors/jetbrains/ides/gateway.nix
+++ b/pkgs/applications/editors/jetbrains/ides/gateway.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   libgcc,
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "gateway";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index 685acc45b6ad..3c3bfd2ad668 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   libgcc,
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 (mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "goland";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index 4eb704ac3204..27ba027c971b 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -1,4 +1,5 @@
 {
+  fsnotifier,
   lib,
   mkJetBrainsProduct,
   mkJetBrainsSource,
@@ -36,13 +37,13 @@ let
   };
 in
 mkJetBrainsProduct {
-  inherit src;
+  inherit src fsnotifier;
   inherit (src)
     version
     buildNumber
-    libdbm
-    fsnotifier
     ;
+  # this is jetbrains-libdbm but using the sources from the IDE build.
+  jetbrains-libdbm = src.libdbm;
 
   pname = "idea-oss";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/idea.nix b/pkgs/applications/editors/jetbrains/ides/idea.nix
index 26c636b48eae..d47883247f52 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   maven,
   zlib,
@@ -30,7 +30,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "idea";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/mps.nix b/pkgs/applications/editors/jetbrains/ides/mps.nix
index f8f1ee9bbae4..f440d9e3aa75 100644
--- a/pkgs/applications/editors/jetbrains/ides/mps.nix
+++ b/pkgs/applications/editors/jetbrains/ides/mps.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
 
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "mps";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
index dbf0e2c9d2fd..a445f90ca698 100644
--- a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   musl,
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "phpstorm";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index 68c8bd2b3357..0b46b66d07b6 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -1,4 +1,5 @@
 {
+  fsnotifier,
   lib,
   mkJetBrainsProduct,
   mkJetBrainsSource,
@@ -35,13 +36,13 @@ let
   };
 in
 (mkJetBrainsProduct {
-  inherit src;
+  inherit src fsnotifier;
   inherit (src)
     version
     buildNumber
-    libdbm
-    fsnotifier
     ;
+  # this is jetbrains-libdbm but using the sources from the IDE build.
+  jetbrains-libdbm = src.libdbm;
 
   pname = "pycharm-oss";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index be498c739177..0e3419109f89 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   pyCharmCommonOverrides,
   musl,
@@ -28,7 +28,7 @@ let
   # update-script-end: urls
 in
 (mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "pycharm";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 7f27bbce2fcf..ee893e6520ac 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   patchSharedLibs,
   openssl,
@@ -39,7 +39,7 @@ let
   # update-script-end: urls
 in
 (mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "rider";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
index b6f47e68be3b..3c39095a70b4 100644
--- a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
+++ b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   musl,
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "ruby-mine";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
index 2b70b8385522..58ac4cd4b307 100644
--- a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   patchSharedLibs,
   python3,
@@ -33,7 +33,7 @@ let
   # update-script-end: urls
 in
 (mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "rust-rover";
 
diff --git a/pkgs/applications/editors/jetbrains/ides/webstorm.nix b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
index 76cf60de76fe..4ac14ac9289d 100644
--- a/pkgs/applications/editors/jetbrains/ides/webstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   mkJetBrainsProduct,
-  libdbm,
+  jetbrains-libdbm,
   fsnotifier,
   musl,
 }:
@@ -27,7 +27,7 @@ let
   # update-script-end: urls
 in
 mkJetBrainsProduct {
-  inherit libdbm fsnotifier;
+  inherit jetbrains-libdbm fsnotifier;
 
   pname = "webstorm";
 
diff --git a/pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch b/pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch
deleted file mode 100644
index 8c7805ff6bfd..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch
+++ /dev/null
@@ -1,52 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -2,7 +2,7 @@
- project(dbm)
- 
- include(CheckCXXSourceCompiles)
--include (CheckCXXCompilerFlag)
-+include(CheckCXXCompilerFlag)
- 
- check_cxx_compiler_flag(-fvisibility=hidden __DBUSMENU_HAVE_GCC_VISIBILITY)
- if (__DBUSMENU_HAVE_GCC_VISIBILITY AND NOT WIN32)
-@@ -19,27 +19,13 @@
-     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall")
- endif (__DBUSMENU_HAVE_W_ALL)
- 
--
--find_library(LIB_GLIB NAMES glib libglib libglib-2.0.so.0)
--MESSAGE("LIB_GLIB: " ${LIB_GLIB})
--
--find_library(LIB_GIO NAMES libgio-2.0.so.0)
--MESSAGE("LIB_GIO: " ${LIB_GIO})
--
--find_library(LIB_GOBJ NAMES libgobject-2.0.so.0)
--MESSAGE("LIB_GOBJ: " ${LIB_GOBJ})
-+find_package(PkgConfig REQUIRED)
-+pkg_search_module(GLIB REQUIRED glib-2.0)
-+pkg_search_module(LIBDBUSMENU REQUIRED dbusmenu-glib-0.4)
- 
- # use patched library, you may build it from https://github.com/JetBrains/libdbusmenu
- set(LIB_DBUSMENU "${PROJECT_SOURCE_DIR}/libdbusmenu-glib.a")
- 
--set(GLIB_INCLUDE_DIRS /usr/include/glib-2.0 /usr/lib64/glib-2.0/include)
--set(DBUSMENU_GLIB_INCLUDE_DIRS /usr/include/libdbusmenu-glib-0.4)
--
--include_directories(
--        ${GLIB_INCLUDE_DIRS}
--        ${DBUSMENU_GLIB_INCLUDE_DIRS}
--)
--
- set(CMAKE_C_STANDARD 11)
- set(CMAKE_C_FLAGS "-std=gnu99 ${CMAKE_C_FLAGS}")
- set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++11")
-@@ -47,7 +33,8 @@
- set(SOURCE_FILES DbusMenuWrapper.c)
- 
- add_library(dbm SHARED ${SOURCE_FILES})
--target_link_libraries(dbm ${LIB_GLIB} ${LIB_GIO} ${LIB_DBUSMENU} ${LIB_GOBJ})
-+target_link_libraries(dbm ${LIB_DBUSMENU} ${GLIB_LDFLAGS})
-+include_directories(dbm ${GLIB_INCLUDE_DIRS} ${LIBDBUSMENU_INCLUDE_DIRS})
- 
- if (TESTS_ENABLED)
-   find_library(LIB_GTK NAMES libgtk-3.so)
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index aac0fa6f5140..f8bfd8eaa010 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -6,23 +6,18 @@
   linkFarm,
   makeWrapper,
   runCommand,
-  stdenv,
   stdenvNoCC,
   rustPlatform,
   callPackage,
 
   ant,
-  cmake,
   fsnotifier,
-  glib,
   glibc,
   jetbrains,
+  jetbrains-libdbm,
   kotlin,
-  libdbusmenu,
   maven,
   p7zip,
-  pkg-config,
-  libx11,
 }:
 {
   version,
@@ -67,59 +62,11 @@ let
     cp -r ${androidSrc} $out/android
   '';
 
-  libdbusmenu-jb = libdbusmenu.overrideAttrs (old: {
-    version = "jetbrains-fork";
-    src = fetchFromGitHub {
-      owner = "jetbrains";
-      repo = "libdbusmenu";
-      rev = "d8a49303f908a272e6670b7cee65a2ba7c447875";
-      hash = "sha256-u87ZgbfeCPJ0qG8gsom3gFaZxbS5NcHEodb0EVakk60=";
-    };
-    configureFlags = old.configureFlags ++ [
-      "--enable-static"
-    ];
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/lib
-      cp libdbusmenu-glib/.libs/libdbusmenu-glib.a $out/lib
-
-      runHook postInstall
-    '';
+  # Use the libdbm version in our src.
+  libdbm = jetbrains-libdbm.overrideAttrs (finalAttrs: {
+    inherit src version;
   });
 
-  libdbm = stdenv.mkDerivation {
-    pname = "libdbm";
-    version = buildNumber;
-    nativeBuildInputs = [
-      cmake
-      pkg-config
-    ];
-    buildInputs = [
-      glib
-      libx11
-      libdbusmenu
-    ];
-    inherit src;
-    sourceRoot = "${src.name}/native/LinuxGlobalMenu";
-    patches = [ ../patches/libdbm-headers.patch ];
-    postPatch = ''
-      # Fix the build with CMake 4.
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'cmake_minimum_required(VERSION 2.6.0)' 'cmake_minimum_required(VERSION 3.10)'
-      cp ${libdbusmenu-jb}/lib/libdbusmenu-glib.a libdbusmenu-glib.a
-    '';
-    passthru.patched-libdbusmenu = libdbusmenu-jb;
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/lib
-      mv libdbm.so $out/lib/libdbm.so
-
-      runHook postInstall
-    '';
-  };
-
   restarter = rustPlatform.buildRustPackage {
     pname = "restarter";
     version = buildNumber;
@@ -316,8 +263,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit
       version
       buildNumber
+      # this is jetbrains-libdbm but using the sources from the IDE build.
       libdbm
-      fsnotifier
       jps-bootstrap
       ;
   };
diff --git a/pkgs/by-name/je/jetbrains-libdbm/headers.patch b/pkgs/by-name/je/jetbrains-libdbm/headers.patch
new file mode 100644
index 000000000000..8c7805ff6bfd
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-libdbm/headers.patch
@@ -0,0 +1,52 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -2,7 +2,7 @@
+ project(dbm)
+ 
+ include(CheckCXXSourceCompiles)
+-include (CheckCXXCompilerFlag)
++include(CheckCXXCompilerFlag)
+ 
+ check_cxx_compiler_flag(-fvisibility=hidden __DBUSMENU_HAVE_GCC_VISIBILITY)
+ if (__DBUSMENU_HAVE_GCC_VISIBILITY AND NOT WIN32)
+@@ -19,27 +19,13 @@
+     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall")
+ endif (__DBUSMENU_HAVE_W_ALL)
+ 
+-
+-find_library(LIB_GLIB NAMES glib libglib libglib-2.0.so.0)
+-MESSAGE("LIB_GLIB: " ${LIB_GLIB})
+-
+-find_library(LIB_GIO NAMES libgio-2.0.so.0)
+-MESSAGE("LIB_GIO: " ${LIB_GIO})
+-
+-find_library(LIB_GOBJ NAMES libgobject-2.0.so.0)
+-MESSAGE("LIB_GOBJ: " ${LIB_GOBJ})
++find_package(PkgConfig REQUIRED)
++pkg_search_module(GLIB REQUIRED glib-2.0)
++pkg_search_module(LIBDBUSMENU REQUIRED dbusmenu-glib-0.4)
+ 
+ # use patched library, you may build it from https://github.com/JetBrains/libdbusmenu
+ set(LIB_DBUSMENU "${PROJECT_SOURCE_DIR}/libdbusmenu-glib.a")
+ 
+-set(GLIB_INCLUDE_DIRS /usr/include/glib-2.0 /usr/lib64/glib-2.0/include)
+-set(DBUSMENU_GLIB_INCLUDE_DIRS /usr/include/libdbusmenu-glib-0.4)
+-
+-include_directories(
+-        ${GLIB_INCLUDE_DIRS}
+-        ${DBUSMENU_GLIB_INCLUDE_DIRS}
+-)
+-
+ set(CMAKE_C_STANDARD 11)
+ set(CMAKE_C_FLAGS "-std=gnu99 ${CMAKE_C_FLAGS}")
+ set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++11")
+@@ -47,7 +33,8 @@
+ set(SOURCE_FILES DbusMenuWrapper.c)
+ 
+ add_library(dbm SHARED ${SOURCE_FILES})
+-target_link_libraries(dbm ${LIB_GLIB} ${LIB_GIO} ${LIB_DBUSMENU} ${LIB_GOBJ})
++target_link_libraries(dbm ${LIB_DBUSMENU} ${GLIB_LDFLAGS})
++include_directories(dbm ${GLIB_INCLUDE_DIRS} ${LIBDBUSMENU_INCLUDE_DIRS})
+ 
+ if (TESTS_ENABLED)
+   find_library(LIB_GTK NAMES libgtk-3.so)
diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
new file mode 100644
index 000000000000..c34197b81b9f
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
@@ -0,0 +1,96 @@
+{
+  dbus-glib,
+  fetchFromGitHub,
+  file,
+  glib,
+  gobject-introspection,
+  intltool,
+  json-glib,
+  lib,
+  pkg-config,
+  stdenv,
+  vala,
+}:
+# This is directly based on ../../li/libdbusmenu .
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdbusmenu-glib";
+  version = "16.04.0-jetbrains-fork-2022-05-18";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jetbrains";
+    repo = "libdbusmenu";
+    rev = "d8a49303f908a272e6670b7cee65a2ba7c447875";
+    hash = "sha256-u87ZgbfeCPJ0qG8gsom3gFaZxbS5NcHEodb0EVakk60=";
+  };
+
+  nativeBuildInputs = [
+    vala
+    pkg-config
+    intltool
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    dbus-glib
+    json-glib
+  ];
+
+  patches = [
+    ./requires-glib.patch
+  ];
+
+  postPatch = ''
+    for f in {configure,ltmain.sh,m4/libtool.m4}; do
+      substituteInPlace $f \
+        --replace /usr/bin/file ${file}/bin/file
+    done
+  '';
+
+  preConfigure = ''
+    export HAVE_VALGRIND_TRUE="#"
+    export HAVE_VALGRIND_FALSE=""
+  '';
+
+  configureFlags = [
+    "CFLAGS=-Wno-error"
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--disable-gtk"
+    "--disable-dumper"
+    "--disable-scrollkeeper"
+    # jb:
+    "--enable-static"
+  ];
+
+  doCheck = false;
+
+  installFlags = [
+    "sysconfdir=${placeholder "out"}/etc"
+    "localstatedir=\${TMPDIR}"
+    "typelibdir=${placeholder "out"}/lib/girepository-1.0"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib
+    cp libdbusmenu-glib/.libs/libdbusmenu-glib.a $out/lib
+  '';
+
+  meta = {
+    description = "Library for passing menu structures across DBus";
+    homepage = "https://launchpad.net/dbusmenu";
+    license = with lib.licenses; [
+      gpl3
+      lgpl21
+      lgpl3
+    ];
+    pkgConfigModules = [
+      "dbusmenu-glib-0.4"
+      "dbusmenu-jsonloader-0.4"
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/je/jetbrains-libdbm/package.nix b/pkgs/by-name/je/jetbrains-libdbm/package.nix
new file mode 100644
index 000000000000..346f4e41ac05
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-libdbm/package.nix
@@ -0,0 +1,68 @@
+{
+  callPackage,
+  cmake,
+  fetchFromGitHub,
+  glib,
+  lib,
+  libx11,
+  pkg-config,
+  stdenv,
+}:
+let
+  libdbusmenu-jb = callPackage ./libdbusmenu.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jetbrains-libdbm";
+  # nixpkgs-update: no auto update
+  # In practice this package does not need to be regularly updated,
+  # at the time of writing the last change was 4 years ago.
+  # Check before updating.
+  version = "2025.3.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jetbrains";
+    repo = "intellij-community";
+    tag = "idea/${finalAttrs.version}";
+    hash = "sha256-5rPaXIGOeWY9tcHRs5p376kgo4EbUtEltwcmNpPSsM8=";
+  };
+  sourceRoot = "source/native/LinuxGlobalMenu";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libx11
+    libdbusmenu-jb
+  ];
+
+  patches = [ ./headers.patch ];
+  postPatch = ''
+    # Fix the build with CMake 4.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 2.6.0)' 'cmake_minimum_required(VERSION 3.10)'
+    cp ${libdbusmenu-jb}/lib/libdbusmenu-glib.a libdbusmenu-glib.a
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    mv libdbm.so $out/lib/libdbm.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "libdbusmenu wrapper by JetBrains for their IDEs";
+    homepage = "https://github.com/JetBrains/intellij-community/tree/master/native/LinuxGlobalMenu";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.jetbrains ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/je/jetbrains-libdbm/requires-glib.patch b/pkgs/by-name/je/jetbrains-libdbm/requires-glib.patch
new file mode 100644
index 000000000000..53cad2cf018f
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-libdbm/requires-glib.patch
@@ -0,0 +1,11 @@
+--- a/libdbusmenu-glib/dbusmenu-glib-0.4.pc.in
++++ b/libdbusmenu-glib/dbusmenu-glib-0.4.pc.in
+@@ -5,7 +5,7 @@
+ includedir=@includedir@
+
+ Cflags: -I${includedir}/libdbusmenu-glib-0.4
+-Requires:
++Requires: glib-2.0
+ Libs: -L${libdir} -ldbusmenu-glib
+
+ Name: libdbusmenu-glib
