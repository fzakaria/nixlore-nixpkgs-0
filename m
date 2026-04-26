From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/44] treewide: switch to KF6 version of extra-cmake-modules
Date: Sun, 26 Apr 2026 12:56:33 +0000
Message-ID: <513691.patch.b55208305dc1@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/b55208305dc143fe991c10444ca3d7cfa5a9adb7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/cask-server/default.nix |  4 +-
 pkgs/applications/video/natron/default.nix    |  4 +-
 .../applications/video/obs-studio/default.nix |  4 +-
 pkgs/by-name/_8/_86box/package.nix            |  4 +-
 pkgs/by-name/am/amarok/package.nix            |  1 -
 .../ay/ayatana-indicator-datetime/package.nix |  4 +-
 pkgs/by-name/ba/basalt-monado/package.nix     |  4 +-
 pkgs/by-name/cr/crow-translate/package.nix    |  3 +-
 pkgs/by-name/di/digikam/package.nix           |  5 +-
 pkgs/by-name/dr/drawpile/package.nix          |  8 ++-
 pkgs/by-name/es/espanso/package.nix           |  4 +-
 pkgs/by-name/fc/fcitx5-anthy/package.nix      |  4 +-
 pkgs/by-name/fc/fcitx5-array/package.nix      |  5 +-
 pkgs/by-name/fc/fcitx5-bamboo/package.nix     |  5 +-
 pkgs/by-name/fc/fcitx5-chewing/package.nix    |  6 +-
 pkgs/by-name/fc/fcitx5-gtk/package.nix        |  6 +-
 pkgs/by-name/fc/fcitx5-hangul/package.nix     |  6 +-
 pkgs/by-name/fc/fcitx5-m17n/package.nix       |  4 +-
 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix |  7 ++-
 pkgs/by-name/fc/fcitx5-rime/package.nix       |  4 +-
 .../by-name/fc/fcitx5-table-extra/package.nix |  6 +-
 .../by-name/fc/fcitx5-table-other/package.nix |  4 +-
 pkgs/by-name/fc/fcitx5/package.nix            |  5 +-
 pkgs/by-name/ic/icemon/package.nix            |  6 +-
 pkgs/by-name/ka/kaidan/package.nix            |  3 +-
 pkgs/by-name/kd/kdiff3/package.nix            |  5 +-
 pkgs/by-name/ki/kime/package.nix              |  4 +-
 pkgs/by-name/kp/kphotoalbum/package.nix       |  3 +-
 pkgs/by-name/kr/krename/package.nix           |  5 +-
 pkgs/by-name/kr/krusader/package.nix          |  3 +-
 pkgs/by-name/li/libime/package.nix            |  6 +-
 pkgs/by-name/me/melonds/package.nix           |  5 +-
 pkgs/by-name/mk/mkcal/package.nix             |  5 +-
 pkgs/by-name/mu/muse/package.nix              |  4 +-
 pkgs/by-name/ne/nextcloud-client/package.nix  |  3 +-
 pkgs/by-name/on/one-click-backup/package.nix  |  4 +-
 pkgs/by-name/pa/pa-notify/package.nix         |  4 +-
 pkgs/by-name/pc/pcsx2/package.nix             |  5 +-
 pkgs/by-name/ph/photoqt/package.nix           |  4 +-
 pkgs/by-name/pr/previewqt/package.nix         |  3 +-
 .../pr/prismlauncher-unwrapped/package.nix    |  5 +-
 pkgs/by-name/qs/qstopmotion/package.nix       |  4 +-
 pkgs/by-name/qt/qtorganizer-mkcal/package.nix |  5 +-
 pkgs/by-name/ru/ruqola/package.nix            |  3 +-
 pkgs/by-name/sf/sfxr-qt/package.nix           |  3 +-
 pkgs/by-name/ta/tail-tray/package.nix         |  1 -
 pkgs/by-name/tu/turbo-unwrapped/package.nix   |  4 +-
 pkgs/by-name/ue/ueberzugpp/package.nix        |  4 +-
 pkgs/by-name/wl/wlay/package.nix              |  5 +-
 pkgs/by-name/xc/xcb-imdkit/package.nix        |  5 +-
 pkgs/by-name/ze/zeal/package.nix              |  4 +-
 .../libraries/futuresql/default.nix           |  5 +-
 .../libraries/kquickimageedit/default.nix     |  7 ++-
 .../libqaccessibilityclient/default.nix       |  4 +-
 pkgs/development/libraries/phonon/default.nix |  4 +-
 pkgs/kde/misc/kio-extras-kf5/default.nix      | 61 ++++++++++---------
 .../plasma/kwayland-integration/default.nix   |  3 +-
 .../fcitx5/fcitx5-chinese-addons.nix          |  6 +-
 pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix |  6 +-
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix  |  4 +-
 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix |  4 +-
 .../inputmethods/fcitx5/fcitx5-unikey.nix     |  6 +-
 pkgs/tools/misc/antimicrox/default.nix        |  4 +-
 63 files changed, 186 insertions(+), 150 deletions(-)

