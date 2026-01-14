From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] huggle: 3.4.13 -> 3.4.14, move to qt6
Date: Wed, 14 Jan 2026 23:21:20 +0000
Message-ID: <480196.patch.98a01c4e415e@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/98a01c4e415e5bb6eb78b5bbc452e590fab26072
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/huggle/00-remove-third-party.patch   | 14 ----
 .../misc/huggle/01-extensions.patch           | 13 ----
 pkgs/applications/misc/huggle/default.nix     | 74 -------------------
 .../hu/huggle/00-remove-third-party.patch     | 14 ++++
 pkgs/by-name/hu/huggle/01-extensions.patch    | 13 ++++
 pkgs/by-name/hu/huggle/package.nix            | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 101 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/misc/huggle/00-remove-third-party.patch
 delete mode 100644 pkgs/applications/misc/huggle/01-extensions.patch
 delete mode 100644 pkgs/applications/misc/huggle/default.nix
 create mode 100644 pkgs/by-name/hu/huggle/00-remove-third-party.patch
 create mode 100644 pkgs/by-name/hu/huggle/01-extensions.patch
 create mode 100644 pkgs/by-name/hu/huggle/package.nix

diff --git a/pkgs/applications/misc/huggle/00-remove-third-party.patch b/pkgs/applications/misc/huggle/00-remove-third-party.patch
deleted file mode 100644
index 9d7b80063af8..000000000000
--- a/pkgs/applications/misc/huggle/00-remove-third-party.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index b7530e8f..af94a62d 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -59,8 +59,7 @@ if(NOT MINGW AND WIN32)
-     set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_CURRENT_BINARY_DIR}/Debug)
- endif()
- 
--add_subdirectory(3rd/libirc/libirc libirc)
--add_subdirectory(3rd/libirc/libircclient libircclient)
-+include_directories(@libirc_includes@)
- 
- # YAML
- find_package(YAML-CPP 0.6.3 QUIET)
diff --git a/pkgs/applications/misc/huggle/01-extensions.patch b/pkgs/applications/misc/huggle/01-extensions.patch
deleted file mode 100644
index aa36bb0356f7..000000000000
--- a/pkgs/applications/misc/huggle/01-extensions.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/huggle_core/definitions_prod.hpp b/src/huggle_core/definitions_prod.hpp
-index 1fc5b1fb..17881ade 100644
---- a/src/huggle_core/definitions_prod.hpp
-+++ b/src/huggle_core/definitions_prod.hpp
-@@ -216,7 +216,7 @@ namespace std { typedef decltype(nullptr) nullptr_t; }
-     #define HUGGLE_GLOBAL_EXTENSION_PATH            QCoreApplication::applicationDirPath() + "/extensions"
- #elif defined __linux__
-     #define HUGGLE_UPDATER_PLATFORM_TYPE            "linux"
--    #define HUGGLE_GLOBAL_EXTENSION_PATH            "/usr/local/share/huggle/extensions"
-+    #define HUGGLE_GLOBAL_EXTENSION_PATH            "@out@/share/huggle/extensions"
- #elif defined HUGGLE_WIN
-     // This is needed by yaml cpp library, otherwise it won't build with MSVC
-     #define YAML_CPP_DLL
diff --git a/pkgs/applications/misc/huggle/default.nix b/pkgs/applications/misc/huggle/default.nix
deleted file mode 100644
index 59d375ed1cf9..000000000000
--- a/pkgs/applications/misc/huggle/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  ncurses,
-  which,
-  cmake,
-  wrapQtAppsHook,
-  qtwebengine,
-  yaml-cpp,
-  libirc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "huggle";
-  version = "3.4.13";
-
-  src = fetchFromGitHub {
-    owner = "huggle";
-    repo = "huggle3-qt-lx";
-    rev = version;
-    sha256 = "sha256-f7Oo6x262Ju9KY8f/xjm9gL6I1fRCaDsQWGWJMUNUfY=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    pkg-config
-    which
-    cmake
-  ];
-  buildInputs = [
-    ncurses
-    yaml-cpp
-    qtwebengine
-    libirc
-  ];
-
-  patches = [
-    ./00-remove-third-party.patch
-    ./01-extensions.patch
-  ];
-  postPatch = ''
-    rm -r src/3rd
-    echo ${version} > src/huggle_core/version.txt
-    substituteInPlace src/huggle_core/definitions_prod.hpp --subst-var out
-    substituteInPlace src/CMakeLists.txt --replace '@libirc_includes@' '${libirc.out}'
-  '';
-
-  cmakeBuildType = "None";
-
-  cmakeFlags = [
-    "-S"
-    "/build/source/src"
-    "-DINSTALL_DATA_DIR=bin"
-    "-DQT5_BUILD=ON"
-    "-DWEB_ENGINE=ON"
-    "-DBUILD_SHARED_LIBS=OFF"
-    "-Wno-dev"
-    "-DHUGGLE_EXT=TRUE"
-  ];
-
-  installTargets = [ "install" ];
-
-  meta = {
-    description = "Anti-vandalism tool for use on MediaWiki-based projects";
-    mainProgram = "huggle";
-    homepage = "https://github.com/huggle/huggle3-qt-lx";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.fee1-dead ];
-    platforms = lib.platforms.x86_64;
-  };
-}
diff --git a/pkgs/by-name/hu/huggle/00-remove-third-party.patch b/pkgs/by-name/hu/huggle/00-remove-third-party.patch
new file mode 100644
index 000000000000..9d7b80063af8
--- /dev/null
+++ b/pkgs/by-name/hu/huggle/00-remove-third-party.patch
@@ -0,0 +1,14 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index b7530e8f..af94a62d 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -59,8 +59,7 @@ if(NOT MINGW AND WIN32)
+     set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_CURRENT_BINARY_DIR}/Debug)
+ endif()
+ 
+-add_subdirectory(3rd/libirc/libirc libirc)
+-add_subdirectory(3rd/libirc/libircclient libircclient)
++include_directories(@libirc_includes@)
+ 
+ # YAML
+ find_package(YAML-CPP 0.6.3 QUIET)
diff --git a/pkgs/by-name/hu/huggle/01-extensions.patch b/pkgs/by-name/hu/huggle/01-extensions.patch
new file mode 100644
index 000000000000..aa36bb0356f7
--- /dev/null
+++ b/pkgs/by-name/hu/huggle/01-extensions.patch
@@ -0,0 +1,13 @@
+diff --git a/src/huggle_core/definitions_prod.hpp b/src/huggle_core/definitions_prod.hpp
+index 1fc5b1fb..17881ade 100644
+--- a/src/huggle_core/definitions_prod.hpp
++++ b/src/huggle_core/definitions_prod.hpp
+@@ -216,7 +216,7 @@ namespace std { typedef decltype(nullptr) nullptr_t; }
+     #define HUGGLE_GLOBAL_EXTENSION_PATH            QCoreApplication::applicationDirPath() + "/extensions"
+ #elif defined __linux__
+     #define HUGGLE_UPDATER_PLATFORM_TYPE            "linux"
+-    #define HUGGLE_GLOBAL_EXTENSION_PATH            "/usr/local/share/huggle/extensions"
++    #define HUGGLE_GLOBAL_EXTENSION_PATH            "@out@/share/huggle/extensions"
+ #elif defined HUGGLE_WIN
+     // This is needed by yaml cpp library, otherwise it won't build with MSVC
+     #define YAML_CPP_DLL
diff --git a/pkgs/by-name/hu/huggle/package.nix b/pkgs/by-name/hu/huggle/package.nix
new file mode 100644
index 000000000000..70455ca0f352
--- /dev/null
+++ b/pkgs/by-name/hu/huggle/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  ncurses,
+  which,
+  cmake,
+  qt6,
+  yaml-cpp,
+  libirc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "huggle";
+  version = "3.4.14";
+
+  src = fetchFromGitHub {
+    owner = "huggle";
+    repo = "huggle3-qt-lx";
+    rev = version;
+    hash = "sha256-obArs5NqjHbuWv+zNGAuulHQz6MUIejRqNvg2l5eZxc=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pkg-config
+    which
+    cmake
+  ];
+  buildInputs = [
+    ncurses
+    yaml-cpp
+    qt6.qtmultimedia
+    qt6.qtwebengine
+    libirc
+  ];
+
+  patches = [
+    ./00-remove-third-party.patch
+    ./01-extensions.patch
+  ];
+  postPatch = ''
+    rm -r src/3rd
+    echo ${version} > src/huggle_core/version.txt
+    substituteInPlace src/huggle_core/definitions_prod.hpp --subst-var out
+    substituteInPlace src/CMakeLists.txt --replace '@libirc_includes@' '${libirc.out}'
+  '';
+
+  cmakeBuildType = "None";
+
+  cmakeFlags = [
+    "-S"
+    "/build/source/src"
+    "-DINSTALL_DATA_DIR=bin"
+    "-DQT6_BUILD=ON"
+    "-DWEB_ENGINE=ON"
+    "-DBUILD_SHARED_LIBS=OFF"
+    "-Wno-dev"
+    "-DHUGGLE_EXT=TRUE"
+  ];
+
+  installTargets = [ "install" ];
+
+  meta = {
+    description = "Anti-vandalism tool for use on MediaWiki-based projects";
+    mainProgram = "huggle";
+    homepage = "https://github.com/huggle/huggle3-qt-lx";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.fee1-dead ];
+    platforms = lib.platforms.x86_64;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce4c374213ca..8038e21799d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9562,8 +9562,6 @@ with pkgs;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
-  huggle = libsForQt5.callPackage ../applications/misc/huggle { };
-
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
   hyperglot = with python3Packages; toPythonApplication hyperglot;
