From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedcrunch: migrate to `qt6`
Date: Tue, 21 Oct 2025 02:08:56 +0000
Message-ID: <454065.patch.55ce457ff501@nixpkgs.nixlore.dev>
In-Reply-To: <454065@nixpkgs.nixlore.dev>
References: <454065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454065/commits/55ce457ff501d6977e43d147a21bc7a9e2a8eeb8
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Speedcrunch supports `Qt6`, this commit implements it.

- The commit used has been bumped as the prior update limited the
  unstable version to the latest penultimate upstream commit as the
  latest commit enforced the use of `Qt6`.

- Updated the `description` and `longDescription` to align closer to the
  current upstream documentation of the program.

- General reformatting.
---
 .../sp/speedcrunch/01-fix-qt6-build.patch     | 38 +++++++++++++++++++
 pkgs/by-name/sp/speedcrunch/package.nix       | 35 +++++++++--------
 2 files changed, 58 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch

diff --git a/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch b/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
new file mode 100644
index 000000000000..db42a355309f
--- /dev/null
+++ b/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
@@ -0,0 +1,38 @@
+# Sourced from https://bitbucket.org/heldercorreia/speedcrunch/pull-requests/140/commits
+
+diff --git a/cmake/QtWin32Deploy.cmake b/cmake/QtWin32Deploy.cmake
+
+--- a/cmake/QtWin32Deploy.cmake
++++ b/cmake/QtWin32Deploy.cmake
+@@ -15,7 +15,7 @@ set(qtwin32_QMLPLUGIN_SUFFIX_DEBUG "plugin${qtwin32_DLL_SUFFIX_DEBUG}")
+ 
+ # Determine the Qt minor version (so '6.4' or '6.5') for version checking. There's unlikely to be enough changes in
+ # patch releases to make it worth distinguishing based on those.
+-string(REGEX MATCH "[0-9]+[.][0-9]+" qtwin32_QT_MINOR_VERSION ${Qt6Core_VERSION_STRING})
++string(REGEX MATCH "[0-9]+[.][0-9]+" qtwin32_QT_MINOR_VERSION "${Qt6Core_VERSION}")
+ 
+ 
+ # qtwin32_check_qt_version([STRICT] <version>...)
+diff --git a/math/rational.h b/math/rational.h
+--- a/math/rational.h
++++ b/math/rational.h
+@@ -19,6 +19,8 @@
+ #ifndef RATIONAL_H
+ #define RATIONAL_H
+ 
++#include <QHash>
++
+ class HNumber;
+ class QString;
+ 
+@@ -64,6 +66,10 @@ public:
+     QString toString() const;
+     HNumber toHNumber( )const;
+     double toDouble() const;
++
++    friend size_t qHash(const Rational &r, size_t seed = 0) {
++        return qHashMulti(seed, r.m_num, r.m_denom, r.m_valid);
++    }
+ };
+ 
+ #endif // RATIONAL_H
diff --git a/pkgs/by-name/sp/speedcrunch/package.nix b/pkgs/by-name/sp/speedcrunch/package.nix
index 5a5ceaacb6a9..7d807a5fe2b4 100644
--- a/pkgs/by-name/sp/speedcrunch/package.nix
+++ b/pkgs/by-name/sp/speedcrunch/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromBitbucket,
   cmake,
-  libsForQt5,
+  qt6,
 }:
 
 stdenv.mkDerivation {
@@ -13,39 +13,44 @@ stdenv.mkDerivation {
   src = fetchFromBitbucket {
     owner = "heldercorreia";
     repo = "speedcrunch";
-    rev = "db51fc5e547aa83834761d874d3518c06d0fec9e";
-    hash = "sha256-rnl4z/HU3lAF9Y1JvdM8LZWIV1NGfR4q5gOMxlNU2EA=";
+    rev = "3c1b4c18ccb275eb2891f9d8ff36a9205c0f566b";
+    hash = "sha256-9/id5h+5aBntlcsEUGkyEzMJf7we7hMslnkqKDcbaNY=";
   };
 
   sourceRoot = "source/src";
 
-  buildInputs = with libsForQt5; [
-    qtbase
-    qttools
+  patches = [
+    ./01-fix-qt6-build.patch
   ];
 
   nativeBuildInputs = [
     cmake
-  ]
-  ++ [
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
   ];
 
   meta = {
     homepage = "https://speedcrunch.org";
     license = lib.licenses.gpl2Plus;
-    description = "Fast power user calculator";
+    description = "High-precision scientific calculator";
     mainProgram = "speedcrunch";
     longDescription = ''
-      SpeedCrunch is a fast, high precision and powerful desktop calculator.
-      Among its distinctive features are a scrollable display, up to 50 decimal
-      precisions, unlimited variable storage, intelligent automatic completion
-      full keyboard-friendly and more than 15 built-in math function.
+      SpeedCrunch is a high-precision scientific calculator.
+      Among its distinctive features are a syntax-highlighted scrollable display,
+      up to 50 decimal places of precision, complex number support, various
+      numeric bases, unit conversions, intelligent automatic completion of functions
+      and variables, integrated formula book, over 150 built-in scientific constants,
+      fully keyboard-driven interface, over 80 built-in mathematical functions and
+      support for user-defined functions.
     '';
     maintainers = with lib.maintainers; [
       j0hax
     ];
-    inherit (libsForQt5.qtbase.meta) platforms;
+    inherit (qt6.qtbase.meta) platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