diff --git a/pkgs/applications/misc/cask-server/default.nix b/pkgs/applications/misc/cask-server/default.nix
index 2871514797a0..d2563a0313e4 100644
--- a/pkgs/applications/misc/cask-server/default.nix
+++ b/pkgs/applications/misc/cask-server/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   wrapQtAppsHook,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     wrapQtAppsHook
   ];
 
diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index 7889794a06c1..a47c815aef41 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -10,7 +10,7 @@
   cairo,
   ceres-solver,
   expat,
-  extra-cmake-modules,
+  kdePackages,
   glog,
   libxdmcp,
   python312,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     wrapQtAppsHook
   ];
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index b501927422c4..a9318a0611cd 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -62,7 +62,7 @@
   qrcodegencpp,
   simde,
   nix-update-script,
-  extra-cmake-modules,
+  kdePackages,
 }:
 
 let
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
     wrapQtAppsHook
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
   ]
   ++ optional scriptingSupport swig
   ++ optional cudaSupport autoAddDriverRunpath;
diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
index 0ab749273e29..d83bb8b0f2c5 100644
--- a/pkgs/by-name/_8/_86box/package.nix
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   pkg-config,
   makeWrapper,
   freetype,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.wrapQtAppsHook
   ]
   ++ lib.optionals enableWayland [
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     wayland-scanner
   ];
 
diff --git a/pkgs/by-name/am/amarok/package.nix b/pkgs/by-name/am/amarok/package.nix
index 4c38ee22d342..ff187b8d3618 100644
--- a/pkgs/by-name/am/amarok/package.nix
+++ b/pkgs/by-name/am/amarok/package.nix
@@ -3,7 +3,6 @@
   fetchurl,
   lib,
   cmake,
-  extra-cmake-modules,
   pkg-config,
   kdePackages,
   fftw,
diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index 43b66e34aceb..1b88ff504e38 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -9,7 +9,7 @@
   dbus,
   dbus-test-runner,
   evolution-data-server,
