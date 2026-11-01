From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedcrunch: 0.12-unstable-2024-12-02 -> 1.1.0
Date: Sun, 01 Nov 2026 07:40:49 +0000
Message-ID: <581667.patch.8ebab142fee0@nixpkgs.nixlore.dev>
In-Reply-To: <581667@nixpkgs.nixlore.dev>
References: <581667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581667/commits/8ebab142fee07f7280d1d954f8d053806c9b48d2
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove qt6 patch
---
 .../sp/speedcrunch/01-fix-qt6-build.patch     | 38 -----------------
 pkgs/by-name/sp/speedcrunch/package.nix       | 41 +++++++++++++------
 2 files changed, 28 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch

diff --git a/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch b/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
deleted file mode 100644
index db42a355309f..000000000000
--- a/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-# Sourced from https://bitbucket.org/heldercorreia/speedcrunch/pull-requests/140/commits
-
-diff --git a/cmake/QtWin32Deploy.cmake b/cmake/QtWin32Deploy.cmake
-
---- a/cmake/QtWin32Deploy.cmake
-+++ b/cmake/QtWin32Deploy.cmake
-@@ -15,7 +15,7 @@ set(qtwin32_QMLPLUGIN_SUFFIX_DEBUG "plugin${qtwin32_DLL_SUFFIX_DEBUG}")
- 
- # Determine the Qt minor version (so '6.4' or '6.5') for version checking. There's unlikely to be enough changes in
- # patch releases to make it worth distinguishing based on those.
--string(REGEX MATCH "[0-9]+[.][0-9]+" qtwin32_QT_MINOR_VERSION ${Qt6Core_VERSION_STRING})
-+string(REGEX MATCH "[0-9]+[.][0-9]+" qtwin32_QT_MINOR_VERSION "${Qt6Core_VERSION}")
- 
- 
- # qtwin32_check_qt_version([STRICT] <version>...)
-diff --git a/math/rational.h b/math/rational.h
---- a/math/rational.h
-+++ b/math/rational.h
-@@ -19,6 +19,8 @@
- #ifndef RATIONAL_H
- #define RATIONAL_H
- 
-+#include <QHash>
-+
- class HNumber;
- class QString;
- 
-@@ -64,6 +66,10 @@ public:
-     QString toString() const;
-     HNumber toHNumber( )const;
-     double toDouble() const;
-+
-+    friend size_t qHash(const Rational &r, size_t seed = 0) {
-+        return qHashMulti(seed, r.m_num, r.m_denom, r.m_valid);
-+    }
- };
- 
- #endif // RATIONAL_H
diff --git a/pkgs/by-name/sp/speedcrunch/package.nix b/pkgs/by-name/sp/speedcrunch/package.nix
index 7d807a5fe2b4..5b34066e23ab 100644
--- a/pkgs/by-name/sp/speedcrunch/package.nix
+++ b/pkgs/by-name/sp/speedcrunch/package.nix
@@ -1,30 +1,34 @@
 {
   stdenv,
   lib,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   cmake,
   qt6,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "speedcrunch";
-  version = "0.12-unstable-2024-12-02";
+  version = "1.1.0";
 
-  src = fetchFromBitbucket {
+  src = fetchFromGitHub {
     owner = "heldercorreia";
     repo = "speedcrunch";
-    rev = "3c1b4c18ccb275eb2891f9d8ff36a9205c0f566b";
-    hash = "sha256-9/id5h+5aBntlcsEUGkyEzMJf7we7hMslnkqKDcbaNY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ynDmrdokW9Lvbd+wmwtFxyUP11W0GGV+3l8UMNq+TrU=";
   };
 
-  sourceRoot = "source/src";
-
-  patches = [
-    ./01-fix-qt6-build.patch
-  ];
+  # Upstream runs macdeployqt and codesign on install to produce a
+  # self-contained bundle, and its CPack config overrides the install prefix
+  # on macOS; neither is wanted here.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'macdeployqt(''${APPLICATION_NAME}.app ''${APPLICATION_NAME})' "" \
+      --replace-fail 'include(SpeedCrunchCPack.cmake)' ""
+  '';
 
   nativeBuildInputs = [
     cmake
+    qt6.qttools
     qt6.wrapQtAppsHook
   ];
 
@@ -33,8 +37,20 @@ stdenv.mkDerivation {
     qt6.qttools
   ];
 
+  # Upstream defaults to arm64 when this is unset.
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    mv $out/SpeedCrunch.app $out/Applications/
+    ln -s $out/Applications/SpeedCrunch.app/Contents/MacOS/SpeedCrunch $out/bin/speedcrunch
+  '';
+
   meta = {
     homepage = "https://speedcrunch.org";
+    changelog = "https://github.com/heldercorreia/speedcrunch/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     description = "High-precision scientific calculator";
     mainProgram = "speedcrunch";
@@ -51,6 +67,5 @@ stdenv.mkDerivation {
       j0hax
     ];
     inherit (qt6.qtbase.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
