From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtModule: always add pkg-config to nativeBuildInputs
Date: Sun, 01 Nov 2026 12:47:06 +0000
Message-ID: <581736.patch.c2994e7ebf56@nixpkgs.nixlore.dev>
In-Reply-To: <581736@nixpkgs.nixlore.dev>
References: <581736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581736/commits/c2994e7ebf5698a23bad953bbb5861f974789fd6
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is used in 83 files in the Qt organization, and thus seems like a
good fit to add to every Qt build.

https://www.github.com/search?q=org%3Aqt+%2Ffind_package%5C%28pkgconfig%2F&type=code
---
 pkgs/development/libraries/qt-6/modules/qtconnectivity.nix      | 2 --
 .../development/libraries/qt-6/modules/qtmultimedia/default.nix | 2 --
 pkgs/development/libraries/qt-6/modules/qtpositioning.nix       | 2 --
 pkgs/development/libraries/qt-6/modules/qtserialport.nix        | 2 --
 pkgs/development/libraries/qt-6/modules/qtspeech.nix            | 2 --
 pkgs/development/libraries/qt-6/modules/qtsvg.nix               | 2 --
 pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix   | 2 --
 pkgs/development/libraries/qt-6/modules/qtwayland.nix           | 2 --
 pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix | 2 --
 pkgs/development/libraries/qt-6/qtModule.nix                    | 2 ++
 10 files changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix b/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
index d0f228419b3e..0d8bb2948960 100644
--- a/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
@@ -6,12 +6,10 @@
   qtdeclarative,
   bluez,
   pcsclite,
-  pkg-config,
 }:
 
 qtModule {
   pname = "qtconnectivity";
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pcsclite
     bluez
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 9ca66b53f4c5..6c6bf91df381 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -7,7 +7,6 @@
   qtquick3d,
   qtshadertools,
   qtsvg,
-  pkg-config,
   alsa-lib,
   gstreamer,
   gst-plugins-bad,
@@ -28,7 +27,6 @@
 
 qtModule {
   pname = "qtmultimedia";
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     ffmpeg
   ]
diff --git a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
index f0f8a3f525be..b7240ee91339 100644
--- a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
@@ -3,7 +3,6 @@
   qtbase,
   qtdeclarative,
   qtserialport,
-  pkg-config,
   openssl,
 }:
 
@@ -14,6 +13,5 @@ qtModule {
     qtdeclarative
     qtserialport
   ];
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtserialport.nix b/pkgs/development/libraries/qt-6/modules/qtserialport.nix
index 359f665df5f4..95a7f8e40e9b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtserialport.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtserialport.nix
@@ -5,11 +5,9 @@
   qtbase,
   udev,
   udevSupport ? stdenv.hostPlatform.isLinux,
-  pkg-config,
 }:
 
 qtModule {
   pname = "qtserialport";
-  nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ qtbase ] ++ lib.optionals udevSupport [ udev ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
index 4867bcaf7ee9..994349e98cb2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtspeech.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
@@ -4,7 +4,6 @@
   stdenv,
   qtbase,
   qtmultimedia,
-  pkg-config,
   flite,
   alsa-lib,
   speechd-minimal,
@@ -12,7 +11,6 @@
 
 qtModule {
   pname = "qtspeech";
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     flite
     alsa-lib
diff --git a/pkgs/development/libraries/qt-6/modules/qtsvg.nix b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
index 5937c0c741d0..23c3f1557d9f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
@@ -5,7 +5,6 @@
   jasper,
   libmng,
   zlib,
-  pkg-config,
   lib,
   stdenv,
 }:
@@ -23,5 +22,4 @@ qtModule {
     libmng
     zlib
   ];
-  nativeBuildInputs = [ pkg-config ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index 4c9f449f5a19..ca2b08531c86 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -4,7 +4,6 @@
   qtdeclarative,
   qtsvg,
   hunspell,
-  pkg-config,
 }:
 
 qtModule {
@@ -15,5 +14,4 @@ qtModule {
     qtsvg
     hunspell
   ];
-  nativeBuildInputs = [ pkg-config ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 54fc9cac7e3c..9e962b19bd13 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -5,7 +5,6 @@
   qtModule,
   qtbase,
   qtdeclarative,
-  pkg-config,
   libdrm,
 }:
 
@@ -17,7 +16,6 @@ qtModule {
     qtdeclarative
   ];
   buildInputs = [ libdrm ];
-  nativeBuildInputs = [ pkg-config ];
 
   cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "-DQt6WaylandScannerTools_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6WaylandScannerTools"
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 386238f746c1..e0072841f1f8 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -11,7 +11,6 @@
   flex,
   gperf,
   ninja,
-  pkg-config,
   python3,
   which,
   nodejs,
@@ -87,7 +86,6 @@ qtModule {
     flex
     gperf
     ninja
-    pkg-config
     (python3.withPackages (ps: with ps; [ html5lib ]))
     which
     gn
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index fe2257159dd7..34860448aad6 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -5,6 +5,7 @@
   cmake,
   ninja,
   perl,
+  pkg-config,
   moveBuildTree,
   srcs,
   patches ? [ ],
@@ -31,6 +32,7 @@ stdenv.mkDerivation (
         cmake
         ninja
         perl
+        pkg-config
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
     propagatedBuildInputs =