-  extra-cmake-modules,
+  kdePackages,
   glib,
   gst_all_1,
   gtest,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     if enableLomiriFeatures then
       (
         [
-          extra-cmake-modules
+          kdePackages.extra-cmake-modules
           mkcal
         ]
         ++ (with libsForQt5; [
diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index ba56ce00a1d8..28092a12c1c7 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -6,7 +6,7 @@
   cereal,
   cmake,
   eigen,
-  extra-cmake-modules,
+  kdePackages,
   fetchFromGitLab,
   fmt,
   freeglut,
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoPatchelfHook
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
   ];
 
diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
index 073d2722bd44..45d7939ad4c5 100644
--- a/pkgs/by-name/cr/crow-translate/package.nix
+++ b/pkgs/by-name/cr/crow-translate/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitLab,
   cmake,
-  extra-cmake-modules,
   leptonica,
   qt6,
   tesseract,
@@ -33,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     qt6.qttools
     qt6.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index a2ea5ea3dfd2..0f7c3f08fb19 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -7,8 +7,8 @@
   gitUpdater,
 
   cmake,
+  pkg-config,
   ninja,
-  extra-cmake-modules,
   flex,
   bison,
   wrapGAppsHook3,
@@ -81,8 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     ninja
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     flex
     bison
     kdePackages.wrapQtAppsHook
diff --git a/pkgs/by-name/dr/drawpile/package.nix b/pkgs/by-name/dr/drawpile/package.nix
index 9a2e905a2dc3..70952f5d1eb6 100644
--- a/pkgs/by-name/dr/drawpile/package.nix
+++ b/pkgs/by-name/dr/drawpile/package.nix
@@ -3,7 +3,9 @@
   lib,
   fetchFromGitHub,
   cargo,
-  extra-cmake-modules,
+  pkg-config,
+  cmake,
+  kdePackages,
   rustc,
   rustPlatform,
   fetchpatch,
@@ -91,7 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cargo
-    extra-cmake-modules
+    pkg-config
+    cmake
+    kdePackages.extra-cmake-modules
     rustc
     rustPlatform.cargoSetupHook
     qt6Packages.wrapQtAppsHook
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index caadde2007af..89a22162a0d5 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
-  extra-cmake-modules,
+  kdePackages,
   dbus,
   libx11,
   libxcb,
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-E3z8NfKZiQsaYqDKXSIltETa4cSL0ShHnUMymjH5pas=";
 
   nativeBuildInputs = [
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     makeWrapper
     wxwidgets_3_2
diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
index dbf8ad0a078f..afb6c4af67d4 100644
--- a/pkgs/by-name/fc/fcitx5-anthy/package.nix
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   pkg-config,
   fcitx5,
   anthy,
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext # msgfmt
     pkg-config
     zstd
diff --git a/pkgs/by-name/fc/fcitx5-array/package.nix b/pkgs/by-name/fc/fcitx5-array/package.nix
index d3993d83e984..12de32a108f1 100644
--- a/pkgs/by-name/fc/fcitx5-array/package.nix
+++ b/pkgs/by-name/fc/fcitx5-array/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fmt,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   gettext,
   fcitx5,
   sqlite,
@@ -23,11 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fmt
     fcitx5
     sqlite
diff --git a/pkgs/by-name/fc/fcitx5-bamboo/package.nix b/pkgs/by-name/fc/fcitx5-bamboo/package.nix
index 2b75181a719b..aa3a35d40c8f 100644
--- a/pkgs/by-name/fc/fcitx5-bamboo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-bamboo/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   fcitx5,
   gettext,
   go,
@@ -25,12 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext
     go
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fcitx5
   ];
 
diff --git a/pkgs/by-name/fc/fcitx5-chewing/package.nix b/pkgs/by-name/fc/fcitx5-chewing/package.nix
index 74df970f72b6..f1f53547f01e 100644
--- a/pkgs/by-name/fc/fcitx5-chewing/package.nix
+++ b/pkgs/by-name/fc/fcitx5-chewing/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   gettext,
   fcitx5,
   libchewing,
@@ -22,7 +23,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext
   ];
 
diff --git a/pkgs/by-name/fc/fcitx5-gtk/package.nix b/pkgs/by-name/fc/fcitx5-gtk/package.nix
index 57a44919d525..767d6e85bf7a 100644
--- a/pkgs/by-name/fc/fcitx5-gtk/package.nix
+++ b/pkgs/by-name/fc/fcitx5-gtk/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   fcitx5,
   gobject-introspection,
   glib,
@@ -71,7 +72,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gobject-introspection
   ];
 
diff --git a/pkgs/by-name/fc/fcitx5-hangul/package.nix b/pkgs/by-name/fc/fcitx5-hangul/package.nix
index 72b8dd1eed4a..47dcd7b3e634 100644
--- a/pkgs/by-name/fc/fcitx5-hangul/package.nix
+++ b/pkgs/by-name/fc/fcitx5-hangul/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   gettext,
   fcitx5,
   libhangul,
@@ -23,7 +24,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext
   ];
 
