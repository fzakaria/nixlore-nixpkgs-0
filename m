From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] texmaker: move to by-name, modernize
Date: Sat, 03 Jan 2026 01:41:48 +0000
Message-ID: <476463.patch.dfd69ee02ac8@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/dfd69ee02ac8dd0673c1b27120df0473cfd83b39
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/texmaker/default.nix | 66 -------------------
 .../texmaker/fix-build-with-qt-6-10.patch     | 13 ----
 .../te/texmaker/fix-build-with-qt-6-10.patch  | 13 ++++
 pkgs/by-name/te/texmaker/package.nix          | 62 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 75 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/editors/texmaker/default.nix
 delete mode 100644 pkgs/applications/editors/texmaker/fix-build-with-qt-6-10.patch
 create mode 100644 pkgs/by-name/te/texmaker/fix-build-with-qt-6-10.patch
 create mode 100644 pkgs/by-name/te/texmaker/package.nix

diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix
deleted file mode 100644
index ab19250e69be..000000000000
--- a/pkgs/applications/editors/texmaker/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  poppler,
-  qtbase,
-  qttools,
-  qtwebengine,
-  qt5compat,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "texmaker";
-  version = "6.0.1";
-
-  src = fetchurl {
-    url = "http://www.xm1math.net/texmaker/texmaker-${version}.tar.bz2";
-    hash = "sha256-uMI13wzY/XcUzXDTte42MWOwJUqd6pGAeBuPDi5GyvY=";
-  };
-
-  patches = [
-    # Check if the patch can be removed next release
-    ./fix-build-with-qt-6-10.patch
-  ];
-
-  buildInputs = [
-    poppler
-    qtbase
-    qtwebengine
-    qt5compat
-    qttools
-    zlib
-  ];
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  qmakeFlags = [
-    "DESKTOPDIR=${placeholder "out"}/share/applications"
-    "ICONDIR=${placeholder "out"}/share/pixmaps"
-    "METAINFODIR=${placeholder "out"}/share/metainfo"
-  ];
-
-  meta = {
-    description = "TeX and LaTeX editor";
-    longDescription = ''
-      This editor is a full fledged IDE for TeX and
-      LaTeX editing with completion, structure viewer, preview,
-      spell checking and support of any compilation chain.
-    '';
-    homepage = "http://www.xm1math.net/texmaker/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      cfouche
-      markuskowa
-    ];
-    mainProgram = "texmaker";
-  };
-}
diff --git a/pkgs/applications/editors/texmaker/fix-build-with-qt-6-10.patch b/pkgs/applications/editors/texmaker/fix-build-with-qt-6-10.patch
deleted file mode 100644
index 4de5263f6922..000000000000
--- a/pkgs/applications/editors/texmaker/fix-build-with-qt-6-10.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ef6a4e6..b564be8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -386,7 +386,7 @@ set(CMAKE_CXX_STANDARD 17)
- set(CMAKE_CXX_STANDARD_REQUIRED ON)
- set(CMAKE_AUTORCC ON)
- 
--find_package(Qt6 REQUIRED COMPONENTS Gui Concurrent Core Core5Compat Network PrintSupport Qml Widgets Xml LinguistTools)
-+find_package(Qt6 REQUIRED COMPONENTS Gui Concurrent Core CorePrivate Core5Compat Network PrintSupport Qml Widgets Xml LinguistTools)
- 
- qt_standard_project_setup()
- 
diff --git a/pkgs/by-name/te/texmaker/fix-build-with-qt-6-10.patch b/pkgs/by-name/te/texmaker/fix-build-with-qt-6-10.patch
new file mode 100644
index 000000000000..4de5263f6922
--- /dev/null
+++ b/pkgs/by-name/te/texmaker/fix-build-with-qt-6-10.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ef6a4e6..b564be8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -386,7 +386,7 @@ set(CMAKE_CXX_STANDARD 17)
+ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+ set(CMAKE_AUTORCC ON)
+ 
+-find_package(Qt6 REQUIRED COMPONENTS Gui Concurrent Core Core5Compat Network PrintSupport Qml Widgets Xml LinguistTools)
++find_package(Qt6 REQUIRED COMPONENTS Gui Concurrent Core CorePrivate Core5Compat Network PrintSupport Qml Widgets Xml LinguistTools)
+ 
+ qt_standard_project_setup()
+ 
diff --git a/pkgs/by-name/te/texmaker/package.nix b/pkgs/by-name/te/texmaker/package.nix
new file mode 100644
index 000000000000..8f35448653ee
--- /dev/null
+++ b/pkgs/by-name/te/texmaker/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  qt6,
+  qt6Packages,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "texmaker";
+  version = "6.0.1";
+
+  src = fetchurl {
+    url = "http://www.xm1math.net/texmaker/texmaker-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-uMI13wzY/XcUzXDTte42MWOwJUqd6pGAeBuPDi5GyvY=";
+  };
+
+  patches = [
+    # Check if the patch can be removed next release
+    ./fix-build-with-qt-6-10.patch
+  ];
+
+  buildInputs = [
+    qt6Packages.poppler
+    qt6.qtbase
+    qt6.qtwebengine
+    qt6.qt5compat
+    qt6.qttools
+    zlib
+  ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  qmakeFlags = [
+    "DESKTOPDIR=${placeholder "out"}/share/applications"
+    "ICONDIR=${placeholder "out"}/share/pixmaps"
+    "METAINFODIR=${placeholder "out"}/share/metainfo"
+  ];
+
+  meta = {
+    description = "TeX and LaTeX editor";
+    longDescription = ''
+      This editor is a full fledged IDE for TeX and
+      LaTeX editing with completion, structure viewer, preview,
+      spell checking and support of any compilation chain.
+    '';
+    homepage = "http://www.xm1math.net/texmaker/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      cfouche
+      markuskowa
+    ];
+    mainProgram = "texmaker";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0ee6da108a4..5a90f8fced27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3656,8 +3656,6 @@ with pkgs;
     extraFonts = true;
   };
 
-  texmaker = qt6Packages.callPackage ../applications/editors/texmaker { };
-
   texworks = qt6Packages.callPackage ../applications/editors/texworks { };
 
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
