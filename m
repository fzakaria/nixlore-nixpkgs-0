From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lomiri,lomiri-qt6}.qqc2-suru-style: 0.20260619 -> 0.20261113
Date: Fri, 20 Nov 2026 13:15:22 +0000
Message-ID: <590853.patch.071e71dd1a21@nixpkgs.nixlore.dev>
In-Reply-To: <590853@nixpkgs.nixlore.dev>
References: <590853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590853/commits/071e71dd1a215e5118f8ef5e5edcc754c841b6d7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/morph-browser/default.nix       | 16 ++++++++++++++++
 .../lomiri/qml/qqc2-suru-style/default.nix       | 16 ++++++++++++----
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
index 1dc3f7fe49d4..803db9f52c00 100644
--- a/pkgs/desktops/lomiri/applications/morph-browser/default.nix
+++ b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
@@ -62,6 +62,22 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace doc/CMakeLists.txt \
       --replace-fail 'COMMAND ''${QDOC_BIN} -qt5' 'COMMAND ''${QDOC_BIN}'
   ''
+  # Needed for compat with qqc2-suru-style >=0.20261113
+  # https://gitlab.com/ubports/development/core/morph-browser/-/merge_requests/675
+  + ''
+    substituteInPlace \
+      src/app/qml-qt6/ContentExportDialog.qml \
+      src/app/browserapplication.cpp \
+      --replace-fail \
+        'QtQuick.Controls.Suru' \
+        'Suru'
+
+    substituteInPlace \
+      src/app/qml-qt6/ContentExportDialog.qml \
+      --replace-fail \
+        'Suru 2.2' \
+        'Suru 1.0'
+  ''
   + lib.optionalString (!withDocumentation) ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'add_subdirectory(doc)' 'message(WARNING "[Nix] Not building documentation")'
diff --git a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
index 46d4edb0f148..6297cdd7c817 100644
--- a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
+++ b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
@@ -13,6 +13,7 @@
   qtquickcontrols2 ? null,
 
   # Qt6-only
+  morph-browser ? null,
   qt5compat ? null,
 }:
 
@@ -21,17 +22,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "qqc2-suru-style";
-  version = "0.20260619";
+  version = "0.20261113";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/qqc2-suru-style";
     tag = finalAttrs.version;
-    hash = "sha256-yGm3rBKS1DKrpIVerfZVn5j0keGlQXr7nn6lSmI8xEw=";
+    hash = "sha256-jXan9hgibJROb+vkfqBRGZh3ve57BNIoxeKyQYeOxzI=";
   };
 
   postPatch = ''
-    substituteInPlace qqc2-suru/suru.pri \
+    substituteInPlace qqc2-suru/suru.pro \
       --replace-fail '$$[QT_INSTALL_QML]' "$out/${qtbase.qtQmlPrefix}"
 
     substituteInPlace CMakeLists.txt \
@@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
         '${qtbase.qtQmlPrefix}'
   '';
 
+  __structuredAttrs = true;
+
   # QMake can't find Qt modules from buildInputs
   strictDeps = withQt6;
 
@@ -67,7 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
   # QML plugin
   dontWrapQtApps = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    updateScript = gitUpdater { };
+  }
+  // lib.optionalAttrs withQt6 {
+    inherit (morph-browser.passthru) tests;
+  };
 
   meta = {
     description = "Suru Style for QtQuick Controls 2";