diff --git a/pkgs/by-name/fc/fcitx5-m17n/package.nix b/pkgs/by-name/fc/fcitx5-m17n/package.nix
index b17bbdc80414..576ca57ebcd7 100644
--- a/pkgs/by-name/fc/fcitx5-m17n/package.nix
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   pkg-config,
   fcitx5,
   m17n_lib,
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     gettext
   ];
diff --git a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
index 1c713b159a6c..ad38ec542fd6 100644
--- a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   gettext,
   json_c,
   icu,
@@ -26,11 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fcitx5
     fmt
     gtest
diff --git a/pkgs/by-name/fc/fcitx5-rime/package.nix b/pkgs/by-name/fc/fcitx5-rime/package.nix
index 3ab643daf337..9083c8873d56 100644
--- a/pkgs/by-name/fc/fcitx5-rime/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rime/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   gettext,
   zstd,
   fcitx5,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     gettext
     zstd
diff --git a/pkgs/by-name/fc/fcitx5-table-extra/package.nix b/pkgs/by-name/fc/fcitx5-table-extra/package.nix
index 60b2d8e70db8..6059b4546e21 100644
--- a/pkgs/by-name/fc/fcitx5-table-extra/package.nix
+++ b/pkgs/by-name/fc/fcitx5-table-extra/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   gettext,
   libime,
   boost,
@@ -23,7 +24,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext
     libime
     fcitx5
diff --git a/pkgs/by-name/fc/fcitx5-table-other/package.nix b/pkgs/by-name/fc/fcitx5-table-other/package.nix
index f62e1611bcbb..113a18ae2ede 100644
--- a/pkgs/by-name/fc/fcitx5-table-other/package.nix
+++ b/pkgs/by-name/fc/fcitx5-table-other/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   gettext,
   libime,
   boost,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext
     libime
     fcitx5
diff --git a/pkgs/by-name/fc/fcitx5/package.nix b/pkgs/by-name/fc/fcitx5/package.nix
index 42123c74edcc..6ac5d9b7b750 100644
--- a/pkgs/by-name/fc/fcitx5/package.nix
+++ b/pkgs/by-name/fc/fcitx5/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   buildPackages,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   wayland-scanner,
   cairo,
   pango,
@@ -61,13 +61,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     wayland-scanner
     gettext
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     expat
     isocodes
     cairo
diff --git a/pkgs/by-name/ic/icemon/package.nix b/pkgs/by-name/ic/icemon/package.nix
index 41d872b6c3a0..880f8d13da86 100644
--- a/pkgs/by-name/ic/icemon/package.nix
+++ b/pkgs/by-name/ic/icemon/package.nix
@@ -4,7 +4,8 @@
   asciidoc,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
+  pkg-config,
   icecream,
   libcap_ng,
   lzo,
@@ -27,7 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     asciidoc
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
+    pkg-config
     qt6.wrapQtAppsHook
   ];
   buildInputs = [
diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index 8ad0511bf4c1..ce60330b31a0 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -7,7 +7,6 @@
 
   # build
   cmake,
-  extra-cmake-modules,
   kdePackages,
   pkg-config,
   writableTmpDirAsHomeHook,
@@ -37,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     kdePackages.wrapQtAppsHook
     pkg-config
     writableTmpDirAsHomeHook
diff --git a/pkgs/by-name/kd/kdiff3/package.nix b/pkgs/by-name/kd/kdiff3/package.nix
index 460dd66312c6..e3000e2143b6 100644
--- a/pkgs/by-name/kd/kdiff3/package.nix
+++ b/pkgs/by-name/kd/kdiff3/package.nix
@@ -2,8 +2,8 @@
   stdenv,
   lib,
   fetchurl,
-  extra-cmake-modules,
   boost,
+  cmake,
   kdePackages,
 }:
 
@@ -17,7 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    extra-cmake-modules
+    cmake
+    kdePackages.extra-cmake-modules
     kdePackages.kdoctools
     kdePackages.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index c97167e898fb..2ced131f418d 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   withWayland ? true,
   withIndicator ? true,
   dbus,
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
     rustc
