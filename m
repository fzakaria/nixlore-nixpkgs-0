From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] various: fix pname misuse in exec argument of makeDesktopItem
Date: Sat, 07 Mar 2026 09:13:51 +0000
Message-ID: <497499.patch.c9d02b0bbc01@nixpkgs.nixlore.dev>
In-Reply-To: <497499@nixpkgs.nixlore.dev>
References: <497499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497499/commits/c9d02b0bbc013d7d553b05ab51c81239fdb0c485
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there shouldn't be any rebuilds

these were either replaced by meta.mainProgram or the value of pname directly
---
 .../video/jellyfin-mpv-shim/default.nix       |  2 +-
 .../by-name/_9/_90secondportraits/package.nix | 38 ++++++++-----------
 pkgs/by-name/ab/abaddon/package.nix           |  2 +-
 pkgs/by-name/an/antares/package.nix           |  2 +-
 pkgs/by-name/ar/ariang/package.nix            |  2 +-
 .../au/autenticacao-gov-pt-bin/package.nix    |  2 +-
 pkgs/by-name/ca/camunda-modeler/package.nix   |  2 +-
 pkgs/by-name/di/digital/package.nix           |  2 +-
 .../em/emuflight-configurator/package.nix     |  2 +-
 pkgs/by-name/ex/exactaudiocopy/package.nix    |  2 +-
 .../ex/expresslrs-configurator/package.nix    |  2 +-
 pkgs/by-name/fr/freedroid/package.nix         |  2 +-
 pkgs/by-name/fr/freenukum/package.nix         |  2 +-
 pkgs/by-name/gn/gnubg/package.nix             |  2 +-
 pkgs/by-name/ha/hamsket/package.nix           |  2 +-
 pkgs/by-name/in/inav-configurator/package.nix |  2 +-
 pkgs/by-name/iv/ivan/package.nix              |  2 +-
 pkgs/by-name/jp/jprofiler/package.nix         |  2 +-
 pkgs/by-name/mi/mission-planner/package.nix   |  2 +-
 pkgs/by-name/mu/mupdf/package.nix             |  2 +-
 pkgs/by-name/my/mycrypto/package.nix          |  2 +-
 pkgs/by-name/op/open-ecard/package.nix        |  2 +-
 pkgs/by-name/po/popcorntime/package.nix       |  2 +-
 pkgs/by-name/py/pymol/package.nix             |  2 +-
 pkgs/by-name/ro/roomeqwizard/package.nix      |  2 +-
 .../sh/shattered-pixel-dungeon/generic.nix    |  2 +-
 pkgs/by-name/si/sienna/package.nix            |  2 +-
 pkgs/by-name/to/tome2/package.nix             |  2 +-
 pkgs/by-name/tr/transgui/package.nix          |  2 +-
 pkgs/by-name/tu/tusk/package.nix              |  2 +-
 pkgs/by-name/wo/worldpainter/package.nix      |  2 +-
 31 files changed, 46 insertions(+), 52 deletions(-)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 3a1658a70d2e..ada59917ead6 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -91,7 +91,7 @@ buildPythonApplication rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       icon = pname;
       desktopName = "Jellyfin MPV Shim";
       categories = [
diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index 557871e714e4..1e2e77491acd 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -12,29 +12,8 @@
   zip,
 }:
 
-let
-  pname = "90secondportraits";
-
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
-    sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
-  };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "90secondportraits";
-      exec = pname;
-      icon = icon;
-      comment = "A silly speed painting game";
-      desktopName = "90 Second Portraits";
-      genericName = "90secondportraits";
-      categories = [ "Game" ];
-    })
-  ];
-
-in
 stdenv.mkDerivation rec {
-  inherit pname desktopItems;
+  pname = "90secondportraits";
   version = "1.01b";
 
   src = fetchFromGitHub {
@@ -53,6 +32,21 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "90secondportraits";
+      exec = meta.mainProgram;
+      icon = fetchurl {
+        url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
+        sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
+      };
+      comment = "A silly speed painting game";
+      desktopName = "90 Second Portraits";
+      genericName = "90secondportraits";
+      categories = [ "Game" ];
+    })
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
diff --git a/pkgs/by-name/ab/abaddon/package.nix b/pkgs/by-name/ab/abaddon/package.nix
index 538a35f6f8e9..f80d80908d96 100644
--- a/pkgs/by-name/ab/abaddon/package.nix
+++ b/pkgs/by-name/ab/abaddon/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       desktopName = "Abaddon";
       genericName = meta.description;
       startupWMClass = pname;
diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index 7065275bf22c..a3cfef231795 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -68,7 +68,7 @@ buildNpmPackage rec {
     (makeDesktopItem {
       name = pname;
       desktopName = "Antares SQL";
-      exec = pname;
+      exec = "antares";
       icon = pname;
       terminal = false;
       type = "Application";
diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 45ec0b597869..aadc3ba61824 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -53,7 +53,7 @@ buildNpmPackage rec {
       desktopName = "AriaNg";
       genericName = meta.description;
       comment = meta.description;
-      exec = pname;
+      exec = "ariang";
       icon = pname;
       terminal = false;
       type = "Application";
diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index 844ffc8788b9..043fdab10dad 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = "autenticacao-gov-pt-bin";
       desktopName = "Autenticação.gov";
       genericName = "Portuguese eID Data";
       comment = "Middleware for Electronic Identification in Portugal";
diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
index fde12b337f56..b2f64f970149 100644
--- a/pkgs/by-name/ca/camunda-modeler/package.nix
+++ b/pkgs/by-name/ca/camunda-modeler/package.nix
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       desktopName = "Camunda Modeler";
       icon = pname;
       keywords = [
diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index 676cb42771f0..9d2799a80915 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -19,7 +19,7 @@ let
     name = pname;
     desktopName = "Digital";
     comment = "Easy-to-use digital logic designer and circuit simulator";
-    exec = pname;
+    exec = meta.mainProgram;
     icon = pname;
     categories = [
       "Education"
diff --git a/pkgs/by-name/em/emuflight-configurator/package.nix b/pkgs/by-name/em/emuflight-configurator/package.nix
index 39278b284b08..20251fe95b5b 100644
--- a/pkgs/by-name/em/emuflight-configurator/package.nix
+++ b/pkgs/by-name/em/emuflight-configurator/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       icon = pname;
       comment = "Emuflight configuration tool";
       desktopName = "Emuflight Configurator";
diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index ad012b56dea6..a1ad18bb767d 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -66,7 +66,7 @@ let
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = "exact-audio-copy";
     comment = "Audio Grabber for CDs";
     desktopName = "Exact Audio Copy";
     categories = [
diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
index 7a6e3f06ed44..d789c97a9597 100644
--- a/pkgs/by-name/ex/expresslrs-configurator/package.nix
+++ b/pkgs/by-name/ex/expresslrs-configurator/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       icon = pname;
       desktopName = "ExpressLRS Configurator";
       comment = "Configuration tool for ExpressLRS";
diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
index e07476a0d96c..9829db380a6f 100644
--- a/pkgs/by-name/fr/freedroid/package.nix
+++ b/pkgs/by-name/fr/freedroid/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       icon = pname;
       desktopName = "Freedroid Classic";
       comment = "A clone of the classic game 'Paradroid' on Commodore 64";
diff --git a/pkgs/by-name/fr/freenukum/package.nix b/pkgs/by-name/fr/freenukum/package.nix
index 43ca519e2062..27b4584a71a0 100644
--- a/pkgs/by-name/fr/freenukum/package.nix
+++ b/pkgs/by-name/fr/freenukum/package.nix
@@ -17,7 +17,7 @@ let
   desktopItem = makeDesktopItem {
     desktopName = pname;
     name = pname;
-    exec = pname;
+    exec = "freenukum";
     icon = pname;
     comment = description;
     categories = [
diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
index 0452f83c0f7d..6a0028d96321 100644
--- a/pkgs/by-name/gn/gnubg/package.nix
+++ b/pkgs/by-name/gn/gnubg/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
       name = pname;
       genericName = "Backgammon";
       comment = meta.description;
-      exec = pname;
+      exec = "gnubg";
       icon = pname;
       categories = [
         "Game"
diff --git a/pkgs/by-name/ha/hamsket/package.nix b/pkgs/by-name/ha/hamsket/package.nix
index 94320d1c30d1..10a0c1f4a5f6 100644
--- a/pkgs/by-name/ha/hamsket/package.nix
+++ b/pkgs/by-name/ha/hamsket/package.nix
@@ -18,7 +18,7 @@ let
     makeDesktopItem {
       desktopName = "Hamsket";
       name = pname;
-      exec = pname;
+      exec = "hamsket";
       icon = pname;
       categories = [ "Network" ];
     }
diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
index ffb5ad7d11e6..a75bde5c6981 100644
--- a/pkgs/by-name/in/inav-configurator/package.nix
+++ b/pkgs/by-name/in/inav-configurator/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = meta.mainProgram;
       icon = pname;
       comment = "iNavFlight configuration tool";
       desktopName = "iNav Configurator";
diff --git a/pkgs/by-name/iv/ivan/package.nix b/pkgs/by-name/iv/ivan/package.nix
index 8564d3c3b2de..8ead15249035 100644
--- a/pkgs/by-name/iv/ivan/package.nix
+++ b/pkgs/by-name/iv/ivan/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   # Create "ivan.desktop" file
   ivanDesktop = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     icon = "ivan.png";
     desktopName = "IVAN";
     genericName = pname;
diff --git a/pkgs/by-name/jp/jprofiler/package.nix b/pkgs/by-name/jp/jprofiler/package.nix
index 3e380282639a..a8024f55cc1f 100644
--- a/pkgs/by-name/jp/jprofiler/package.nix
+++ b/pkgs/by-name/jp/jprofiler/package.nix
@@ -47,7 +47,7 @@ let
   desktopItems = [
     (makeDesktopItem {
       name = pname;
-      exec = pname;
+      exec = "jprofiler";
       icon = pname;
       comment = meta.description;
       desktopName = nameApp;
diff --git a/pkgs/by-name/mi/mission-planner/package.nix b/pkgs/by-name/mi/mission-planner/package.nix
index 662ae3430fa9..8444917c136e 100644
--- a/pkgs/by-name/mi/mission-planner/package.nix
+++ b/pkgs/by-name/mi/mission-planner/package.nix
@@ -13,7 +13,7 @@ let
   pname = "mission-planner";
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     icon = pname;
     comment = "MissionPlanner GCS & Ardupilot configuration tool";
     desktopName = "MissionPlanner";
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index b1ead05e2aab..9e730c203b8b 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -190,7 +190,7 @@ stdenv.mkDerivation rec {
       desktopName = pname;
       comment = meta.description;
       icon = "mupdf";
-      exec = "${pname} %f";
+      exec = "${meta.mainProgram} %f";
       terminal = false;
       mimeTypes = [
         "application/epub+zip"
diff --git a/pkgs/by-name/my/mycrypto/package.nix b/pkgs/by-name/my/mycrypto/package.nix
index 670ddfe2e0ad..8a51ddbe4104 100644
--- a/pkgs/by-name/my/mycrypto/package.nix
+++ b/pkgs/by-name/my/mycrypto/package.nix
@@ -23,7 +23,7 @@ let
     name = pname;
     desktopName = pname;
     comment = "MyCrypto is a free, open-source interface for interacting with the blockchain";
-    exec = pname;
+    exec = meta.mainProgram;
     icon = "mycrypto";
     categories = [ "Finance" ];
   };
diff --git a/pkgs/by-name/op/open-ecard/package.nix b/pkgs/by-name/op/open-ecard/package.nix
index 70a56c1c2d77..21d7b060c184 100644
--- a/pkgs/by-name/op/open-ecard/package.nix
+++ b/pkgs/by-name/op/open-ecard/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     genericName = "eCard App";
     comment = "Client side implementation of the eCard-API-Framework";
     icon = "oec_logo_bg-transparent.svg";
-    exec = pname;
+    exec = meta.mainProgram;
     categories = [
       "Utility"
       "Security"
diff --git a/pkgs/by-name/po/popcorntime/package.nix b/pkgs/by-name/po/popcorntime/package.nix
index 3c108c50e007..a651032e2838 100644
--- a/pkgs/by-name/po/popcorntime/package.nix
+++ b/pkgs/by-name/po/popcorntime/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     icon = pname;
     comment = meta.description;
     genericName = meta.description;
diff --git a/pkgs/by-name/py/pymol/package.nix b/pkgs/by-name/py/pymol/package.nix
index 596482a0ea8e..dcc8e92cf782 100644
--- a/pkgs/by-name/py/pymol/package.nix
+++ b/pkgs/by-name/py/pymol/package.nix
@@ -22,7 +22,7 @@ let
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     desktopName = "PyMol Molecular Graphics System";
     genericName = "Molecular Modeler";
     comment = description;
diff --git a/pkgs/by-name/ro/roomeqwizard/package.nix b/pkgs/by-name/ro/roomeqwizard/package.nix
index 7b1a63fb7685..ddbc6731e0d3 100644
--- a/pkgs/by-name/ro/roomeqwizard/package.nix
+++ b/pkgs/by-name/ro/roomeqwizard/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     icon = pname;
     desktopName = "REW";
     genericName = "Software for audio measurements";
diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
index 9c2a4b12d5c9..bdcbef64e5e6 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
@@ -48,7 +48,7 @@ let
     inherit desktopName;
     comment = meta.description;
     icon = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     terminal = false;
     categories = [
       "Game"
diff --git a/pkgs/by-name/si/sienna/package.nix b/pkgs/by-name/si/sienna/package.nix
index b5271de0fcaf..2c66a5c8c9ce 100644
--- a/pkgs/by-name/si/sienna/package.nix
+++ b/pkgs/by-name/si/sienna/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = "sienna";
-      exec = pname;
+      exec = meta.mainProgram;
       icon = icon;
       comment = "Fast-paced one button platformer";
       desktopName = "Sienna";
diff --git a/pkgs/by-name/to/tome2/package.nix b/pkgs/by-name/to/tome2/package.nix
index 4b2ce79a258b..d1993efdb9bb 100644
--- a/pkgs/by-name/to/tome2/package.nix
+++ b/pkgs/by-name/to/tome2/package.nix
@@ -16,7 +16,7 @@ let
   desktopItem = makeDesktopItem {
     desktopName = pname;
     name = pname;
-    exec = "${pname}-x11";
+    exec = "tome2-x11";
     icon = pname;
     comment = description;
     type = "Application";
diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index 2b5a6958a8ee..9c83ae07ee06 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = "${pname} %U";
+    exec = "${meta.mainProgram} %U";
     icon = pname;
     type = "Application";
     comment = meta.description;
diff --git a/pkgs/by-name/tu/tusk/package.nix b/pkgs/by-name/tu/tusk/package.nix
index e25a64dad150..9dbb66f0539d 100644
--- a/pkgs/by-name/tu/tusk/package.nix
+++ b/pkgs/by-name/tu/tusk/package.nix
@@ -16,7 +16,7 @@ let
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = pname;
+    exec = meta.mainProgram;
     icon = icon;
     desktopName = pname;
     genericName = "Evernote desktop app";
diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
index 5203e791de79..492abea1becf 100644
--- a/pkgs/by-name/wo/worldpainter/package.nix
+++ b/pkgs/by-name/wo/worldpainter/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     (makeDesktopItem {
       name = pname;
       desktopName = pname;
-      exec = pname;
+      exec = "worldpainter";
       icon = pname;
       terminal = false;
       type = "Application";
