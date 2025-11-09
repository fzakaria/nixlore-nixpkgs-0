From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openrgb: build with Qt 6
Date: Sun, 09 Nov 2025 21:44:16 +0000
Message-ID: <460167.patch.209d262f044e@nixpkgs.nixlore.dev>
In-Reply-To: <460167@nixpkgs.nixlore.dev>
References: <460167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460167/commits/209d262f044e9f40088d82d51a0dd2dcd43166d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84cf4f711664d3e4a2fdaf63fc99e2f1755ca579)
---
 pkgs/by-name/op/openrgb/package.nix         | 15 +++++++++++----
 pkgs/by-name/op/openrgb/qlist-include.patch | 16 ++++++++++++++++
 2 files changed, 27 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/op/openrgb/qlist-include.patch

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 3b6cc068e596..6bfcd04acade 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  libsForQt5,
   libusb1,
   hidapi,
   pkg-config,
   coreutils,
   mbedtls,
   symlinkJoin,
+  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,21 +22,24 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XBLj4EfupyeVHRc0pVI7hrXFoCNJ7ak2yO0QSfhBsGU=";
   };
 
+  patches = [
+    ./qlist-include.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ]
-  ++ (with libsForQt5; [
+  ++ (with kdePackages; [
     qmake
     wrapQtAppsHook
   ]);
 
   buildInputs = [
-
     libusb1
     hidapi
     mbedtls
   ]
-  ++ (with libsForQt5; [
+  ++ (with kdePackages; [
     qtbase
     qttools
     qtwayland
@@ -53,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     HOME=$TMPDIR $out/bin/openrgb --help > /dev/null
   '';
 
+  qmakeFlags = [
+    "QT_TOOL.lrelease.binary=${lib.getDev kdePackages.qttools}/bin/lrelease"
+  ];
+
   passthru.withPlugins =
     plugins:
     let
diff --git a/pkgs/by-name/op/openrgb/qlist-include.patch b/pkgs/by-name/op/openrgb/qlist-include.patch
new file mode 100644
index 000000000000..52fb6772cf71
--- /dev/null
+++ b/pkgs/by-name/op/openrgb/qlist-include.patch
@@ -0,0 +1,16 @@
+Commit ID: 2fa7aa0ec87d9878293033db0e86bb62cddc47df
+Change ID: mvrytuwvnokxyvmuworxptmtqpqpppxq
+Author   : Marie Ramlow <me@nycode.dev> (2025-10-11 12:10:21)
+Committer: Marie Ramlow <me@nycode.dev> (2025-10-11 12:17:20)
+
+    OpenRGBFont: add QList include
+
+diff --git a/qt/OpenRGBFont.cpp b/qt/OpenRGBFont.cpp
+index 628bd35281..db1ab5fb76 100644
+--- a/qt/OpenRGBFont.cpp
++++ b/qt/OpenRGBFont.cpp
+@@ -1,3 +1,4 @@
++#include <QStringList>
+ #include "OpenRGBFont.h"
+ #include <QFontDatabase>
+ 