diff --git a/pkgs/by-name/kp/kphotoalbum/package.nix b/pkgs/by-name/kp/kphotoalbum/package.nix
index 1a150bc46352..80075abbc1eb 100644
--- a/pkgs/by-name/kp/kphotoalbum/package.nix
+++ b/pkgs/by-name/kp/kphotoalbum/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   fetchurl,
   lib,
-  extra-cmake-modules,
   exiv2,
   ffmpeg,
   libvlc,
@@ -27,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     kdePackages.wrapQtAppsHook
   ];
 
diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
index 50add1b75286..92cc85ddf0f1 100644
--- a/pkgs/by-name/kr/krename/package.nix
+++ b/pkgs/by-name/kr/krename/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   fetchFromGitLab,
   lib,
-  extra-cmake-modules,
+  cmake,
   kdePackages,
   taglib,
   exiv2,
@@ -40,7 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    extra-cmake-modules
+    cmake
+    kdePackages.extra-cmake-modules
     kdePackages.kdoctools
     kdePackages.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/kr/krusader/package.nix b/pkgs/by-name/kr/krusader/package.nix
index f4e98cb2cffe..2753a4696998 100644
--- a/pkgs/by-name/kr/krusader/package.nix
+++ b/pkgs/by-name/kr/krusader/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  extra-cmake-modules,
   cmake,
   kdePackages,
 }:
@@ -18,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     kdePackages.kdoctools
     kdePackages.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/li/libime/package.nix b/pkgs/by-name/li/libime/package.nix
index 2b59381bfbfc..8dee87e0b676 100644
--- a/pkgs/by-name/li/libime/package.nix
+++ b/pkgs/by-name/li/libime/package.nix
@@ -4,7 +4,8 @@
   fetchurl,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   boost,
   python3,
   fcitx5,
@@ -48,7 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     python3
   ];
 
diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 97450c5b3626..36a715ebc1b2 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -3,7 +3,7 @@
   SDL2,
   cmake,
   enet,
-  extra-cmake-modules,
+  kdePackages,
   fetchFromGitHub,
   faad2,
   libGL,
@@ -40,12 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     wrapQtAppsHook
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     SDL2
     enet
     faad2
diff --git a/pkgs/by-name/mk/mkcal/package.nix b/pkgs/by-name/mk/mkcal/package.nix
index ab3b493241f5..75bf10ce930d 100644
--- a/pkgs/by-name/mk/mkcal/package.nix
+++ b/pkgs/by-name/mk/mkcal/package.nix
@@ -6,7 +6,7 @@
   testers,
   cmake,
   doxygen,
-  extra-cmake-modules,
+  kdePackages,
   graphviz,
   libsForQt5,
   perl,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     doxygen
     graphviz
     perl
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = with libsForQt5; [
     kcalendarcore
+    kdePackages.extra-cmake-modules
     qtbase
     qtpim
     timed
diff --git a/pkgs/by-name/mu/muse/package.nix b/pkgs/by-name/mu/muse/package.nix
index 18b3bb23c90e..fa002cccd2dd 100644
--- a/pkgs/by-name/mu/muse/package.nix
+++ b/pkgs/by-name/mu/muse/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   pkg-config,
   alsa-lib,
   dssi,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     libsForQt5.qttools
     libsForQt5.wrapQtAppsHook
diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 20f9e121a909..832dc179d7fe 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -5,7 +5,6 @@
   qt6Packages,
   stdenv,
   cmake,
-  extra-cmake-modules,
   inotify-tools,
   kdePackages,
   libcloudproviders,
@@ -54,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     librsvg
     sphinx
     qt6Packages.wrapQtAppsHook
diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
index 754011079651..d9cb3826e789 100644
--- a/pkgs/by-name/on/one-click-backup/package.nix
+++ b/pkgs/by-name/on/one-click-backup/package.nix
@@ -5,7 +5,7 @@
   cmake,
   ninja,
   qt6,
-  extra-cmake-modules,
+  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     ninja
     qt6.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
index 1ec4996f8bfd..c996fd76530c 100644
--- a/pkgs/by-name/pa/pa-notify/package.nix
+++ b/pkgs/by-name/pa/pa-notify/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   glib,
   libnotify,
   libpulseaudio,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
   ];
 
diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 974703db4286..df8f52c95f5d 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -5,7 +5,7 @@
   cmake,
   cubeb,
   curl,
-  extra-cmake-modules,
+  kdePackages,
   ffmpeg,
   gtk3,
   libxrandr,
@@ -75,7 +75,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     strip-nondeterminism
     wrapGAppsHook3
@@ -84,6 +84,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     curl
     ffmpeg
     gtk3
diff --git a/pkgs/by-name/ph/photoqt/package.nix b/pkgs/by-name/ph/photoqt/package.nix
index 1d2b4e70e8d2..b9565e076212 100644
--- a/pkgs/by-name/ph/photoqt/package.nix
+++ b/pkgs/by-name/ph/photoqt/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   exiv2,
   graphicsmagick,
   libarchive,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     qt6.qttools
     qt6.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index a167d85ead6a..eba8d5e42f61 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -2,7 +2,6 @@
   lib,
   cmake,
   exiv2,
-  extra-cmake-modules,
   fetchFromGitLab,
   imagemagick,
   libarchive,
@@ -30,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     qt6Packages.wrapQtAppsHook
   ];
diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index 5fa0fb32bf3a..b1c6e194d927 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -3,8 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  pkg-config,
   cmark,
-  extra-cmake-modules,
   gamemode,
   jdk17,
   kdePackages,
@@ -44,8 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     ninja
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     jdk17
     stripJavaArchivesHook
   ];
diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
index c127d0814be4..7a4cf0fc8c03 100644
--- a/pkgs/by-name/qs/qstopmotion/package.nix
+++ b/pkgs/by-name/qs/qstopmotion/package.nix
@@ -5,7 +5,7 @@
 
   # nativeBuildInputs
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   gettext,
   gphoto2,
   libgphoto2,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext
     gphoto2
     libgphoto2
diff --git a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
index d1701d6666d0..ac1011bbe667 100644
--- a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
+++ b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   unstableGitUpdater,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   libsForQt5,
   mkcal,
   pkg-config,
