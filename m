From: "Helder Correia" <heldercorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedcrunch: 0.12-unstable-2024-12-02 -> 1.1.0
Date: Fri, 23 Oct 2026 19:28:43 +0000
Message-ID: <578008.patch.db91f393f79a@nixpkgs.nixlore.dev>
In-Reply-To: <578008@nixpkgs.nixlore.dev>
References: <578008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578008/commits/db91f393f79aab7af61811ac2529d7a59f7ee143
X-GitHub-Login: heldercorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 .../sp/speedcrunch/01-fix-qt6-build.patch     | 38 -------------------
 pkgs/by-name/sp/speedcrunch/package.nix       | 22 +++++------
 2 files changed, 9 insertions(+), 51 deletions(-)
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
index 7d807a5fe2b4..ea62b1092219 100644
--- a/pkgs/by-name/sp/speedcrunch/package.nix
+++ b/pkgs/by-name/sp/speedcrunch/package.nix
@@ -1,30 +1,25 @@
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
-
   nativeBuildInputs = [
     cmake
+    qt6.qttools
     qt6.wrapQtAppsHook
   ];
 
@@ -35,6 +30,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://speedcrunch.org";
+    changelog = "https://github.com/heldercorreia/speedcrunch/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     description = "High-precision scientific calculator";
     mainProgram = "speedcrunch";
@@ -53,4 +49,4 @@ stdenv.mkDerivation {
     inherit (qt6.qtbase.meta) platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
