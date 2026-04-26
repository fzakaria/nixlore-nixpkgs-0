From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/44] qelectrotech: 0.9.0 -> 0.100, switch to cmake build, drop KF5 dependencies
Date: Sun, 26 Apr 2026 12:57:06 +0000
Message-ID: <513691.patch.2635810a6885@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/2635810a6885de019aaa02a75ee1e50ebada8a83
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/qelectrotech/default.nix             | 54 +++++++++++-------
 .../misc/qelectrotech/system-pugixml.patch    | 57 +++++++++++++++++++
 2 files changed, 90 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/applications/misc/qelectrotech/system-pugixml.patch

diff --git a/pkgs/applications/misc/qelectrotech/default.nix b/pkgs/applications/misc/qelectrotech/default.nix
index 07d4d5347afd..7ce61dcf307f 100644
--- a/pkgs/applications/misc/qelectrotech/default.nix
+++ b/pkgs/applications/misc/qelectrotech/default.nix
@@ -4,51 +4,63 @@
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
-  qmake,
+  cmake,
   qtbase,
-  kcoreaddons,
-  kwidgetsaddons,
   qtsvg,
   wrapQtAppsHook,
+  qttools,
+  pugixml,
 }:
-
+let
+  singleApplication = fetchFromGitHub {
+    owner = "itay-grudev";
+    repo = "SingleApplication";
+    tag = "v3.2.0";
+    hash = "sha256-qjpPYPe1Oism6TetD/dMvTo1qyZKOsOPW+MzzNpJf3A=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "qelectrotech";
-  version = "0.9.0";
+  version = "0.100";
 
   src = fetchFromGitHub {
     owner = "qelectrotech";
     repo = "qelectrotech-source-mirror";
-    tag = "0.9";
-    hash = "sha256-tj8q+mRVtdeDXbpiv4retdbNiIfvAFlutXn7BmjqFYU=";
+    tag = version;
+    hash = "sha256-ElkqRiIHSXavXEw1ioFKL1cGnaBb2GXZuxgl98O4WuI=";
   };
 
+  patches = [
+    # stripped down version of https://codeberg.org/gentoo/gentoo/src/branch/master/sci-electronics/qelectrotech/files/qelectrotech-0.90_pre20250820-cmake.patch
+    ./system-pugixml.patch
+  ];
+
+  # fix wrong cmake conditional
   postPatch = ''
-    substituteInPlace qelectrotech.pro \
-      --replace-fail 'GIT_COMMIT_SHA="\\\"$(shell git -C \""$$_PRO_FILE_PWD_"\" rev-parse --verify HEAD)\\\""' \
-                'GIT_COMMIT_SHA="\\\"${version}\\\""' \
-      --replace-fail "COMPIL_PREFIX              = '/usr/local/'" \
-                "COMPIL_PREFIX              = '$out/'" \
-      --replace-fail "INSTALL_PREFIX             = '/usr/local/'" \
-                "INSTALL_PREFIX             = '$out/'"
+    substituteInPlace cmake/fetch_kdeaddons.cmake \
+      --replace-fail "DEFINED BUILD_WITH_KF5" "BUILD_WITH_KF5"
   '';
 
+  cmakeFlags = [
+    "-DBUILD_WITH_KF5=OFF"
+    # relies on vendored catch2
+    "-DPACKAGE_TESTS=OFF"
+    "-DFETCHCONTENT_SOURCE_DIR_SINGLEAPPLICATION=${singleApplication}"
+    "-DBUILD_PUGIXML=OFF"
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     pkg-config
-    qmake
+    cmake
     wrapQtAppsHook
+    qttools
   ];
 
   buildInputs = [
-    kcoreaddons
-    kwidgetsaddons
     qtbase
     qtsvg
-  ];
-
-  qmakeFlags = [
-    "INSTALLROOT=$(out)"
+    pugixml
   ];
 
   installPhase = ''
diff --git a/pkgs/applications/misc/qelectrotech/system-pugixml.patch b/pkgs/applications/misc/qelectrotech/system-pugixml.patch
new file mode 100644
index 000000000000..4b3295abc448
--- /dev/null
+++ b/pkgs/applications/misc/qelectrotech/system-pugixml.patch
@@ -0,0 +1,57 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -121,7 +121,6 @@
+   ${QET_DIR}/sources/NameList
+   ${QET_DIR}/sources/NameList/ui
+   ${QET_DIR}/sources/utils
+-  ${QET_DIR}/pugixml/src
+   ${QET_DIR}/sources/dataBase
+   ${QET_DIR}/sources/dataBase/ui
+   ${QET_DIR}/sources/factory/ui
+--- a/cmake/qet_compilation_vars.cmake
++++ b/cmake/qet_compilation_vars.cmake
+@@ -421,10 +421,6 @@
+   ${QET_DIR}/sources/PropertiesEditor/propertieseditorwidget.cpp
+   ${QET_DIR}/sources/PropertiesEditor/propertieseditorwidget.h
+ 
+-  ${QET_DIR}/pugixml/src/pugiconfig.hpp
+-  ${QET_DIR}/pugixml/src/pugixml.cpp
+-  ${QET_DIR}/pugixml/src/pugixml.hpp
+-
+   ${QET_DIR}/sources/qetgraphicsitem/conductor.cpp
+   ${QET_DIR}/sources/qetgraphicsitem/conductor.h
+   ${QET_DIR}/sources/qetgraphicsitem/conductortextitem.cpp
+--- a/sources/diagramcontext.h
++++ b/sources/diagramcontext.h
+@@ -17,7 +17,7 @@
+ */
+ #ifndef DIAGRAM_CONTEXT_H
+ #define DIAGRAM_CONTEXT_H
+-#include "pugixml/src/pugixml.hpp"
++#include <pugixml.hpp>
+ 
+ #include <QDomElement>
+ #include <QHash>
+--- a/sources/ElementsCollection/elementslocation.h
++++ b/sources/ElementsCollection/elementslocation.h
+@@ -20,7 +20,7 @@
+ 
+ #include "../NameList/nameslist.h"
+ #include "../diagramcontext.h"
+-#include "pugixml/src/pugixml.hpp"
++#include <pugixml.hpp>
+ 
+ #include <QIcon>
+ #include <QString>
+--- a/sources/NameList/nameslist.h
++++ b/sources/NameList/nameslist.h
+@@ -17,7 +17,7 @@
+ */
+ #ifndef NAMES_LIST_H
+ #define NAMES_LIST_H
+-#include "pugixml/src/pugixml.hpp"
++#include <pugixml.hpp>
+ 
+ #include <QtXml>
+ /**
+