@@ -31,11 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     mkcal
   ]
   ++ (with libsForQt5; [
diff --git a/pkgs/by-name/ru/ruqola/package.nix b/pkgs/by-name/ru/ruqola/package.nix
index 247989343f6e..007c498ad761 100644
--- a/pkgs/by-name/ru/ruqola/package.nix
+++ b/pkgs/by-name/ru/ruqola/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitLab,
   cmake,
-  extra-cmake-modules,
   kdePackages,
   qt6,
   nix-update-script,
@@ -23,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     qt6.wrapQtAppsHook
   ];
 
diff --git a/pkgs/by-name/sf/sfxr-qt/package.nix b/pkgs/by-name/sf/sfxr-qt/package.nix
index 3395549600e2..f98e984f2bb2 100644
--- a/pkgs/by-name/sf/sfxr-qt/package.nix
+++ b/pkgs/by-name/sf/sfxr-qt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  kdePackages,
   libsForQt5,
   cmake,
   SDL,
@@ -25,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    libsForQt5.extra-cmake-modules
+    kdePackages.extra-cmake-modules
     (python3.withPackages (
       pp: with pp; [
         pyyaml
diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 83d35290e482..8a5b9f20fe61 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   davfs2,
   cmake,
-  extra-cmake-modules,
   stdenv,
   pkg-config,
   kdePackages,
diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 43eb7004e36b..526147fe0248 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   capnproto,
-  extra-cmake-modules,
+  kdePackages,
   fetchFromGitHub,
   fontconfig,
   installShellFiles,
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     capnproto
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     installShellFiles
     pkg-config
     protobuf
diff --git a/pkgs/by-name/ue/ueberzugpp/package.nix b/pkgs/by-name/ue/ueberzugpp/package.nix
index e1d2843c3f93..46ac449b10d6 100644
--- a/pkgs/by-name/ue/ueberzugpp/package.nix
+++ b/pkgs/by-name/ue/ueberzugpp/package.nix
@@ -23,7 +23,7 @@
   enableOpencv ? stdenv.hostPlatform.isLinux,
   opencv,
   enableWayland ? stdenv.hostPlatform.isLinux,
-  extra-cmake-modules,
+  kdePackages,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     opencv
   ]
   ++ lib.optionals enableWayland [
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     wayland
     wayland-protocols
   ]
diff --git a/pkgs/by-name/wl/wlay/package.nix b/pkgs/by-name/wl/wlay/package.nix
index 2bacf54729d9..183a7c5b814a 100644
--- a/pkgs/by-name/wl/wlay/package.nix
+++ b/pkgs/by-name/wl/wlay/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   glfw3,
   libx11,
   libxau,
@@ -30,12 +30,13 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     wayland-scanner
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     glfw3
     libx11
     libxau
diff --git a/pkgs/by-name/xc/xcb-imdkit/package.nix b/pkgs/by-name/xc/xcb-imdkit/package.nix
index 185fbb26b8dd..2f29a4ebe58f 100644
--- a/pkgs/by-name/xc/xcb-imdkit/package.nix
+++ b/pkgs/by-name/xc/xcb-imdkit/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   uthash,
   libxcb-util,
   libxcb-keysyms,
@@ -25,12 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     xorgproto
     uthash
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     libxcb-util
     libxcb-keysyms
   ];
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index d8138090e767..ffc6b3564508 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   pkg-config,
   httplib,
   libarchive,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     qt6.wrapQtAppsHook
   ];
diff --git a/pkgs/development/libraries/futuresql/default.nix b/pkgs/development/libraries/futuresql/default.nix
index dddddd97ae67..88f9877e0e92 100644
--- a/pkgs/development/libraries/futuresql/default.nix
+++ b/pkgs/development/libraries/futuresql/default.nix
@@ -1,9 +1,8 @@
 {
   stdenv,
-  lib,
   fetchurl,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   qtbase,
 }:
 stdenv.mkDerivation rec {
@@ -17,7 +16,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
   ];
   buildInputs = [ qtbase ];
   cmakeFlags = [ "-DQT_MAJOR_VERSION=${lib.versions.major qtbase.version}" ];
diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
index 5e2ea565969e..561d4cd3d357 100644
--- a/pkgs/development/libraries/kquickimageedit/default.nix
+++ b/pkgs/development/libraries/kquickimageedit/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  extra-cmake-modules,
+  cmake,
   kdePackages,
   qtbase,
   qtdeclarative,
@@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-MluY8nkMtg1uLAStDZFDxyJoeDrcp3smZ4U5IG5sXMk=";
   };
 
-  nativeBuildInputs = [ extra-cmake-modules ];
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+  ];
   buildInputs = [
     kdePackages.kirigami
     qtbase
diff --git a/pkgs/development/libraries/libqaccessibilityclient/default.nix b/pkgs/development/libraries/libqaccessibilityclient/default.nix
index 4522f7ad6bbd..b3753dff42e9 100644
--- a/pkgs/development/libraries/libqaccessibilityclient/default.nix
+++ b/pkgs/development/libraries/libqaccessibilityclient/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   cmake,
   qtbase,
-  extra-cmake-modules,
+  kdePackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
   ];
   buildInputs = [ qtbase ];
   cmakeFlags = [ "-DQT_MAJOR_VERSION=${lib.versions.major qtbase.version}" ];
diff --git a/pkgs/development/libraries/phonon/default.nix b/pkgs/development/libraries/phonon/default.nix
index 2e04bf90440c..11b41c039575 100644
--- a/pkgs/development/libraries/phonon/default.nix
+++ b/pkgs/development/libraries/phonon/default.nix
@@ -7,7 +7,7 @@
   libGL,
   pkg-config,
   libpulseaudio,
-  extra-cmake-modules,
+  kdePackages,
   qtbase,
   qttools,
   debug ? false,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
   ];
 
   outputs = [
diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
index 623eb89a127b..8a2804643e56 100644
--- a/pkgs/kde/misc/kio-extras-kf5/default.nix
+++ b/pkgs/kde/misc/kio-extras-kf5/default.nix
@@ -3,6 +3,8 @@
   fetchurl,
   kio-extras,
   cmake,
+  pkg-config,
+  extra-cmake-modules,
   libsForQt5,
   samba,
   libssh,
@@ -25,43 +27,44 @@ stdenv.mkDerivation rec {
     hash = "sha256-qar1jzuALINBu6HOuVBU+RUFnqRH9Z/8e5M8ynGxKsk=";
   };
 
-  nativeBuildInputs = with libsForQt5; [
+  nativeBuildInputs = [
     cmake
+    pkg-config
     extra-cmake-modules
-    wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
   ];
 
   buildInputs = with libsForQt5; [
     qtbase
 
-    kactivities
-    kactivities-stats
-    karchive
-    kconfig
-    kconfigwidgets
-    kcoreaddons
-    kdbusaddons
-    kdnssd
-    kdoctools
-    kdsoap
-    kguiaddons
-    ki18n
-    kio
-    # libkexiv2
-    phonon
-    solid
-    syntax-highlighting
+      kactivities
+      kactivities-stats
+      karchive
+      kconfig
+      kconfigwidgets
+      kcoreaddons
+      kdbusaddons
+      kdnssd
+      kdoctools
+      kdsoap
+      kguiaddons
+      ki18n
+      kio
+      # libkexiv2
+      # phonon
+      solid
+      syntax-highlighting
 
-    samba
-    libssh
-    libmtp
-    libimobiledevice
-    gperf
-    libtirpc
-    openexr
-    taglib
-    libappimage
-  ];
+      samba
+      libssh
+      libmtp
+      libimobiledevice
+      gperf
+      libtirpc
+      openexr
+      taglib
+      libappimage
+    ];
 
   meta = kio-extras.meta;
 }
diff --git a/pkgs/kde/plasma/kwayland-integration/default.nix b/pkgs/kde/plasma/kwayland-integration/default.nix
index 1f4790f09a29..d5cac90a030b 100644
--- a/pkgs/kde/plasma/kwayland-integration/default.nix
+++ b/pkgs/kde/plasma/kwayland-integration/default.nix
@@ -7,6 +7,7 @@
   libsForQt5,
   wayland-scanner,
 
+  extra-cmake-modules,
   plasma-wayland-protocols,
   wayland,
   wayland-protocols,
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    libsForQt5.extra-cmake-modules
+    extra-cmake-modules
   ];
 
   buildInputs = [
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
index 900e7a3a5953..dffe6bbe34e7 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
@@ -5,7 +5,8 @@
   fetchpatch,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   boost,
   gettext,
   libime,
@@ -46,7 +47,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext
     fcitx5-lua
   ];
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
index 4c37576ecc04..884d77a7005d 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   fcitx5,
   lua,
   gettext,
@@ -21,7 +22,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext
   ];
 
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index 3674a7c0bb48..8502124a24d0 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   fcitx5,
   gettext,
   qtbase,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext
     wrapQtAppsHook
   ];
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
index 931da19219ca..0bf72df3c504 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   gettext,
   fcitx5,
   fcitx5-qt,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     gettext
     pkg-config
   ];
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
index 9d72e72cbf16..93c10d2ea130 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
   fcitx5,
   fcitx5-qt,
   gettext,
@@ -23,7 +24,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    pkg-config
+    kdePackages.extra-cmake-modules
     gettext # msgfmt
   ];
 
diff --git a/pkgs/tools/misc/antimicrox/default.nix b/pkgs/tools/misc/antimicrox/default.nix
index 9ad2eb2460d8..aa5fc1597bb4 100644
--- a/pkgs/tools/misc/antimicrox/default.nix
+++ b/pkgs/tools/misc/antimicrox/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   cmake,
-  extra-cmake-modules,
+  kdePackages,
   pkg-config,
   itstool,
   udevCheckHook,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     pkg-config
     itstool
     udevCheckHook
