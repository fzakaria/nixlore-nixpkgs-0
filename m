From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] kdePackages: Gear 25.04.3 -> 25.08.0
Date: Sun, 10 Aug 2025 10:36:54 +0000
Message-ID: <432489.patch.5b768012c95c@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/5b768012c95cff6de84dad7e063d389299202895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/angelfish/default.nix           |    2 +-
 pkgs/kde/gear/artikulate/default.nix          |    2 -
 pkgs/kde/gear/cervisia/default.nix            |    6 -
 pkgs/kde/gear/default.nix                     |    1 -
 pkgs/kde/gear/dolphin/default.nix             |    7 +-
 pkgs/kde/gear/dragon/default.nix              |    9 +-
 pkgs/kde/gear/gwenview/default.nix            |    8 +-
 pkgs/kde/gear/juk/default.nix                 |    4 +-
 pkgs/kde/gear/kamoso/default.nix              |   18 +-
 pkgs/kde/gear/kdenlive/default.nix            |    3 +-
 pkgs/kde/gear/kdenlive/dependency-paths.patch |   19 +-
 pkgs/kde/gear/kig/default.nix                 |    2 -
 .../add-nixos-man-db-config-path.patch        |   13 -
 pkgs/kde/gear/kio-extras/default.nix          |    4 -
 pkgs/kde/gear/kqtquickcharts/default.nix      |    9 +-
 pkgs/kde/gear/ktouch/default.nix              |    9 +-
 pkgs/kde/gear/neochat/default.nix             |    2 +
 pkgs/kde/generated/sources/gear.json          | 1499 ++++++++---------
 18 files changed, 804 insertions(+), 813 deletions(-)
 delete mode 100644 pkgs/kde/gear/cervisia/default.nix
 delete mode 100644 pkgs/kde/gear/kio-extras/add-nixos-man-db-config-path.patch

diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index 49c578b1c3d3..42fe1f1753c7 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -16,7 +16,7 @@ mkKdeDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version;
     src = sources.${pname};
-    hash = "sha256-FgzmWw8FZb+DNSf2n6H14Rq07+x1LzG9hX4hFetuqDw=";
+    hash = "sha256-aGpmkuw7Y0PRFp0+0ozv5/A80O2T9lMN9SJfKfExx/o=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/gear/artikulate/default.nix b/pkgs/kde/gear/artikulate/default.nix
index 60bd663852ee..fc8ba7d2fec9 100644
--- a/pkgs/kde/gear/artikulate/default.nix
+++ b/pkgs/kde/gear/artikulate/default.nix
@@ -6,6 +6,4 @@ mkKdeDerivation {
   pname = "artikulate";
 
   extraBuildInputs = [ qtmultimedia ];
-  # FIXME(qt5)
-  meta.broken = true;
 }
diff --git a/pkgs/kde/gear/cervisia/default.nix b/pkgs/kde/gear/cervisia/default.nix
deleted file mode 100644
index 804cd7bed758..000000000000
--- a/pkgs/kde/gear/cervisia/default.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ mkKdeDerivation }:
-mkKdeDerivation {
-  pname = "cervisia";
-  # FIXME(qt5)
-  meta.broken = true;
-}
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index d049e0d35398..b15d0b0ec644 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -27,7 +27,6 @@
   calindori = callPackage ./calindori { };
   calligra = callPackage ./calligra { };
   cantor = callPackage ./cantor { };
-  cervisia = callPackage ./cervisia { };
   colord-kde = callPackage ./colord-kde { };
   dolphin = callPackage ./dolphin { };
   dolphin-plugins = callPackage ./dolphin-plugins { };
diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index df4c4c3bdaf3..1ed6a97e44b3 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -1,4 +1,9 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  qtmultimedia,
+}:
 mkKdeDerivation {
   pname = "dolphin";
+
+  extraBuildInputs = [ qtmultimedia ];
 }
diff --git a/pkgs/kde/gear/dragon/default.nix b/pkgs/kde/gear/dragon/default.nix
index db28172a7dfe..e579ed5ecd30 100644
--- a/pkgs/kde/gear/dragon/default.nix
+++ b/pkgs/kde/gear/dragon/default.nix
@@ -1,18 +1,23 @@
 {
   mkKdeDerivation,
+  pkg-config,
+  qtmultimedia,
   kconfigwidgets,
   kparts,
   kxmlgui,
-  phonon,
+  ffmpeg,
 }:
 mkKdeDerivation {
   pname = "dragon";
 
+  extraNativeBuildInputs = [ pkg-config ];
+
   extraBuildInputs = [
+    qtmultimedia
     kconfigwidgets
     kparts
     kxmlgui
-    phonon
+    ffmpeg
   ];
 
   meta.mainProgram = "dragon";
diff --git a/pkgs/kde/gear/gwenview/default.nix b/pkgs/kde/gear/gwenview/default.nix
index 55d5a8b7d331..3af8870f0d17 100644
--- a/pkgs/kde/gear/gwenview/default.nix
+++ b/pkgs/kde/gear/gwenview/default.nix
@@ -1,10 +1,9 @@
 {
   mkKdeDerivation,
+  qtmultimedia,
   qtsvg,
   qtwayland,
   qtimageformats,
-  phonon,
-  phonon-vlc,
   pkg-config,
   cfitsio,
   exiv2,
@@ -18,14 +17,13 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
+    qtmultimedia
     qtsvg
     qtwayland
+
     # adds support for webp and other image formats
     qtimageformats
 
-    phonon
-    phonon-vlc
-
     cfitsio
     exiv2
     baloo
diff --git a/pkgs/kde/gear/juk/default.nix b/pkgs/kde/gear/juk/default.nix
index 4ef36a9a6b14..7223ee3a7966 100644
--- a/pkgs/kde/gear/juk/default.nix
+++ b/pkgs/kde/gear/juk/default.nix
@@ -1,15 +1,15 @@
 {
   mkKdeDerivation,
+  qtmultimedia,
   qtsvg,
-  phonon,
   taglib,
 }:
 mkKdeDerivation {
   pname = "juk";
 
   extraBuildInputs = [
+    qtmultimedia
     qtsvg
-    phonon
     taglib
   ];
 
diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index fa86b87f2f8d..f6d841900521 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -1,6 +1,18 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  pkg-config,
+  gst_all_1,
+}:
 mkKdeDerivation {
   pname = "kamoso";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [
+    gst_all_1.gst-plugins-base
+    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
 }
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 442387782d45..2b6ce0de6fc5 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -1,7 +1,6 @@
 {
   mkKdeDerivation,
   replaceVars,
-  mediainfo,
   mlt,
   glaxnimate,
   ffmpeg-full,
@@ -20,7 +19,7 @@ mkKdeDerivation {
 
   patches = [
     (replaceVars ./dependency-paths.patch {
-      inherit mediainfo mlt glaxnimate;
+      inherit mlt glaxnimate;
       ffmpeg = ffmpeg-full;
     })
   ];
diff --git a/pkgs/kde/gear/kdenlive/dependency-paths.patch b/pkgs/kde/gear/kdenlive/dependency-paths.patch
index 4faaf6135617..acc9d1e33199 100644
--- a/pkgs/kde/gear/kdenlive/dependency-paths.patch
+++ b/pkgs/kde/gear/kdenlive/dependency-paths.patch
@@ -1,7 +1,8 @@
-diff -u b/src/kdenlivesettings.kcfg b/src/kdenlivesettings.kcfg
---- b/src/kdenlivesettings.kcfg
+diff --git a/src/kdenlivesettings.kcfg b/src/kdenlivesettings.kcfg
+index d92555f0b5..a7b32b5183 100644
+--- a/src/kdenlivesettings.kcfg
 +++ b/src/kdenlivesettings.kcfg
-@@ -517,7 +517,7 @@
+@@ -628,7 +628,7 @@
    <group name="env">
      <entry name="mltpath" type="Path">
        <label>Mlt framework install path.</label>
@@ -10,7 +11,7 @@ diff -u b/src/kdenlivesettings.kcfg b/src/kdenlivesettings.kcfg
      </entry>
  
      <entry name="kdenliverendererpath" type="Path">
-@@ -527,27 +527,27 @@
+@@ -638,22 +638,22 @@
  
      <entry name="meltpath" type="Path">
        <label>Mlt melt renderer install path.</label>
@@ -36,17 +37,13 @@ diff -u b/src/kdenlivesettings.kcfg b/src/kdenlivesettings.kcfg
 +      <default>@ffmpeg@/bin/ffprobe</default>
      </entry>
  
-     <entry name="mediainfopath" type="Path">
-       <label>mediaInfo binary path.</label>
--      <default></default>
-+      <default>@mediainfo@/bin/mediainfo</default>
-     </entry>
- 
      <entry name="processingthreads" type="Int">
-@@ -657,5 +657,5 @@
+@@ -758,7 +758,7 @@
+ 
      <entry name="glaxnimatePath" type="String">
        <label>Path to the Glaxnimate application.</label>
 -      <default></default>
 +      <default>@glaxnimate@/bin/glaxnimate</default>
      </entry>
+ 
      <entry name="nice_tasks" type="Bool">
diff --git a/pkgs/kde/gear/kig/default.nix b/pkgs/kde/gear/kig/default.nix
index 8a1761644378..dd2f827e1afd 100644
--- a/pkgs/kde/gear/kig/default.nix
+++ b/pkgs/kde/gear/kig/default.nix
@@ -1,6 +1,4 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kig";
-  # FIXME(qt5)
-  meta.broken = true;
 }
diff --git a/pkgs/kde/gear/kio-extras/add-nixos-man-db-config-path.patch b/pkgs/kde/gear/kio-extras/add-nixos-man-db-config-path.patch
deleted file mode 100644
index 275e6121c17f..000000000000
--- a/pkgs/kde/gear/kio-extras/add-nixos-man-db-config-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/man/kio_man.cpp b/man/kio_man.cpp
-index a2fb6dbf5..cb6f373bc 100644
---- a/man/kio_man.cpp
-+++ b/man/kio_man.cpp
-@@ -868,6 +868,8 @@ void MANProtocol::constructPath(QStringList &constr_path, QStringList constr_cat
-         mc.setFileName("/etc/manpath.config"); // SuSE, Debian
-     if (!mc.exists())
-         mc.setFileName("/etc/man.config"); // Mandrake
-+    if (!mc.exists())
-+        mc.setFileName("/run/current-system/etc/man_db.conf"); // NixOS
- 
-     if (mc.open(QIODevice::ReadOnly)) {
-         QTextStream is(&mc);
diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
index 5bcf4b605069..2260feeac62c 100644
--- a/pkgs/kde/gear/kio-extras/default.nix
+++ b/pkgs/kde/gear/kio-extras/default.nix
@@ -19,10 +19,6 @@
 mkKdeDerivation {
   pname = "kio-extras";
 
-  patches = [
-    # An upstream merge request is pending for this https://invent.kde.org/network/kio-extras/-/merge_requests/422
-    ./add-nixos-man-db-config-path.patch
-  ];
   extraNativeBuildInputs = [
     pkg-config
     gperf
diff --git a/pkgs/kde/gear/kqtquickcharts/default.nix b/pkgs/kde/gear/kqtquickcharts/default.nix
index 310b50170b15..018946b6b6b2 100644
--- a/pkgs/kde/gear/kqtquickcharts/default.nix
+++ b/pkgs/kde/gear/kqtquickcharts/default.nix
@@ -1,6 +1,9 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  qtdeclarative,
+}:
 mkKdeDerivation {
   pname = "kqtquickcharts";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraBuildInputs = [ qtdeclarative ];
 }
diff --git a/pkgs/kde/gear/ktouch/default.nix b/pkgs/kde/gear/ktouch/default.nix
index 6955dc3f0402..b0ddfae9e07f 100644
--- a/pkgs/kde/gear/ktouch/default.nix
+++ b/pkgs/kde/gear/ktouch/default.nix
@@ -1,6 +1,9 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  kqtquickcharts,
+}:
 mkKdeDerivation {
   pname = "ktouch";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraBuildInputs = [ kqtquickcharts ];
 }
diff --git a/pkgs/kde/gear/neochat/default.nix b/pkgs/kde/gear/neochat/default.nix
index ed064857e5f9..100cd522c551 100644
--- a/pkgs/kde/gear/neochat/default.nix
+++ b/pkgs/kde/gear/neochat/default.nix
@@ -1,6 +1,7 @@
 {
   mkKdeDerivation,
   qtlocation,
+  qtspeech,
   qtwebview,
 }:
 mkKdeDerivation {
@@ -8,6 +9,7 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtlocation
+    qtspeech
     qtwebview
   ];
   meta.mainProgram = "neochat";
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 45e58b54154e..ff561cc90a32 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1252 +1,1247 @@
 {
   "accessibility-inspector": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/accessibility-inspector-25.04.3.tar.xz",
-    "hash": "sha256-sVRpfMsMuhRWh8791Vk2M6aEeBXidXkOc373pfOW9M0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/accessibility-inspector-25.08.0.tar.xz",
+    "hash": "sha256-J7aZRkoesjQIEAv+Xryj3qBUR4kDCQCba6E+4Pim8ak="
   },
   "akonadi": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-25.04.3.tar.xz",
-    "hash": "sha256-BCzTMZ6t+4JUd3PlLOfUHTYdWMTpL+daUXnBV07U9d8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-25.08.0.tar.xz",
+    "hash": "sha256-17editAh87vhQQu9LBdV0/pUpyfHDrkAjcz5TmQqZk4="
   },
   "akonadi-calendar": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-calendar-25.04.3.tar.xz",
-    "hash": "sha256-lDPOyPYp9d0arbevOdS2LWBHYksdG+UoLu9eRg9Iblw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-calendar-25.08.0.tar.xz",
+    "hash": "sha256-VR1woFKKHWUah7YewoiCWxNA1Sf51yHdlfjKiwP0lds="
   },
   "akonadi-calendar-tools": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-calendar-tools-25.04.3.tar.xz",
-    "hash": "sha256-BSgd3kDmPwmv2AvQm2y1wHbXbJdpciKOJ4WX87nsUl8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-calendar-tools-25.08.0.tar.xz",
+    "hash": "sha256-J+bVrKcou9wVY4Ly54O17S+MRD3F47/DvS2JORwWbeg="
   },
   "akonadi-contacts": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-contacts-25.04.3.tar.xz",
-    "hash": "sha256-ZEO7PIaZf0LX/NpVmnqIlz/wLrDxeXbWIvuxULTYXEY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-contacts-25.08.0.tar.xz",
+    "hash": "sha256-TFkMct5WfgtrZ1X54Ft41fL/Dr3oJlQKzjhPnSU9i9M="
   },
   "akonadi-import-wizard": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-import-wizard-25.04.3.tar.xz",
-    "hash": "sha256-o5f9s3Oa1MuTwNl/eWaJqnj0j7KWXw+tXYBBYqikTBw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-import-wizard-25.08.0.tar.xz",
+    "hash": "sha256-VzXGsZgZ1XONcKDVH+7jXaH+yF+DucnP9UeRKGNlW68="
   },
   "akonadi-mime": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-mime-25.04.3.tar.xz",
-    "hash": "sha256-KViKYp5vlh7kiyglyYCEAxHxIH9+odYtRUrdrfGVxr4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-mime-25.08.0.tar.xz",
+    "hash": "sha256-9oBsraxuajJpucMeXueqa4Yxrwue3UjyPWspCeXLJfE="
   },
   "akonadi-search": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadi-search-25.04.3.tar.xz",
-    "hash": "sha256-XErwtqWJk5AGGMnp8SkbPNEqcJfHpwDgDleKUA/MYBo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-search-25.08.0.tar.xz",
+    "hash": "sha256-9j7hY2+RvO9tPINsK1zIfsDBg/XWmzc26A4saQuddcI="
   },
   "akonadiconsole": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akonadiconsole-25.04.3.tar.xz",
-    "hash": "sha256-svU1yT2KVg2Parmsn7gRHuohbIwfBwlaUmGazntbFLU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadiconsole-25.08.0.tar.xz",
+    "hash": "sha256-/ZID4ppDjraG0zsO+JtWa9CjsuA2cFfJNqryAjeufRA="
   },
   "akregator": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/akregator-25.04.3.tar.xz",
-    "hash": "sha256-/RdtttGqdN4xyxDExWizaCfXKL63TcgBepu0dotOT7c="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/akregator-25.08.0.tar.xz",
+    "hash": "sha256-zKlqmZcd7AhuKmEP5WFxVRA4mzMWrmJLPEqjEmH6eN4="
   },
   "alligator": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/alligator-25.04.3.tar.xz",
-    "hash": "sha256-fTgvQHcyphxJgCE+JRL5l6tR4DgZuqsYJKPiD2+/PS4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/alligator-25.08.0.tar.xz",
+    "hash": "sha256-uznCRPfibQbTQlFajmmIj756XqO3wiT/HwoMJxijLYw="
   },
   "analitza": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/analitza-25.04.3.tar.xz",
-    "hash": "sha256-XNaV/IOvdO7dOXByXjWmOWEgYx5Ghm78kJS85oOtYmw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/analitza-25.08.0.tar.xz",
+    "hash": "sha256-jUd/CvFLuffBUDOp14mHpwZxNa/8R/Ge3dqC52w200s="
   },
   "angelfish": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/angelfish-25.04.3.tar.xz",
-    "hash": "sha256-4iTcppe5fWwDcLEPEwW7YDNqThyOVkjJCvV2lmRsv8A="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/angelfish-25.08.0.tar.xz",
+    "hash": "sha256-CSYyWhnyzHLkpU/azsXrfLFQROYSnSjRqVmnBq0cLXw="
   },
   "arianna": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/arianna-25.04.3.tar.xz",
-    "hash": "sha256-VbNOYw/Xgz9WauOUmFClTmBVeBUjop2sbOFG0oFBW4c="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/arianna-25.08.0.tar.xz",
+    "hash": "sha256-0ytQkLvnKTxqHFHASr25aUgPW2v+vkHoaJzNHI5rug4="
   },
   "ark": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ark-25.04.3.tar.xz",
-    "hash": "sha256-+TpCjIgibWHlpjLgZgORGJcx+ArbV0glEIAVoHuxBRw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ark-25.08.0.tar.xz",
+    "hash": "sha256-OR+uegh1fdXMKwCBJRxROFk0XknTDOfxDD2l9M5Lo6A="
   },
   "artikulate": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/artikulate-25.04.3.tar.xz",
-    "hash": "sha256-QozkmwToQDrpUnV92IOCGw4jUXC5z6Dnuli4Z7+qtAQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/artikulate-25.08.0.tar.xz",
+    "hash": "sha256-knA9p1bTgOL4y3PJGSdp/BjZKuo/jbjhxul7m0yLvak="
   },
   "audex": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/audex-25.04.3.tar.xz",
-    "hash": "sha256-ioXkcXit53sXciK+r1kg+BMHCymaoKl3nQG+VX7khTA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/audex-25.08.0.tar.xz",
+    "hash": "sha256-J6xghQEyBtxGNkwFjXXTUeoJ7vjgv95WJF8odFfYXDI="
   },
   "audiocd-kio": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/audiocd-kio-25.04.3.tar.xz",
-    "hash": "sha256-RGvwclBvhHQJ++JxLu2JjxTZW+TKrUUBzQS+g8TachM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/audiocd-kio-25.08.0.tar.xz",
+    "hash": "sha256-faXOXUvpy2bmDkcdYVo9YGd2q8SHEsW2ItEd3xaVU/s="
   },
   "audiotube": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/audiotube-25.04.3.tar.xz",
-    "hash": "sha256-r3PbT7VtU5q9Ug8A9lH9nCv4i7RjrP2jq/EMRTX3d9k="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/audiotube-25.08.0.tar.xz",
+    "hash": "sha256-kCibQDNSoeWBzjD3aJtWVXul4yIF7t19/BrGk5ImZqI="
   },
   "baloo-widgets": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/baloo-widgets-25.04.3.tar.xz",
-    "hash": "sha256-Yr8dFn0OF0dNi0fUkDYpaokQCfD7Wu/yEpPHl39ukWY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/baloo-widgets-25.08.0.tar.xz",
+    "hash": "sha256-x346dh2zz8E8lqFDa/bXM5ZRQrrTDokAHJeRGbuOuyQ="
   },
   "blinken": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/blinken-25.04.3.tar.xz",
-    "hash": "sha256-dq79wPqHSmK9plWlAmDVttTghzo0geSGJVjDF5k1vLM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/blinken-25.08.0.tar.xz",
+    "hash": "sha256-ZZvGnoEcckfoAcBpYGa/uMyfcOIj9AGliwi7a9g9NaQ="
   },
   "bomber": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/bomber-25.04.3.tar.xz",
-    "hash": "sha256-Lwo3rCR9REd2bUYxO0L2QKBg4tNYlMf8mrJfrE0gJYc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/bomber-25.08.0.tar.xz",
+    "hash": "sha256-LyArNs4we6yVzTQgS69GXFmJeHoIG9sQ8ClFLcCPtR0="
   },
   "bovo": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/bovo-25.04.3.tar.xz",
-    "hash": "sha256-yOxq042+KSoExb12g5QWUFSnMqMngrsQqRldSCF46XY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/bovo-25.08.0.tar.xz",
+    "hash": "sha256-PRwUPK5uziiN6K5CiZqWLJo9TEVAVvdLySKDUdd6zCY="
   },
   "calendarsupport": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/calendarsupport-25.04.3.tar.xz",
-    "hash": "sha256-wyZUaO7NQnHR0CdpmaFtFZccitXeTr4vFqld4NJKWw0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/calendarsupport-25.08.0.tar.xz",
+    "hash": "sha256-OGynFmP0HhMTnlOEfLr0fSKA/o0pkH6NmYnf7Cuqs5c="
   },
   "calindori": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/calindori-25.04.3.tar.xz",
-    "hash": "sha256-RjPCGA9tm/DWidr7SRzmz0N9P9N6s6k+hRcbLbHrYhE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/calindori-25.08.0.tar.xz",
+    "hash": "sha256-RQDAPYHiRG76KwWhG7ghv5ZwdkreG+hz3xDrLizwJaY="
   },
   "calligra": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/calligra-25.04.3.tar.xz",
-    "hash": "sha256-JtdaZ+yooTeEm8kl2g9l9J8Rwp6fx1NGyy1mJwNubU8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/calligra-25.08.0.tar.xz",
+    "hash": "sha256-M2b1KM4c+s2PBbJKofKZsnu9bxMyLO/j2KXJCeFvEaA="
   },
   "cantor": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/cantor-25.04.3.tar.xz",
-    "hash": "sha256-Gncyo0vHA/L+vs6wdPsoJ/hK35E7hsEVVT1zoutnrwU="
-  },
-  "cervisia": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/cervisia-25.04.3.tar.xz",
-    "hash": "sha256-DoxK5vsUer3/uCayX7aHAdQaKQHb7it0ARUFo+08eyg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/cantor-25.08.0.tar.xz",
+    "hash": "sha256-XJj6NrrDUApX0HgToQG+cJxYqgq3VdTJyforP4g2I40="
   },
   "colord-kde": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/colord-kde-25.04.3.tar.xz",
-    "hash": "sha256-vOvkdzd1DQZunFVgp/k5i75jJ88mVxSzxwik0dbqGAM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/colord-kde-25.08.0.tar.xz",
+    "hash": "sha256-c6YZ3lMcdghpc+/ODuGhUgvThc/y5XCOKSESM1TEVSo="
   },
   "dolphin": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/dolphin-25.04.3.tar.xz",
-    "hash": "sha256-6CL68C09cn+vFHierNMxKIy4p0u5uYgfHnzReJdSw/E="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/dolphin-25.08.0.tar.xz",
+    "hash": "sha256-3dXlYiWUeSSQaVmZGIxiFcOggheHxx37V9v90I4c6TU="
   },
   "dolphin-plugins": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/dolphin-plugins-25.04.3.tar.xz",
-    "hash": "sha256-SWbquJn/qRQ9Avu3rcSDnorW9q2X/RsIPKa0iKPfvT4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/dolphin-plugins-25.08.0.tar.xz",
+    "hash": "sha256-TnVSUl3Dow1uUhuc5dfjTesLrDR0xiGJSxFWenQ+zM8="
   },
   "dragon": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/dragon-25.04.3.tar.xz",
-    "hash": "sha256-QbS7dVBSFHxd6O2Ops1sd7IegEyV1r4hQ6k2nsyfd8I="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/dragon-25.08.0.tar.xz",
+    "hash": "sha256-tywG8c5GXdPXvkfWnsOjWI3dRkzA9dNRqNftR8hYRqk="
   },
   "elisa": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/elisa-25.04.3.tar.xz",
-    "hash": "sha256-FuTjip59z5tCRBxmcH1bu1Ku9clUItjuBKSiHn8Vc5I="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/elisa-25.08.0.tar.xz",
+    "hash": "sha256-dgKcVOknhzA5w8KCraeHp48dDW28j6m9LoGa7sXfLVw="
   },
   "eventviews": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/eventviews-25.04.3.tar.xz",
-    "hash": "sha256-kN07bJkVp4LBYmU+kCczXm45OxPFhM/bYbTdMe9BJrg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/eventviews-25.08.0.tar.xz",
+    "hash": "sha256-ZoHdlnsni7SpMNafJqBC75egPc+Y3Ow3IvaIffWRb8E="
   },
   "falkon": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/falkon-25.04.3.tar.xz",
-    "hash": "sha256-k1BJBgxQs91e3oj4grSEv9gYP5Qy70euKtBZGxUwVFQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/falkon-25.08.0.tar.xz",
+    "hash": "sha256-XNgCOuS2Z/p3WxCalMTizqqfW/UxrZZWZzCI0caahmc="
   },
   "ffmpegthumbs": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ffmpegthumbs-25.04.3.tar.xz",
-    "hash": "sha256-eCBHUaeldxaXHtGUpmNtVZ+xFBE/JMGT/Rz3mN+yqZQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ffmpegthumbs-25.08.0.tar.xz",
+    "hash": "sha256-6TUPRZmwYBFcKUFrXHHiNiPk3O1USw+k/mV7YSGVYhs="
   },
   "filelight": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/filelight-25.04.3.tar.xz",
-    "hash": "sha256-D22WrdzcxqTtahlTlUeoqAvcCY//t2iIWjRk5EGpGs0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/filelight-25.08.0.tar.xz",
+    "hash": "sha256-YIBkntdiEXinrv8dMHBinKo9kdpJeLzFtWjHW+31MYU="
   },
   "francis": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/francis-25.04.3.tar.xz",
-    "hash": "sha256-TfQdLJvAr8M+dExaGHbvMqqa0C3smFiRXryRFTy70Vg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/francis-25.08.0.tar.xz",
+    "hash": "sha256-iyhQlVQITeNwNJYdHsJECFVsu4Yw5Vt0ryg5UhaH3Rs="
   },
   "ghostwriter": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ghostwriter-25.04.3.tar.xz",
-    "hash": "sha256-hwQ+6zvU8JblbOTfJtABqxWL+VzdvQH2mGbxwSI9c+g="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ghostwriter-25.08.0.tar.xz",
+    "hash": "sha256-4mOEDm5KXyTKRsYVz6/QxLeSNJu2Y1SkCsO+7wC12Lc="
   },
   "granatier": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/granatier-25.04.3.tar.xz",
-    "hash": "sha256-KO36XD0laTaQzmDdHaQ2i2qDbIvsm1sxpih+JW/2roI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/granatier-25.08.0.tar.xz",
+    "hash": "sha256-tNY7JOeTK10CSSlqusxldIZeXgWGbY7otj3BHU/GwKM="
   },
   "grantlee-editor": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/grantlee-editor-25.04.3.tar.xz",
-    "hash": "sha256-s3o05BnZAbEd7Ulb/eJA27C31HqXjU52KJuj2bvjMhQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/grantlee-editor-25.08.0.tar.xz",
+    "hash": "sha256-sZUcK3hqLekJAn83xkRHTL2LTAyTUYqiV5nALY8Vuwc="
   },
   "grantleetheme": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/grantleetheme-25.04.3.tar.xz",
-    "hash": "sha256-4l55xxOD9TiBS4J9e/r2qz+0XE94xpqkEB3/YCX0oHM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/grantleetheme-25.08.0.tar.xz",
+    "hash": "sha256-4rRXp9QIvj3Fan2w3JcJN9RQmswyNJKNw1UUKmurT9k="
   },
   "gwenview": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/gwenview-25.04.3.tar.xz",
-    "hash": "sha256-Wb+fxKS+hyYHgcy1hyISSEtpfKpT+g7n4Si9sI6vXoc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/gwenview-25.08.0.tar.xz",
+    "hash": "sha256-W/G/zO3vZZ9N+ROt3dZKLJZNObhM8UJxBLsV26qG8I4="
   },
   "incidenceeditor": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/incidenceeditor-25.04.3.tar.xz",
-    "hash": "sha256-eWJIJf4PztE20ap9J6NA+9VMrdpwBbAmhnjG4NrGwIw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/incidenceeditor-25.08.0.tar.xz",
+    "hash": "sha256-sr1G+oE42inWGBD04oP/mkNslufoes9SSRESSG0yiyU="
   },
   "isoimagewriter": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/isoimagewriter-25.04.3.tar.xz",
-    "hash": "sha256-jbqd72ZZ6tgjsdyxrscIDZ+rhwD3lWvr7qeNG6TZSqY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/isoimagewriter-25.08.0.tar.xz",
+    "hash": "sha256-HNr+fUBLK6egCQH26GCiOnFyrJl3dMin0LaW7fzF5OA="
   },
   "itinerary": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/itinerary-25.04.3.tar.xz",
-    "hash": "sha256-ktxEhNlZtyAzkMo9a6RobesspYGNfFNB6CCYCGJ7gvI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/itinerary-25.08.0.tar.xz",
+    "hash": "sha256-HywQwfR6WRn0R6zN9gmXA4pSima47hcvzBhN0r0vJxY="
   },
   "juk": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/juk-25.04.3.tar.xz",
-    "hash": "sha256-7CVJiPrt01JtseNHZiIIPwKsIQAP+B44Zy3XuZedGSE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/juk-25.08.0.tar.xz",
+    "hash": "sha256-Gz7bXg5KX1CbJGDy031VM1OZP+946F7An4eHchX6EfA="
   },
   "k3b": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/k3b-25.04.3.tar.xz",
-    "hash": "sha256-oktypCveDrTwUB/uZgMP5yhjavrO61yKzbIku463o7U="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/k3b-25.08.0.tar.xz",
+    "hash": "sha256-6+lnVDqSVu8Hz97wN2axC6OctD/AvAXNU/wNjYuz+3s="
   },
   "kaccounts-integration": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kaccounts-integration-25.04.3.tar.xz",
-    "hash": "sha256-caBHWiJ0+k6fMy2JA1GLJrXQJWFPfnnHR6NboSbimIw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kaccounts-integration-25.08.0.tar.xz",
+    "hash": "sha256-cUeUfkojZ2DO0uZfnkt9r/2tPk6GWhQvSRpp+6rVpuo="
   },
   "kaccounts-providers": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kaccounts-providers-25.04.3.tar.xz",
-    "hash": "sha256-qNgkUVf0uGcZBnFDKs8VoPP2WGVJkvaas7ng92Zhd7M="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kaccounts-providers-25.08.0.tar.xz",
+    "hash": "sha256-PxQ05zgWNfLQ4xt9gQmfzTJq67kPyeAeUTyGXAXtHEc="
   },
   "kaddressbook": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kaddressbook-25.04.3.tar.xz",
-    "hash": "sha256-ocJ4Hbg9fjN4DhcFypVl3l3Xkb1UgxKZ+Q6TM3akeCA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kaddressbook-25.08.0.tar.xz",
+    "hash": "sha256-vQX/vsZ5twGyvcXaK5fIO9gUN6M5h3H8SwPvu3rBpkc="
   },
   "kajongg": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kajongg-25.04.3.tar.xz",
-    "hash": "sha256-1XiumAnsX5v+2UjeEhWO3LVFeT+xhZvRV1AWaAZJU6w="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kajongg-25.08.0.tar.xz",
+    "hash": "sha256-HLb5Va8LXoraspZ3dYg40CiytwKnz/Q9vUsidae8bO8="
   },
   "kalarm": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kalarm-25.04.3.tar.xz",
-    "hash": "sha256-3G+QvoZIw4z1fh4yyjy2LQk3H48Gqt2RiGKsa7VlCsc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kalarm-25.08.0.tar.xz",
+    "hash": "sha256-ZlUErl5rjOcKDdwPoclygn7da16GgGbUmQoUZtqo/g0="
   },
   "kalgebra": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kalgebra-25.04.3.tar.xz",
-    "hash": "sha256-u+JnX6HMcKDZCU/ImqjN2cecExW5fq1i2gZwTiq6gms="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kalgebra-25.08.0.tar.xz",
+    "hash": "sha256-ViYYWk7aUm/c+JTcmf9DeW1ZsPThzHpSh0lIltsNrSA="
   },
   "kalk": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kalk-25.04.3.tar.xz",
-    "hash": "sha256-M9MHnVo5cW5UToYiTv+Zfs552nf4JHu18IzmqIzwP/A="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kalk-25.08.0.tar.xz",
+    "hash": "sha256-IOyy1nYNCMM/tf0EHwIC9yCchxTBztEP9RiCBupBS04="
   },
   "kalm": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kalm-25.04.3.tar.xz",
-    "hash": "sha256-VUTxNcDvLVUNXptRCQJbnyfYjQ+r0gqw9BWU3LcnVeo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kalm-25.08.0.tar.xz",
+    "hash": "sha256-wRBTYyygcgtS02cwHkgWL4cZ2GZnrSCfyCbEE4rO370="
   },
   "kalzium": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kalzium-25.04.3.tar.xz",
-    "hash": "sha256-2Ndq49Ej2T/g3fM5ktfIUpLsVWC3amNPm/LXMcL8yto="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kalzium-25.08.0.tar.xz",
+    "hash": "sha256-h2Vzfnuut/sNDBYRLOEWlN25ChAujms+cj2unVlbhSk="
   },
   "kamera": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kamera-25.04.3.tar.xz",
-    "hash": "sha256-RrnKpKnvIYNC9X7rD9rTBjX8UJDyL4ndHO1YVvBg3Uk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kamera-25.08.0.tar.xz",
+    "hash": "sha256-JJrwbxNs5taRRpVFGPtMxwITXGc8TzRIXMkiQ/69GsU="
   },
   "kamoso": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kamoso-25.04.3.tar.xz",
-    "hash": "sha256-J8s2rIEENFFOT4cMZNjKhR6GjdSfyhOW3LW+l6lydHc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kamoso-25.08.0.tar.xz",
+    "hash": "sha256-MtwUhk+ktjTOBXvylkfK17/awVooK6LKmPQjCygUIWA="
   },
   "kanagram": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kanagram-25.04.3.tar.xz",
-    "hash": "sha256-pufvEDxAu1I3sKXT6AzDaAr+C6kB/HJpIz31wkTf8/g="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kanagram-25.08.0.tar.xz",
+    "hash": "sha256-qAhuP4qKj69Ah41DmqdUZBRE2TyLDQxSkEdTCr30ZAY="
   },
   "kapman": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kapman-25.04.3.tar.xz",
-    "hash": "sha256-k/G7Md9Mr+iDE+bO1vhuH0pykryVkIkzaZOc71L8iOc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kapman-25.08.0.tar.xz",
+    "hash": "sha256-RG1XLd6Zgwd4+2frjReKVOSJZkRrMM2krMyCNkKNspA="
   },
   "kapptemplate": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kapptemplate-25.04.3.tar.xz",
-    "hash": "sha256-t1ooeVjsEi2n8fq4EPmrYk+tbUqyxn7kY7I2vXvfsOI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kapptemplate-25.08.0.tar.xz",
+    "hash": "sha256-9CMBZBTEhsCo97uHJjPrM5gLPfqSdliIfbaOr6u0ACs="
   },
   "kasts": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kasts-25.04.3.tar.xz",
-    "hash": "sha256-TEYQPgSQ7os4c1vmH1xJjEZRFQEYqckUU4GQ8CSfLy8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kasts-25.08.0.tar.xz",
+    "hash": "sha256-x8tdPOSA2XuWQC2Pnc/EDARlpOHP41E/t8zveOXrJ1w="
   },
   "kate": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kate-25.04.3.tar.xz",
-    "hash": "sha256-HUVG+DguHjvIQQvhwa+I4G62bOEsgWDEyErCi/thjpc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kate-25.08.0.tar.xz",
+    "hash": "sha256-f+13m3bahvaHyVCcHCK0GbKpfVfEHmk9iAZktsIKLzc="
   },
   "katomic": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/katomic-25.04.3.tar.xz",
-    "hash": "sha256-dsk4K6uqoUkFzo44KAEhkrHNtoZXpLZGUlmH6REXu4s="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/katomic-25.08.0.tar.xz",
+    "hash": "sha256-1IlNY5foI1Ufh++tUKGWJElsYOPT4pvs76onrBSMCag="
   },
   "kbackup": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kbackup-25.04.3.tar.xz",
-    "hash": "sha256-YQlX8vQee/I9i4CtM2x1NSkZNbUZDTccf5SKGS1j788="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kbackup-25.08.0.tar.xz",
+    "hash": "sha256-f/pWS2LIYN2BJyMaxQqKumWadRXh1CcNU8qugXxX5O4="
   },
   "kblackbox": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kblackbox-25.04.3.tar.xz",
-    "hash": "sha256-pkwhQQ3z3svq8ehoapXX5KbtGUODpeT2cTaT3FMfJxY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kblackbox-25.08.0.tar.xz",
+    "hash": "sha256-S9dphJPm1bXw/iq1E16RKMqw6TvRMTL5CCbUa8yGE5w="
   },
   "kblocks": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kblocks-25.04.3.tar.xz",
-    "hash": "sha256-crD1TLCd2PfBsyYNeYanFfIGRISH0LtA+F2ekX86Ldo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kblocks-25.08.0.tar.xz",
+    "hash": "sha256-G9OGW2xhL8MSppMMdidFQb9OCSv0QCNRPSFKFZ/ObJY="
   },
   "kbounce": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kbounce-25.04.3.tar.xz",
-    "hash": "sha256-f7vCwrl6EuDumh29UlmI5m1gVjJbVi/h5LTaN4T9l2U="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kbounce-25.08.0.tar.xz",
+    "hash": "sha256-BaPHjlnBzwXPWXIcl/TDdFv+wcI/qbWkdREyZNYIoXY="
   },
   "kbreakout": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kbreakout-25.04.3.tar.xz",
-    "hash": "sha256-ivQpaYhWUcIszshNEVzLQWQWCMjHuWUUzg/7ZD2pXNY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kbreakout-25.08.0.tar.xz",
+    "hash": "sha256-I/DPXRgUv7jzlqTQKXPBORoO1P5/Rb2RvL31cY27bKc="
   },
   "kbruch": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kbruch-25.04.3.tar.xz",
-    "hash": "sha256-/mHwaYguzGDryzwtSPZk4l24aBYvXknhCT6OKfyF31A="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kbruch-25.08.0.tar.xz",
+    "hash": "sha256-KLpV5Rzkm1bOMAYWZ66J9pZc+NkYaphYWGR6sxqQTj0="
   },
   "kcachegrind": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kcachegrind-25.04.3.tar.xz",
-    "hash": "sha256-I8fcu/FcXuAN2sBoAi8Ri13pOdCXGZsPkY35+U902eE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kcachegrind-25.08.0.tar.xz",
+    "hash": "sha256-QlPYZDpeHJJhvkcKxhyPXrLOchA2EVriBKw6q2s4oKQ="
   },
   "kcalc": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kcalc-25.04.3.tar.xz",
-    "hash": "sha256-G29S/2lQpcf2dUu0H9A2r0oBaTkiey9DUfODa6cFNIs="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kcalc-25.08.0.tar.xz",
+    "hash": "sha256-RJoNiCfERzXzTN3b3KnD4Diz3rzIbGCle8o+1CUS1fk="
   },
   "kcalutils": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kcalutils-25.04.3.tar.xz",
-    "hash": "sha256-Og4po13bxotUaslP9a/JOBxK9MX2zIVYdq5KLFIZRU0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kcalutils-25.08.0.tar.xz",
+    "hash": "sha256-bbL2bQ7VgXFSMwqh5hq6NQ29vLDvk1WXzrr8P2msFco="
   },
   "kcharselect": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kcharselect-25.04.3.tar.xz",
-    "hash": "sha256-osTaxcbxpuS+kUnSq1r90YHjlc3guqX/UeJYU6uHjgc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kcharselect-25.08.0.tar.xz",
+    "hash": "sha256-7J8r4OEZsce/8zY9TUBaP6WMnN3qto483+HQp5CNPuU="
   },
   "kclock": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kclock-25.04.3.tar.xz",
-    "hash": "sha256-FtSJwTlCyDwqryaK1HtHPeEyXmWxOi43SffnIC6/JYI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kclock-25.08.0.tar.xz",
+    "hash": "sha256-sP6MOkxCPFykDZ2u8ofx2ESY6msqz2avVb29d+B3+JY="
   },
   "kcolorchooser": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kcolorchooser-25.04.3.tar.xz",
-    "hash": "sha256-CNsCeh3rngpCmr3oyHArR+FAGsAIWBL3isEKfGECcPU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kcolorchooser-25.08.0.tar.xz",
+    "hash": "sha256-pWgxauvqiOKvQSWlcPQMTE0gi82lyfMlYUbt86J/Ub0="
   },
   "kcron": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kcron-25.04.3.tar.xz",
-    "hash": "sha256-v0Y6VhxFEvrmuvTRdG2WBFxxekastmrkSWmIXqC2zQM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kcron-25.08.0.tar.xz",
+    "hash": "sha256-9w6tbuJRdZOVwfZBU3DVxw+FclIN8RnbhcpJS3Ubq/s="
   },
   "kde-dev-scripts": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kde-dev-scripts-25.04.3.tar.xz",
-    "hash": "sha256-UbHnN1WUGqUMxo0SYO8yYkof4bw5aKOn0Sbqn7dup/g="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kde-dev-scripts-25.08.0.tar.xz",
+    "hash": "sha256-0JUvJECz0fWUdUxqUUxLKaIDvhGHgXr00Q0c//kvQc0="
   },
   "kde-dev-utils": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kde-dev-utils-25.04.3.tar.xz",
-    "hash": "sha256-5ksknqEMO9hDFBAmYdgj8o9EDFzErm5wbiJYj20R/HA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kde-dev-utils-25.08.0.tar.xz",
+    "hash": "sha256-bL1e55+3rZCayB3fLCkW/oYEeqvoyitgYDT3Z0SjE5M="
   },
   "kde-inotify-survey": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kde-inotify-survey-25.04.3.tar.xz",
-    "hash": "sha256-TEEsKuHIqLdE5AfT6weNm0zAApTBfWfdZHC85hEDuzQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kde-inotify-survey-25.08.0.tar.xz",
+    "hash": "sha256-2nVF3AUXWqduXCQyVBgtEhZ+oI1NNF5xfy7VMivvmF0="
   },
   "kdebugsettings": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdebugsettings-25.04.3.tar.xz",
-    "hash": "sha256-WGHbZYLe1KwRKwpDuu8hktUfOwYJJwRB4FqmxVDS6Mg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdebugsettings-25.08.0.tar.xz",
+    "hash": "sha256-vt1jQlL/hWIcIkaybWGrGgXtmrGL67+NZY9GOK9faV4="
   },
   "kdeconnect-kde": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdeconnect-kde-25.04.3.tar.xz",
-    "hash": "sha256-xEmU6Jbhe+GfuTFzFDqMEZbm0GTTsNiX1Bcrm0i940I="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdeconnect-kde-25.08.0.tar.xz",
+    "hash": "sha256-7cbY1bs6q1MgiiKVKO82pbyVm/rsF1ErViFQLR030mA="
   },
   "kdeedu-data": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdeedu-data-25.04.3.tar.xz",
-    "hash": "sha256-YjNS6PYgsVEoLifSmk6JmSsqiMPaRME9Yhu4+N4Y0Hc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdeedu-data-25.08.0.tar.xz",
+    "hash": "sha256-Xvlu7u2UGlzr2XVsbMHd6IimPGd6HGJQtqIoYHC5IGY="
   },
   "kdegraphics-mobipocket": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdegraphics-mobipocket-25.04.3.tar.xz",
-    "hash": "sha256-EvZseNGQhnwcmU9lDxQJyHveD9WSkRrTpHW3UCBF89M="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdegraphics-mobipocket-25.08.0.tar.xz",
+    "hash": "sha256-1gxOtDh9YwNqjXNPd8XLt1rqTJ3I7N/s5GsifAB0Fv4="
   },
   "kdegraphics-thumbnailers": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdegraphics-thumbnailers-25.04.3.tar.xz",
-    "hash": "sha256-IhtYTJLBwVcHIMq6l3Bt422+PvT27jJLd0UT439EYxg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdegraphics-thumbnailers-25.08.0.tar.xz",
+    "hash": "sha256-ufK2zhYqJF43EzBdjKE/K4/6IFlnBatvlLScQJcoWLk="
   },
   "kdenetwork-filesharing": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdenetwork-filesharing-25.04.3.tar.xz",
-    "hash": "sha256-nywF85bDzY9IpZbZqXMS6IoT12eaQf5x4KJ8ee/MGjA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdenetwork-filesharing-25.08.0.tar.xz",
+    "hash": "sha256-hgnxqvlX2wHBNS5b+iiYdwwrCLClLXOTCHE7Cch0Pmg="
   },
   "kdenlive": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdenlive-25.04.3.tar.xz",
-    "hash": "sha256-NviSflntmXsflYS1cL2ltao03BMWsg5dSPExgXMavIk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdenlive-25.08.0.tar.xz",
+    "hash": "sha256-+GIGufhv5WkxIXI9C7F1D5bClem2x+sf6itAj1bMMNY="
   },
   "kdepim-addons": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdepim-addons-25.04.3.tar.xz",
-    "hash": "sha256-NFBl8I5fPYmguyFiM16zfWNDPrLdmKL0EZlxrsPAIlc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdepim-addons-25.08.0.tar.xz",
+    "hash": "sha256-xqL8leGkPrXcumBTHxPK93TP4pxG3DMTdFuYjkznVDo="
   },
   "kdepim-runtime": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdepim-runtime-25.04.3.tar.xz",
-    "hash": "sha256-Ez3PjDFMNuzItHddnrbZKbu71TVd3fKUQauvAP6aGok="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdepim-runtime-25.08.0.tar.xz",
+    "hash": "sha256-QrqZw+yfS+GavmaywZM82kr7p+JkMkiy90FWXfe/VwY="
   },
   "kdesdk-kio": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdesdk-kio-25.04.3.tar.xz",
-    "hash": "sha256-O5NILqSVR+SLSFtm7BpqGjSZuwMaMVyzz9ucs8wQjIo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdesdk-kio-25.08.0.tar.xz",
+    "hash": "sha256-tWbSp216rhcj63gJb/1BSnppGnbKy0R/Xb04SMcx7Kc="
   },
   "kdesdk-thumbnailers": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdesdk-thumbnailers-25.04.3.tar.xz",
-    "hash": "sha256-8BgBCsDcTP5NzfYa9zwrfX9o3fHBkmol97lCnGSiDeQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdesdk-thumbnailers-25.08.0.tar.xz",
+    "hash": "sha256-UzyTGQdan83cEn0eRkQsO1mHt9zCV0Yoi4Vy7HFLuLs="
   },
   "kdev-php": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdev-php-25.04.3.tar.xz",
-    "hash": "sha256-e8r4dbhicPa9tCnsRr6KAe0GeCTU6SNootGxmmg4gOM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdev-php-25.08.0.tar.xz",
+    "hash": "sha256-JdBCD8QdsSrLUsAbYsvuEqSq4qcrz49t37zfZoh4x88="
   },
   "kdev-python": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdev-python-25.04.3.tar.xz",
-    "hash": "sha256-RsZWvG4Gmrj7KdPCidu76RUx+UuLa4ILNQGKM36wPAk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdev-python-25.08.0.tar.xz",
+    "hash": "sha256-yK8jUo3L+3N9OL9U+ryz7eukSY1W5jjsItH6hVYosfw="
   },
   "kdevelop": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdevelop-25.04.3.tar.xz",
-    "hash": "sha256-crsI2RPEky6uUngcWmGdiqBMTHfQ8xYqYOwujQJ6/q4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdevelop-25.08.0.tar.xz",
+    "hash": "sha256-hoLBO62GVDPPk1dCdfPaj+b/cIDuYXhUHFxGy0VgoK0="
   },
   "kdf": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdf-25.04.3.tar.xz",
-    "hash": "sha256-s25RDOoDT9LOCPu/sm0gOh2OJF1EJtTrlk0clHlk0WU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdf-25.08.0.tar.xz",
+    "hash": "sha256-d1/yprkp0L7p8otJ4DrAe2QL63j8ZLOSxyyl/6jPcws="
   },
   "kdialog": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdialog-25.04.3.tar.xz",
-    "hash": "sha256-35fRq3kwFhU27EEYTkPNAN5+RraGcp7wOiklJOFE+uM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdialog-25.08.0.tar.xz",
+    "hash": "sha256-d3LN/irMz9pCDGJ6ix9M81rMGQb1FV/CFm7kguEHVaM="
   },
   "kdiamond": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kdiamond-25.04.3.tar.xz",
-    "hash": "sha256-/2+A+GhGcdJPJGTa2jxtIaNBTzQDzAlwDd5GrPrZqHA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kdiamond-25.08.0.tar.xz",
+    "hash": "sha256-t04OkA2mBVZXYTPdqe+A8QpXK+IcDOXaF3KkRSBE4gQ="
   },
   "keditbookmarks": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/keditbookmarks-25.04.3.tar.xz",
-    "hash": "sha256-3/bn0Zb0au95losTuubsEAk837fkUm/ecxCRPKcvUTo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/keditbookmarks-25.08.0.tar.xz",
+    "hash": "sha256-jwbEbljPAeYdhNnrLEaAJNRvIKzpwDGOo3ABwnj9VNs="
   },
   "keysmith": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/keysmith-25.04.3.tar.xz",
-    "hash": "sha256-fII6yKb31w37DSuKXEu8pcC/pDlZZxd20BeMTllprpA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/keysmith-25.08.0.tar.xz",
+    "hash": "sha256-Dl8h6/+yGFbiLf0vqWH10UxcVlqIACoyzh9BF7rWCYc="
   },
   "kfind": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kfind-25.04.3.tar.xz",
-    "hash": "sha256-DH0AsG/e+7embyZlGWswcsF/aEZnnqmyk76b8xCIwWA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kfind-25.08.0.tar.xz",
+    "hash": "sha256-jwmkSaqgv92/CSKolUv/KBp+FNU80kN00XHFKnIq6iQ="
   },
   "kfourinline": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kfourinline-25.04.3.tar.xz",
-    "hash": "sha256-rG+hzm+xy8TDVFTXwq7aksgenyYA9ka8c981w3ex9mk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kfourinline-25.08.0.tar.xz",
+    "hash": "sha256-nGE9x7su2bM7qZa35+GKYMlEh3rh3JRyI3JIc1wBRSE="
   },
   "kgeography": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kgeography-25.04.3.tar.xz",
-    "hash": "sha256-aEp+YZNKcCVISj4ll1vw1Qq9kXs1GknRUqCaarK/7Tk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kgeography-25.08.0.tar.xz",
+    "hash": "sha256-Su0Hocbmn6OYYDjx0hhq7UAreSzAJEF8DBlYcewCw+0="
   },
   "kget": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kget-25.04.3.tar.xz",
-    "hash": "sha256-S3Sq7P1zAghIj0gLx1+XfotInMH+VzdifybEhuKQlUQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kget-25.08.0.tar.xz",
+    "hash": "sha256-FT4vwhr2GI8vKwuXY0lhkpZtFpQ4L1NmJeHIIHeeSiw="
   },
   "kgoldrunner": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kgoldrunner-25.04.3.tar.xz",
-    "hash": "sha256-XWeEjrM4XVlIfuKAn4vETvn71S2ymXjLBIflqc2vHn0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kgoldrunner-25.08.0.tar.xz",
+    "hash": "sha256-ldzYbperdo/Ozt1aotDCqGqdCweUMFOYeOEeFR+dMqQ="
   },
   "kgpg": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kgpg-25.04.3.tar.xz",
-    "hash": "sha256-Py7G3FsSIZCHMAZidL0NL27+XATCp5tyDLJdzlR+Dk4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kgpg-25.08.0.tar.xz",
+    "hash": "sha256-w0Pyex0CSpSX1t+BQ5/fxabRMBZyWiJdeh0ZX9sAJCc="
   },
   "kgraphviewer": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kgraphviewer-25.04.3.tar.xz",
-    "hash": "sha256-e3nbzMQ+E8JtdrJga37Gwth+hXoRbKLHFQ0xiN/fhw8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kgraphviewer-25.08.0.tar.xz",
+    "hash": "sha256-9iIvPbDGbeiPURTh7NFYrl0z/T/Mzm4zgIX1/0tlANU="
   },
   "khangman": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/khangman-25.04.3.tar.xz",
-    "hash": "sha256-6RVZQyQvGL/t8Bzr/nu8B5jqBnd+pdogZy0vTyjujQ0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/khangman-25.08.0.tar.xz",
+    "hash": "sha256-bgOVYCNwCDCCUlcXSF+hAwrntOMey5etIDWqPEeIqJA="
   },
   "khealthcertificate": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/khealthcertificate-25.04.3.tar.xz",
-    "hash": "sha256-DAWq118XljAnWy3pToXMO1cf2XbWBqwjOacBm8bNDJk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/khealthcertificate-25.08.0.tar.xz",
+    "hash": "sha256-mpdDixnFZga0eGy5WeQnt0fK7EF6ySy0D+JsdeSraHI="
   },
   "khelpcenter": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/khelpcenter-25.04.3.tar.xz",
-    "hash": "sha256-SRQLPzH+gqsJk3JFAP8b75yAQccjSjuDHMmt63ERQRE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/khelpcenter-25.08.0.tar.xz",
+    "hash": "sha256-2Eq4wdkySJQhRh1s1VYLKVWEE1sWiYFQRmBTNTARBpo="
   },
   "kidentitymanagement": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kidentitymanagement-25.04.3.tar.xz",
-    "hash": "sha256-E6Ai5eqEW0tlmCxTPXBYiCgoBeDORFF+zNbiS41ePn8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kidentitymanagement-25.08.0.tar.xz",
+    "hash": "sha256-uMZV52h6iPVbnaCOekxa8TdHFDBmnS7Qa40ZcUX2n44="
   },
   "kig": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kig-25.04.3.tar.xz",
-    "hash": "sha256-It9UJwC6G+nMH9Lv6PbLqgJRywqs0acbRtDCG2cbxaM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kig-25.08.0.tar.xz",
+    "hash": "sha256-EPXJMXI6NOpuB13wUnERSMKRK8qyzHDTB/YOQDEaPZc="
   },
   "kigo": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kigo-25.04.3.tar.xz",
-    "hash": "sha256-6I/8LSSp5qFL7YiyTaaZq8+ABz0xQp0pXVIv9Qhe+Hg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kigo-25.08.0.tar.xz",
+    "hash": "sha256-oknZEIurpIEw+TZPdXS8d8YLjB1bbVpOF34Fkk8O5hs="
   },
   "killbots": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/killbots-25.04.3.tar.xz",
-    "hash": "sha256-tbWTc2T250TgSpB2qZRVH4oFQbj8nAnIUiA/JhxsNoY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/killbots-25.08.0.tar.xz",
+    "hash": "sha256-brENCa7KPdb/9N2q6+LIV6KzuRh+GtH3p7bYF9h8bUA="
   },
   "kimagemapeditor": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kimagemapeditor-25.04.3.tar.xz",
-    "hash": "sha256-GKARfo1VUw5qg6V4RbFCz6SVHxzjPIcBIgd+sikIlkA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kimagemapeditor-25.08.0.tar.xz",
+    "hash": "sha256-L7BHcNrXC6+m0+1VY15fVlL77FtiVY1ZGW9gFwomzRc="
   },
   "kimap": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kimap-25.04.3.tar.xz",
-    "hash": "sha256-KtwaiSjQcF8xr9YFDcKEBpCuC2JQ9VsbyVJXn0QDMe4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kimap-25.08.0.tar.xz",
+    "hash": "sha256-SA6Kq/wR1lyjvoq9cUuEioR/mbeAXntqsh3Vai8KI3k="
   },
   "kio-admin": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kio-admin-25.04.3.tar.xz",
-    "hash": "sha256-y1gIZvSEBQ/QbLgaxVe/3gv+B0uxOU6zHNkiK+CLW1k="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-admin-25.08.0.tar.xz",
+    "hash": "sha256-IaV8D3ywxj9OhJe1ZUvmZGVSNLG2NogGVQQNM8IIFhM="
   },
   "kio-extras": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kio-extras-25.04.3.tar.xz",
-    "hash": "sha256-8LYwY55HZs6FufhES1uHf8O0DgnsL86w2WHv9JFNP8g="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-extras-25.08.0.tar.xz",
+    "hash": "sha256-Cl3IZcWBC3oM0oDTTUy/iGBDO3imV0F7JFzHHjNlJAU="
   },
   "kio-gdrive": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kio-gdrive-25.04.3.tar.xz",
-    "hash": "sha256-qSfI6YkH5ug+DWdhsmzdXCXOSGBfzDpcvCwaizv6GyI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-gdrive-25.08.0.tar.xz",
+    "hash": "sha256-jdwy0595u7YHptE0rFqh4IYn/udSMznS3J7uK4Hlp9Q="
   },
   "kio-zeroconf": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kio-zeroconf-25.04.3.tar.xz",
-    "hash": "sha256-1lEEaFnIS8NZGi2I2vrQ5HrWSJ4lZVruI8HPQWZ/6sU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-zeroconf-25.08.0.tar.xz",
+    "hash": "sha256-I1kNF3OoC/YVauux+WgKEi307awUh3wrlpe0w6rZE7A="
   },
   "kirigami-gallery": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kirigami-gallery-25.04.3.tar.xz",
-    "hash": "sha256-ipRgnhvPFPQijn7Y0AlFARqPNUTxPoupnzWikzJ+4G4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kirigami-gallery-25.08.0.tar.xz",
+    "hash": "sha256-uon7k03tRa+9Lte0pbev8tLIDsqTEWhBfW4ElRqDwao="
   },
   "kiriki": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kiriki-25.04.3.tar.xz",
-    "hash": "sha256-H08z+28qJpmLIi96ZwvZj3AtD3jUyBKBDCgNGLI1W9s="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kiriki-25.08.0.tar.xz",
+    "hash": "sha256-c71BQUSu2DmBw8ub5bxPq1GlpuK/JuHR5YiYv2pfOM0="
   },
   "kiten": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kiten-25.04.3.tar.xz",
-    "hash": "sha256-fH/LoXB7Or3qhiSSL1XhgSdKWYIT1Q8iLGKwO+r2wPQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kiten-25.08.0.tar.xz",
+    "hash": "sha256-p5YSaICOMD7cQSzxzW6FNRH9Hlck1xfD+S6GBfW537Q="
   },
   "kitinerary": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kitinerary-25.04.3.tar.xz",
-    "hash": "sha256-ypOghv7M8PNtTKVqn1zPUZQ9fhlFs5La8hHkLxKBOdQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kitinerary-25.08.0.tar.xz",
+    "hash": "sha256-Y1Uwwx1n/DX19bzfQ/BtiW5HtCPQLfZUbvPF/qHSEsY="
   },
   "kjournald": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kjournald-25.04.3.tar.xz",
-    "hash": "sha256-NkmpgJLX8dqJOeWaVd0j345cKXLPBbZEO9myovAZAhE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kjournald-25.08.0.tar.xz",
+    "hash": "sha256-Uoezbv3HsSTIHBxqBSM1fWYLXWM7ftwTlIASOsdGFsY="
   },
   "kjumpingcube": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kjumpingcube-25.04.3.tar.xz",
-    "hash": "sha256-L6d3H3o45C5IAP65PZh9YzMFtYLV7ruyq1QD8PZ2F8U="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kjumpingcube-25.08.0.tar.xz",
+    "hash": "sha256-ZKZH1WQyMMGRFSGB7fr3HXdiYwXfXVV/BjLfwRQDk9s="
   },
   "kldap": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kldap-25.04.3.tar.xz",
-    "hash": "sha256-8I9Kcu/hvNGXs+YzI6pPp6CSctQIuKB9tLYcR5LiC38="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kldap-25.08.0.tar.xz",
+    "hash": "sha256-EPn0kcUBIZNrsFthb8HfEmKLBwPGUMbtfCxzGFpLVLQ="
   },
   "kleopatra": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kleopatra-25.04.3.tar.xz",
-    "hash": "sha256-fJrZ0QzTaNWM2t1B94uKQYU7jNKxXrVUcvO1znB60cI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kleopatra-25.08.0.tar.xz",
+    "hash": "sha256-88uoFgQXMu2RXklB9yjwTvnLMSnzHYRb/o3z9ODws9s="
   },
   "klettres": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/klettres-25.04.3.tar.xz",
-    "hash": "sha256-5mazGcvomE8S5dC/DYgmHLUQioZ9VdtG3ib+r1l4/1Q="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/klettres-25.08.0.tar.xz",
+    "hash": "sha256-yuEb51Wz9uX9GzDYMOYeMD3a7tquzIiJgMYQQkv4Msc="
   },
   "klickety": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/klickety-25.04.3.tar.xz",
-    "hash": "sha256-AeaHzIPeXG6poxUsjYFfHWgANj4c5MWQJu2EU4h5RZs="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/klickety-25.08.0.tar.xz",
+    "hash": "sha256-gRg/svN+R/todDGUg5zC9vPkJBKWzI3eeG3HOiOYJWY="
   },
   "klines": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/klines-25.04.3.tar.xz",
-    "hash": "sha256-vRo/e1aBh+cXRewwbmZJgYPyerqb/zuHnzVsxptgCgQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/klines-25.08.0.tar.xz",
+    "hash": "sha256-t3skWaX0ZGQ50AQ+fTs9fM5Bru/9VnyGudjDJbqUdCA="
   },
   "kmag": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmag-25.04.3.tar.xz",
-    "hash": "sha256-CKWfOAV0nJSIxto8yEeYSb5Yn6RoQ43IEf7A5tufBsM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmag-25.08.0.tar.xz",
+    "hash": "sha256-CW1SmriK1vtA50d7/DIjCtZPxxeM5vF78k3aON9wOh4="
   },
   "kmahjongg": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmahjongg-25.04.3.tar.xz",
-    "hash": "sha256-bGe1awgj+srpewBh2yYT2NkBFR0m8ZXofggzBXtmt5U="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmahjongg-25.08.0.tar.xz",
+    "hash": "sha256-Ul6Q1i/420mBMfx7HKTL+GEa3+AKFDPyZYvJQ6RaLlo="
   },
   "kmail": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmail-25.04.3.tar.xz",
-    "hash": "sha256-Gepz3GF7OXcqizySoLhhMr7mFQykaS0/e3dr90xB9Qk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmail-25.08.0.tar.xz",
+    "hash": "sha256-2l0cEIomJnRuwgXRdfhA5R8jrJLz2lNdulbWRNQdnEY="
   },
   "kmail-account-wizard": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmail-account-wizard-25.04.3.tar.xz",
-    "hash": "sha256-C0Yp7hv5GeeoSWxkQWJZGvx+v6NkOVVcH73rkibpBf0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmail-account-wizard-25.08.0.tar.xz",
+    "hash": "sha256-a3t4+8NwAkMIGTAksnYGa6wrWVfcylrFTCpfYP39nEQ="
   },
   "kmailtransport": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmailtransport-25.04.3.tar.xz",
-    "hash": "sha256-Nk5OcGi+U++5lFOaJz3MDhekXWCmMWQwekXNs+LfWHk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmailtransport-25.08.0.tar.xz",
+    "hash": "sha256-IJOp52Sw1U1PwGRUM7qfxeOivzbInn0jK403C/tWzLY="
   },
   "kmbox": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmbox-25.04.3.tar.xz",
-    "hash": "sha256-j2BL3IdYezvE2UStgsF1h8jbGTDWQ1/bxOX4+xf2cn4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmbox-25.08.0.tar.xz",
+    "hash": "sha256-0pAUW8fNEUbrELjTlYSL/NpR57Xb2V8DN2gapqtsStA="
   },
   "kmime": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmime-25.04.3.tar.xz",
-    "hash": "sha256-I+znHYOSYQJLhhykuVbqB4fuWduIPRe+qDI2qvi9oeo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmime-25.08.0.tar.xz",
+    "hash": "sha256-hG5uzVGdmaKC9QecnBU/u8PZ5vhpjlqbMfjcz+mI0fM="
   },
   "kmines": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmines-25.04.3.tar.xz",
-    "hash": "sha256-/TfF1tGifkhB9c1g5nY/eTGCEA/AC1xQ88Kz4aqdl4M="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmines-25.08.0.tar.xz",
+    "hash": "sha256-MZaKR3PaEATzNTR7aPAOuxMtyb0g+PlcDZDdlNt0gPk="
   },
   "kmix": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmix-25.04.3.tar.xz",
-    "hash": "sha256-PY6wK7TBgLAF6VsspctqK2Mm549TnYP9OFBR++aC69I="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmix-25.08.0.tar.xz",
+    "hash": "sha256-35EcfjkykP8IfdF7qiIzcmJup5hh01U+byMFixgL+4E="
   },
   "kmousetool": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmousetool-25.04.3.tar.xz",
-    "hash": "sha256-rBtkyFdIIBJfLBpYiTPWRM2kCKCHe4rGbVB9kgTn6nw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmousetool-25.08.0.tar.xz",
+    "hash": "sha256-PxWZUYFHd5D86AZzrEu4m2GCJ1cjGywIcTNYWJ+Dba8="
   },
   "kmouth": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmouth-25.04.3.tar.xz",
-    "hash": "sha256-K9wPSQhxdmFM2YMkEidSs2YofkAjI/8dda6sp/dI0GM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmouth-25.08.0.tar.xz",
+    "hash": "sha256-wP7P/+3uVx+ny1r1nTrBPuErvNR7pQAe0tGfRymeqbg="
   },
   "kmplot": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kmplot-25.04.3.tar.xz",
-    "hash": "sha256-h/skKibsKOM5INgH087IeA6AzlqmwWytf8dtWGN6M6I="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kmplot-25.08.0.tar.xz",
+    "hash": "sha256-tik2ar/8aR+NbCC68luMqzEa2//zNlUZyUfp8jSz8qY="
   },
   "knavalbattle": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/knavalbattle-25.04.3.tar.xz",
-    "hash": "sha256-l7LStWMtAAw9bt37GcnTzEQUMA3FyAUyLW6wuyQcUhU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/knavalbattle-25.08.0.tar.xz",
+    "hash": "sha256-HqgvZDaPX5PKfMrXmGuz8REJa7sZS3JHLzpqAyrEg3I="
   },
   "knetwalk": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/knetwalk-25.04.3.tar.xz",
-    "hash": "sha256-F4f8RVa5jFCdq+aRih9SIcXpIroisXw1aswaO5JD5IA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/knetwalk-25.08.0.tar.xz",
+    "hash": "sha256-TLKlEI7UqgaJdEx5D79z46aaWzH8Nkttbt1qOQrh1k4="
   },
   "knights": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/knights-25.04.3.tar.xz",
-    "hash": "sha256-3SYUM0BVg3uxWmtUgCWZi87qWq9CRIR/Kn905Opbb84="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/knights-25.08.0.tar.xz",
+    "hash": "sha256-5YfubpGkroAyh+K0xEPNY7BPWRKjwasU9DRcVDvXJW4="
   },
   "koko": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/koko-25.04.3.tar.xz",
-    "hash": "sha256-zuswvsChhGdYNJ4TtRnPmAUMRMT8Q3yxNzg8B/rZgSM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/koko-25.08.0.tar.xz",
+    "hash": "sha256-T9sUsdA+dNZWNO70eSX9ISFrtAGdGJIyqYMfq7zfT+U="
   },
   "kolf": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kolf-25.04.3.tar.xz",
-    "hash": "sha256-IT+7Uc9kScMuF5rQFbJwTTRYJ0PBDgVYU/bK4RwHaZo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kolf-25.08.0.tar.xz",
+    "hash": "sha256-BpMgkHfb8FL0Tw+yATzm+tcWK4cyRiNnrzT8hc9BIQo="
   },
   "kollision": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kollision-25.04.3.tar.xz",
-    "hash": "sha256-GHf+1B1RqNUmsM+nN6ZRT3OrhrvwlyGuY+k8lD1BWfg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kollision-25.08.0.tar.xz",
+    "hash": "sha256-EdkLVR62vQOwuA3Ir2Fe/YwUlnL7cDSliYA1idJR0tk="
   },
   "kolourpaint": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kolourpaint-25.04.3.tar.xz",
-    "hash": "sha256-gZubrRXZJ7FQuVrHHTmPBN85J2K4SLtr5hnj/aM1fR8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kolourpaint-25.08.0.tar.xz",
+    "hash": "sha256-bImydJD42ObPaRFNBW+dlrt716gXcIbHQFX6h1wSPfY="
   },
   "kompare": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kompare-25.04.3.tar.xz",
-    "hash": "sha256-47+cnoTbzuD8OfeCYRSfk7+M3WSUq+LGcIvOYt5RzJI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kompare-25.08.0.tar.xz",
+    "hash": "sha256-Ky9n65oxCTsdHilXJPDwsM0TJ1ys37hkWQ1fzOi0yHI="
   },
   "kongress": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kongress-25.04.3.tar.xz",
-    "hash": "sha256-S70GwtqO3TQzwboO3WNNFhYazlCotLfIDNmR7obWAgE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kongress-25.08.0.tar.xz",
+    "hash": "sha256-C3KpuLiF8nMLdPtOC8nOKBLQuS0ebqCJ10yC20SSJjc="
   },
   "konqueror": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/konqueror-25.04.3.tar.xz",
-    "hash": "sha256-J9quIA7LRBZp0M/SaTciVuGDsoQByptJhrboYtwqatA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/konqueror-25.08.0.tar.xz",
+    "hash": "sha256-KQpr6KLr5TisMAXnbXlR6fuVvyJF+wy8AHqjzI7KIsA="
   },
   "konquest": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/konquest-25.04.3.tar.xz",
-    "hash": "sha256-LsNXYyCBE2/CpKdnce+enCEy28FsihP0ssUQRv0y4VM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/konquest-25.08.0.tar.xz",
+    "hash": "sha256-rEtX1+D/orA8KmeUtPSves/ShMvzqLOFWc+PSMhocYQ="
   },
   "konsole": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/konsole-25.04.3.tar.xz",
-    "hash": "sha256-L2gz4ipx9BkefuRfPc434io7420PpZL9//ziB6ysOTk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/konsole-25.08.0.tar.xz",
+    "hash": "sha256-yIC9LIKUN6FCq69Pl+vDhMnywZ8xzCORjEkQByeSdFA="
   },
   "kontact": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kontact-25.04.3.tar.xz",
-    "hash": "sha256-rntlcREXVo7xFJYo7WjqgeCK+kFLJz0GqGVNGm9TdIk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kontact-25.08.0.tar.xz",
+    "hash": "sha256-683su90RHqwG7CljR8HS2EfX7wQLJnXb9cSLJTaPJX4="
   },
   "kontactinterface": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kontactinterface-25.04.3.tar.xz",
-    "hash": "sha256-Wnq0wY88dTeCtdO5rGMhNlH0Jo/7aYsMYgbP8yNhQTE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kontactinterface-25.08.0.tar.xz",
+    "hash": "sha256-vuOm44o2GQ1JRYG93J//lEHkPDHjyZqbubm8rW/7ykc="
   },
   "kontrast": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kontrast-25.04.3.tar.xz",
-    "hash": "sha256-XME09K9Mbau659+DyJRcOYbLmuBFXQ0xVRf6lpBe7Pg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kontrast-25.08.0.tar.xz",
+    "hash": "sha256-COKmi9b73AQcAaUjviOzYXXhcakCvYPDM7rG7oc7nRg="
   },
   "konversation": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/konversation-25.04.3.tar.xz",
-    "hash": "sha256-uwCoZNfX9ATxysbU0uQVvQOMi/6RNkXandoar3DQbDc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/konversation-25.08.0.tar.xz",
+    "hash": "sha256-f7gkJmI0w8y9X07XUbf4lojb/BvLpQoWTTPrOie5Bz8="
   },
   "kopeninghours": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kopeninghours-25.04.3.tar.xz",
-    "hash": "sha256-hLnng78PvesUFufjAIlMMmiwEiCzwVvlWS+0AJe4vNI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kopeninghours-25.08.0.tar.xz",
+    "hash": "sha256-lLrkQlnXVmsqfCZBHzIA/EApi7H8ZdSAYKpqIQr8TVA="
   },
   "korganizer": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/korganizer-25.04.3.tar.xz",
-    "hash": "sha256-3Riywmuxr0zNTuZqSiA8jGq1n2ObxvWgmjtMjRv1XO4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/korganizer-25.08.0.tar.xz",
+    "hash": "sha256-dMfVe+Ls0AkgxcwbB50z6EnXs28C/kUlnK0zfaW094s="
   },
   "kosmindoormap": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kosmindoormap-25.04.3.tar.xz",
-    "hash": "sha256-msBAzkM5vF5xXeBxN+ebyuprpFnjBJpXzienUDgUIto="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kosmindoormap-25.08.0.tar.xz",
+    "hash": "sha256-RhURYL/OX4VeTfb+u9+eSIf0rd10V0ndCIiqmhLRIcs="
   },
   "kpat": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kpat-25.04.3.tar.xz",
-    "hash": "sha256-zcIXaH3o3rwi75fd09WZgLpvf4NrNMRCs8mR5uWhVI4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kpat-25.08.0.tar.xz",
+    "hash": "sha256-b0elLwR1MrdTlOhI0J0vaxHwcG3d3o7EvodtDlZ4uho="
   },
   "kpimtextedit": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kpimtextedit-25.04.3.tar.xz",
-    "hash": "sha256-ShB8oCpFNf3Aj3tliGzJnN+dpkKmc2O8urTLozi8bDI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kpimtextedit-25.08.0.tar.xz",
+    "hash": "sha256-ncCOMlGzcctsG4mA0twMvA2rn8EV0IRIlL+NvQ9NFDc="
   },
   "kpkpass": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kpkpass-25.04.3.tar.xz",
-    "hash": "sha256-aKmgac0u18kRtsSlFf7sdaiFB6RFKU1aU5G7uAMAgd4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kpkpass-25.08.0.tar.xz",
+    "hash": "sha256-LuKiX/kPIwJt1ofitirBqQjBxV/faFpCWD1nRyobrbs="
   },
   "kpmcore": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kpmcore-25.04.3.tar.xz",
-    "hash": "sha256-bCLpBo+h56Skpk3vdja7NJi5d893dS0SbxtOEUP0jJU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kpmcore-25.08.0.tar.xz",
+    "hash": "sha256-pA7Ok5GCdwZl6xqWPpYsHoltBjnX4E/neAtExE+QNWk="
   },
   "kpublictransport": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kpublictransport-25.04.3.tar.xz",
-    "hash": "sha256-Y3usX/I4uS0xxKZ36SpzGZgWEXlXVjSFUvAN1ShCXl4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kpublictransport-25.08.0.tar.xz",
+    "hash": "sha256-/QGQCB9L4XJxHsHg5XAoBbz5wAxzoIpCujeQFnyrqwo="
   },
   "kqtquickcharts": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kqtquickcharts-25.04.3.tar.xz",
-    "hash": "sha256-bflSPZBZRJV9InrsAJzfRfICsnkpYmnd6PY6ArVJwCg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kqtquickcharts-25.08.0.tar.xz",
+    "hash": "sha256-rBlRe9gGdGs+1PnGPtIZuwg7z8YUQmQA0JWcakY4Zyw="
   },
   "krdc": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/krdc-25.04.3.tar.xz",
-    "hash": "sha256-T78jcTziX0ZdsT2uK5WtJGlFyyrlEm4XoQu1LGGDTso="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/krdc-25.08.0.tar.xz",
+    "hash": "sha256-J7UPqC9mXPjsXx81c9886xT+BgLjAojxtPipQH6y1uw="
   },
   "krecorder": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/krecorder-25.04.3.tar.xz",
-    "hash": "sha256-otBcxZU3ajwPqFioONiEExsFRSa1Xz/vEtXx0j5WIqY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/krecorder-25.08.0.tar.xz",
+    "hash": "sha256-fCg4oMthcfJz+Y8tC5uZCBY+Qm+Ve4r5R1Br6NjiEHo="
   },
   "kreversi": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kreversi-25.04.3.tar.xz",
-    "hash": "sha256-wSPoxxaq480NXxHkvcSeNsMvZs7QBj4HT9pzDqDiTCk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kreversi-25.08.0.tar.xz",
+    "hash": "sha256-9dA2UqmEtMT++JNTMOGzAm9vgnnZTvmoyFj7rOCmgXE="
   },
   "krfb": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/krfb-25.04.3.tar.xz",
-    "hash": "sha256-9tuZz5RaIHMzbtbdjdAxAagVdCoM7MVgo1f+ObN2Bwc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/krfb-25.08.0.tar.xz",
+    "hash": "sha256-81PGYDBG/pf9CAhJfUej6xi714EeQ9CMllQUIUSWhFo="
   },
   "kruler": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kruler-25.04.3.tar.xz",
-    "hash": "sha256-cI2JfyE8s/2Iy6yGKZV7HWg6j8X4dtdPR7wzQ0g3dC8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kruler-25.08.0.tar.xz",
+    "hash": "sha256-rMSdbnEklY1IyqMBZESwoMiD8k5jtcE/HeZF8Z8gk4s="
   },
   "ksanecore": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksanecore-25.04.3.tar.xz",
-    "hash": "sha256-5aj92kTUon8MkMK4COSKc3mZ7CAP0LcPdfq7M6kBMwI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksanecore-25.08.0.tar.xz",
+    "hash": "sha256-kkJL2qKFnr5Tci6mY9SmeUhDYdygqxSJI2qXbv/y8ak="
   },
   "kshisen": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kshisen-25.04.3.tar.xz",
-    "hash": "sha256-IFpkR0Xxc3xtxjNGOxCAxJKKA783RJvrghX50upNZn0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kshisen-25.08.0.tar.xz",
+    "hash": "sha256-rUN3bVkK9wvNAQOyji2U6OM/GTCkTZEyQRmv3pIZ5JE="
   },
   "ksirk": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksirk-25.04.3.tar.xz",
-    "hash": "sha256-a9SLUrZGcTQXzMS7kS3kAKalhU6CmzsqEQrVwNqwqk0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksirk-25.08.0.tar.xz",
+    "hash": "sha256-kCEh0bxVeW6Z0ChABY3sKmEzrD9KRjOaRpNJRTYEO0s="
   },
   "ksmtp": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksmtp-25.04.3.tar.xz",
-    "hash": "sha256-GJRPmAQyjAnMgrHDD518WBJVXEXEQZm7nKo329g/TIY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksmtp-25.08.0.tar.xz",
+    "hash": "sha256-jyZaBZ4Neje/80GUdAIvCjypUrIYnrXzrPtF3K8zytI="
   },
   "ksnakeduel": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksnakeduel-25.04.3.tar.xz",
-    "hash": "sha256-rPcUi6wf/3M6cDK6JrKKy4T0K5bVFy07oKHzR18RPLU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksnakeduel-25.08.0.tar.xz",
+    "hash": "sha256-eqJAnPaeKQBJEM8aNrxutkais04/ehtAaz+LBELkGhs="
   },
   "kspaceduel": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kspaceduel-25.04.3.tar.xz",
-    "hash": "sha256-1VDeNvcZOTq1PMLPvGWe6PipVzh36x06eAwyOBj9jYo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kspaceduel-25.08.0.tar.xz",
+    "hash": "sha256-vCjf8JbKroPlsTIoVNqGS9/dAQifzVE01jIZTkwG7tc="
   },
   "ksquares": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksquares-25.04.3.tar.xz",
-    "hash": "sha256-dCa2NCH40SGwhgz4sTb5oCdAcT+LHsksu0ceatu61I0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksquares-25.08.0.tar.xz",
+    "hash": "sha256-5NXJ2VbD/Ld+NoW5fX43ZrWzIyZLl9WyD8oqqv0mk94="
   },
   "ksudoku": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksudoku-25.04.3.tar.xz",
-    "hash": "sha256-wU1hSID0m9nANrrSMWKYIeIuMT1W2gsowBgj89JygvY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksudoku-25.08.0.tar.xz",
+    "hash": "sha256-cM2iRDlwg7VKnMsr2ibaySlgT9EbRTLsZG5j4O8Ho6w="
   },
   "ksystemlog": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ksystemlog-25.04.3.tar.xz",
-    "hash": "sha256-y6wpAHbuFtNYFgFajJn+KXqQk4mNC+rCnHNLyeAiav4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ksystemlog-25.08.0.tar.xz",
+    "hash": "sha256-MIOjLkPCV+Sw2RskZcCs30k20xtSFN4dIHsT3gY+2Gk="
   },
   "kteatime": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kteatime-25.04.3.tar.xz",
-    "hash": "sha256-YSnKsU4iSDYgF5xL0YvMV+/oGDNha2BFMmG1SVgrkWw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kteatime-25.08.0.tar.xz",
+    "hash": "sha256-CBqJLXiyMORf9WBOyRoloWa/mCWWRO4K0VrwMW2l40o="
   },
   "ktimer": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ktimer-25.04.3.tar.xz",
-    "hash": "sha256-9YK0QqlWKEtW0VuBOdokjnZwHgyqcl5uZRdc2S3UXZQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ktimer-25.08.0.tar.xz",
+    "hash": "sha256-Iy74Orp0cGujT5azzVuwDdFc4YaQNl2iTqu+692z5Bs="
   },
   "ktnef": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ktnef-25.04.3.tar.xz",
-    "hash": "sha256-URnwPRfMH1Z8DUKa9lBjNaHowL1DtTmxtkROzDvWs2o="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ktnef-25.08.0.tar.xz",
+    "hash": "sha256-Erxnxhl5KnxN6PYlL4YUyjOsOklMIrv1Co93kJTU5y0="
   },
   "ktorrent": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ktorrent-25.04.3.tar.xz",
-    "hash": "sha256-AKAmKqMOtTZzmTKIsf+ufi+SS2kmD4e+p2JxWlzg9+c="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ktorrent-25.08.0.tar.xz",
+    "hash": "sha256-TWnrBeu8vupavqK0VhvaqpqzIyUigThq8IABPQ01414="
   },
   "ktouch": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ktouch-25.04.3.tar.xz",
-    "hash": "sha256-rMHPf0NSao+1afluY6yjnsPm4qxoB9JwBWUPhwr1npA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ktouch-25.08.0.tar.xz",
+    "hash": "sha256-0cpb+HYNGb+gQSh1vNpc25tMDbm7s5xD8dekBCstkdM="
   },
   "ktrip": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ktrip-25.04.3.tar.xz",
-    "hash": "sha256-CVJ7C5DB1U2UGDQBR0YxR2e9dG9yzvoI3LPqJDaZafo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ktrip-25.08.0.tar.xz",
+    "hash": "sha256-v8rdcQGAnArjceAFBIXGaa0WNkQN0i/DUtuJWpSUYLc="
   },
   "ktuberling": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/ktuberling-25.04.3.tar.xz",
-    "hash": "sha256-UfXFEzDoJep3F9C16JVmnrAuWnpXngpVkmyeTtVtjRY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/ktuberling-25.08.0.tar.xz",
+    "hash": "sha256-/DDWiptBaKdRCFsJJSzb1UfGMF3VBdYfGt9q+ts4+ZY="
   },
   "kturtle": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kturtle-25.04.3.tar.xz",
-    "hash": "sha256-flO667mSZJZK0EeySCdZb5uZjGmNtYnw77dP4WY37Ag="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kturtle-25.08.0.tar.xz",
+    "hash": "sha256-cDg92ckt24p1c7bo+G2rDd3gKhl//XLIkj/DoSITXVM="
   },
   "kubrick": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kubrick-25.04.3.tar.xz",
-    "hash": "sha256-QbFgN0SPTE2nWqILcDXg+q9rjCgLsF/B/HmobxziKVw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kubrick-25.08.0.tar.xz",
+    "hash": "sha256-KGQaRkJts+q0p8jxwxnEEgalgVhuP27VRGOMS3+8fPk="
   },
   "kunifiedpush": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kunifiedpush-25.04.3.tar.xz",
-    "hash": "sha256-oW/+QRexS6oC87iufenlCaFzWcG2fc2FGu9PPDZhod8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kunifiedpush-25.08.0.tar.xz",
+    "hash": "sha256-hG22/8fZP2r+p84NWp8QtSeSFXzrWThWVCJ59Bl/NRg="
   },
   "kwalletmanager": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kwalletmanager-25.04.3.tar.xz",
-    "hash": "sha256-JbZtjj2pVI7LAjb9DPxQ1umKOFyiCS1lZfdadT8yKeo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kwalletmanager-25.08.0.tar.xz",
+    "hash": "sha256-ARC7xVczOS9J0t4zMILSnBkpoQc68neZ9sJ3KJyDWaM="
   },
   "kwave": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kwave-25.04.3.tar.xz",
-    "hash": "sha256-AeGM36opYAPWs64YU669Q3HhgWb2qZ+omSN/fMt1bkY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kwave-25.08.0.tar.xz",
+    "hash": "sha256-gMHy6wZBFIrEJWQYu1gahcFtXh0xRUoczXfCApUxX9c="
   },
   "kweather": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kweather-25.04.3.tar.xz",
-    "hash": "sha256-1SUIi4RiiqReShxQT1InrAtmcRoytUXC7vyCZJzzYrE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kweather-25.08.0.tar.xz",
+    "hash": "sha256-rNjTg6vJcyOggoP1w0UR0FoGtwGTINAklooBzPb+IQY="
   },
   "kweathercore": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kweathercore-25.04.3.tar.xz",
-    "hash": "sha256-yZFDKed+TdRgoeC40HRHc3dcJJT1vj9PPvrKyNPgBqk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kweathercore-25.08.0.tar.xz",
+    "hash": "sha256-G5fpWuyPGTAkSuXEAHEgVhCbPtIvpbaZSDTNcUu+Mko="
   },
   "kwordquiz": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/kwordquiz-25.04.3.tar.xz",
-    "hash": "sha256-VaqtbssKp6ipRS79545cc0h4bZ/xlns9gsfoh2rUcoY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/kwordquiz-25.08.0.tar.xz",
+    "hash": "sha256-Czxx/DNSbQYJdtsOHU2Itellpb7xRK0L6CjHg+j0Fn0="
   },
   "libgravatar": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libgravatar-25.04.3.tar.xz",
-    "hash": "sha256-JOi+B7tpquaCww4sb8BWZk+X10wO9bPG8uviXxbQBkc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libgravatar-25.08.0.tar.xz",
+    "hash": "sha256-0GECPIsyDW6CteYa7gbuesEP4SQ3pw694Fx1K3q5txA="
   },
   "libkcddb": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkcddb-25.04.3.tar.xz",
-    "hash": "sha256-bd5iSZj/cCuFqm7FihYBNkafYlky4YPdsYReWttmmss="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkcddb-25.08.0.tar.xz",
+    "hash": "sha256-5qhXP1VM2SDm+CgBDN6MSq6sWzKQKfdsov5L1UlWJ+w="
   },
   "libkcompactdisc": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkcompactdisc-25.04.3.tar.xz",
-    "hash": "sha256-7gvoZrb5Qc32s8h6RYYbx2haW6mHXK+OX0aEHYMi038="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkcompactdisc-25.08.0.tar.xz",
+    "hash": "sha256-pWNV9nbtzRycFD8Dspz5uXxJzCrpUvpcEAT6sr5QRy8="
   },
   "libkdcraw": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkdcraw-25.04.3.tar.xz",
-    "hash": "sha256-T/0ifPCDjJpGvp9oLSQxko5GY61U3h92W9iuJY6xEOg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkdcraw-25.08.0.tar.xz",
+    "hash": "sha256-RkDRdA27hUh+V6XwemWsqQCT7BB83DJDD+qI++oHl74="
   },
   "libkdegames": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkdegames-25.04.3.tar.xz",
-    "hash": "sha256-Y80rE36YmmNZlMSPk9yezztapjBtOb2lp6OMmqKkN6Q="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkdegames-25.08.0.tar.xz",
+    "hash": "sha256-FVeTQ9WwZggRXo6VRzuAvJHeiEGxp5WE9WFakf5X4vc="
   },
   "libkdepim": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkdepim-25.04.3.tar.xz",
-    "hash": "sha256-bZx4Bj21I0U55fP92+y8phlIt55gBz7CFaf/2tYkGPo="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkdepim-25.08.0.tar.xz",
+    "hash": "sha256-Tarod7jRDEvR/nDQ3QLcEy/a/g/2Bicnoy3NiNTv9ho="
   },
   "libkeduvocdocument": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkeduvocdocument-25.04.3.tar.xz",
-    "hash": "sha256-fsrNtPMT5pyieq0sAlIMdtXtXbMJX3dqcXUm4VwX+64="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkeduvocdocument-25.08.0.tar.xz",
+    "hash": "sha256-tnOfc+QcXfnuMSARmF91vS50IA54p8uncZWLsfApUXo="
   },
   "libkexiv2": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkexiv2-25.04.3.tar.xz",
-    "hash": "sha256-17jXkenbj6zxapVEfapZfvqqa0LTAPp8vp0f9bnntag="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkexiv2-25.08.0.tar.xz",
+    "hash": "sha256-m7TlhY810NuoE63jwP9uf+dQsJMNYKf0YJtIyVY9Res="
   },
   "libkgapi": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkgapi-25.04.3.tar.xz",
-    "hash": "sha256-z4lfAdGWfAKcFSOcU+OasRYTt3AO0a+o5hxieL2PvPg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkgapi-25.08.0.tar.xz",
+    "hash": "sha256-Ur8jIV6/y5LvqVYzzW442oxlOHdxtCfok7UXJyVgObE="
   },
   "libkleo": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkleo-25.04.3.tar.xz",
-    "hash": "sha256-fJszSyJsmQ1Rk7Lmajzo3hxepsKvyRdSgOb0TQKnyqg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkleo-25.08.0.tar.xz",
+    "hash": "sha256-IMlVPHZS+LxZlJz0uScRx7DlpIb8SxDYUTRkOQVtK9Q="
   },
   "libkmahjongg": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkmahjongg-25.04.3.tar.xz",
-    "hash": "sha256-ZXCwVNArEvfAs30o3YkwwXzGpGFkN2E0SKtpzEsIRGw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkmahjongg-25.08.0.tar.xz",
+    "hash": "sha256-nE590vbrseo95jwoSf0wWm2+ssubIpaSqexaq933aIA="
   },
   "libkomparediff2": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libkomparediff2-25.04.3.tar.xz",
-    "hash": "sha256-qxd5807apRN1xqSMkWcj8zLYep0jIY7GwERsYRKqVkw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libkomparediff2-25.08.0.tar.xz",
+    "hash": "sha256-XHh83zO2D22k8pVCODSYJmB8AHP0+bMKas5lgAyaJcA="
   },
   "libksane": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libksane-25.04.3.tar.xz",
-    "hash": "sha256-6rl+MZzY4CDmPEnKPBgYiJjTJtNWjJOaVkC0LNwcJl8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libksane-25.08.0.tar.xz",
+    "hash": "sha256-mUYbE1u1USXKmH1JEaMqTEusM/379xC2SDVRrJYftjs="
   },
   "libksieve": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libksieve-25.04.3.tar.xz",
-    "hash": "sha256-B/bZc2LkCNq8+xkbC/1yjt/VmW7jeoQHTpKMsunBOp0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libksieve-25.08.0.tar.xz",
+    "hash": "sha256-p+bm9SN33Ad1C9zvg12fzGMIhXezD9/wf/cQYAyx/nY="
   },
   "libktorrent": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/libktorrent-25.04.3.tar.xz",
-    "hash": "sha256-E3prFLvdUSHHr8qOba0OUv997oCm5bVGOGV/E8Boc6g="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/libktorrent-25.08.0.tar.xz",
+    "hash": "sha256-5CK8h+PRToZDo5fztPfRuqPAudn22yCG70NIh1K6Flc="
   },
   "lokalize": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/lokalize-25.04.3.tar.xz",
-    "hash": "sha256-VnTDYXktr5tokvSiZ9kbzu8kX2Fh3P/XXR3VxLQ7IyE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/lokalize-25.08.0.tar.xz",
+    "hash": "sha256-8O9+/ysRzakeQVRyP6spNsEH5GIhX1o93aHkGMXdFRQ="
   },
   "lskat": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/lskat-25.04.3.tar.xz",
-    "hash": "sha256-l6HCD4Ab4WX+fmByEyQDQe31TX/iblYz+WWJZsoNpQ0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/lskat-25.08.0.tar.xz",
+    "hash": "sha256-M+ADGTSW56sX65hLllWhRlYmPKM/WRyeo9G/jxiK8uY="
   },
   "mailcommon": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/mailcommon-25.04.3.tar.xz",
-    "hash": "sha256-JSWqd4qSL2c19XGjKolv36+hqt/MSuvWYZMGqY8hNSE="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/mailcommon-25.08.0.tar.xz",
+    "hash": "sha256-adfwmaEhKzJTperWFA3PrEl1D3n8arTEc3r5h+Blup8="
   },
   "mailimporter": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/mailimporter-25.04.3.tar.xz",
-    "hash": "sha256-fgJvRrapdLWtgs10tE//YCYiiyjYuonkr56qCP4LNn4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/mailimporter-25.08.0.tar.xz",
+    "hash": "sha256-XF0vu+KULyp7G2YNtVvGzaxJ200d1+4AYuwLtZ/8JVI="
   },
   "marble": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/marble-25.04.3.tar.xz",
-    "hash": "sha256-HC/tI2fc6wexiYaZ97zs1a1n4k06jtVuF/ujeSxSqkQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/marble-25.08.0.tar.xz",
+    "hash": "sha256-b1vxzrwzEc4kOcQkP5CtJJci7fEqlvuSfKYLg+mMfJo="
   },
   "markdownpart": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/markdownpart-25.04.3.tar.xz",
-    "hash": "sha256-TXuZzuRe00BTXCRDePcUGsR9cNdbfCidk6UVFrZgw8E="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/markdownpart-25.08.0.tar.xz",
+    "hash": "sha256-sRDQaacbq15UAYsclRljmFYJuXlEX2j01IGP3Q9q9v0="
   },
   "massif-visualizer": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/massif-visualizer-25.04.3.tar.xz",
-    "hash": "sha256-dirD6Cr/V2xItRHzf8oEISHPqhD2TfMQGbGKe7AJiDQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/massif-visualizer-25.08.0.tar.xz",
+    "hash": "sha256-bygsvPWzw749DwYsjWn0WKQpTIBHIM3EVXb7FOS/E4A="
   },
   "mbox-importer": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/mbox-importer-25.04.3.tar.xz",
-    "hash": "sha256-EWmS/jknp08nL6m4qxuy9JTc26Bi0EXZ0eVtJIpS0/M="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/mbox-importer-25.08.0.tar.xz",
+    "hash": "sha256-mPyn1pQNQd4h172LOZWWoTaG2V/dRmst09269AVSSHs="
   },
   "merkuro": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/merkuro-25.04.3.tar.xz",
-    "hash": "sha256-whPn9L10bmmexWMVzSY5MSQoPpGQpenCw63yGBHN3ic="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/merkuro-25.08.0.tar.xz",
+    "hash": "sha256-Cmsqe1S2R2BJVbI9+Y2jL3eZxsWZ+P1/QD9cWC6Qkhg="
   },
   "messagelib": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/messagelib-25.04.3.tar.xz",
-    "hash": "sha256-hwSP68utmCe47B2JSqc5ltXEjXhAJzoE2vt94AmRwOs="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/messagelib-25.08.0.tar.xz",
+    "hash": "sha256-XfYLX6Rqe+Ino+VenjuaEvZgmUgY3CVM63Y9x+C1u0Q="
   },
   "mimetreeparser": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/mimetreeparser-25.04.3.tar.xz",
-    "hash": "sha256-JqREDVDKYtsfFUeUVX1aIWrMRK6WNH4HIgAlWiZ8SsQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/mimetreeparser-25.08.0.tar.xz",
+    "hash": "sha256-YGMz7M91Lm7kcmDkJ1lmSWlUJdhe1+XhLTMsdYgvlso="
   },
   "minuet": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/minuet-25.04.3.tar.xz",
-    "hash": "sha256-jYvX44kWIkMsUqm50L9Lwak6zp/dGf1DS7eHI54RcFc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/minuet-25.08.0.tar.xz",
+    "hash": "sha256-g4rZL1QFishLjLNBGSLzqEiRDjuH87D66+7iWRupd0Q="
   },
   "neochat": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/neochat-25.04.3.tar.xz",
-    "hash": "sha256-rUQ4X/3Xj4E0Q/rIcCAD7hbTav7e0L3wL9TJKMSHxTw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/neochat-25.08.0.tar.xz",
+    "hash": "sha256-lg8FpnbL7ZoGO/nN9T9j9NgX8HoKz1Lt1AGFMg0ySOY="
   },
   "okular": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/okular-25.04.3.tar.xz",
-    "hash": "sha256-0LW7Cw7qtGqiNnyNgQlhhb0iYXEHAchPHG4jmOUFi/s="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/okular-25.08.0.tar.xz",
+    "hash": "sha256-jHDESOiqjFXDYjAk7h1wkwiIZypQPEDGCvLecC/+ZPw="
   },
   "palapeli": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/palapeli-25.04.3.tar.xz",
-    "hash": "sha256-seIlOsonyOaQsc0gT6KsH+OfGM8Qa+Sj75bek0Er2E8="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/palapeli-25.08.0.tar.xz",
+    "hash": "sha256-pdIlKpCWjfvSYuPlfL9cPkMu/PaQjd4UmwRCi+2YbmE="
   },
   "parley": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/parley-25.04.3.tar.xz",
-    "hash": "sha256-XkpWiAm6sMCxP0zHSiOLNqemd5fruh5VJ0UBWnLnEAY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/parley-25.08.0.tar.xz",
+    "hash": "sha256-zlAtpBkMRIhz4lue7yTQZwuPWz05o9IXnFPboJzKLLs="
   },
   "partitionmanager": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/partitionmanager-25.04.3.tar.xz",
-    "hash": "sha256-IWpFdNm2O1LHSrOGySz41cK2NK/svPvdc0to2fzl68o="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/partitionmanager-25.08.0.tar.xz",
+    "hash": "sha256-KqBP1PgcwshjJlYr8e/SKI0VtKSEgBvhqdUb1r/Jb8M="
   },
   "picmi": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/picmi-25.04.3.tar.xz",
-    "hash": "sha256-yU9aP+ikQBtAAeIf8+J0y0Ie5W8u99rq/4gdpwmmaqU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/picmi-25.08.0.tar.xz",
+    "hash": "sha256-wO2+TaD7x4IjiTo/7By6dYQPCx63NaShC+Qi95u5WaM="
   },
   "pim-data-exporter": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/pim-data-exporter-25.04.3.tar.xz",
-    "hash": "sha256-hRiykrAp9kPITPW05Hn/JkIos+H+BSYzzBh2RQvVWNI="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/pim-data-exporter-25.08.0.tar.xz",
+    "hash": "sha256-21N+slDbz7hlNDupTsSqJVjrwUJaGIu0FRUFjM2FPfY="
   },
   "pim-sieve-editor": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/pim-sieve-editor-25.04.3.tar.xz",
-    "hash": "sha256-siSC18dOJXi8NH0IzHlY8hRmFIKCbxTI9elXyS9uwAY="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/pim-sieve-editor-25.08.0.tar.xz",
+    "hash": "sha256-t2N2GUes9YJsNY4sQ5tNqZH5ojt605r7gPNLysRxu70="
   },
   "pimcommon": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/pimcommon-25.04.3.tar.xz",
-    "hash": "sha256-fmy1VM4lRQ8tm5iAXWQE6NYQ/aQRAD60phcmxxBESFU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/pimcommon-25.08.0.tar.xz",
+    "hash": "sha256-qVn732PsA13cAj/B3lubY8yQvwV0zYk2JCywTy6VPxQ="
   },
   "plasmatube": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/plasmatube-25.04.3.tar.xz",
-    "hash": "sha256-vQXjtMo76H0FwjLfkmg7+9WLtiOdGK1gGr5LTpz5sPs="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/plasmatube-25.08.0.tar.xz",
+    "hash": "sha256-5bjG4jntSD4OdJXjsxE4XhVV/6VTGoMdvtuNjpXbZfI="
   },
   "poxml": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/poxml-25.04.3.tar.xz",
-    "hash": "sha256-NeFY24XGwVJQ67F/YwYq1beOg+p/ocyWbtjKGYr4kRA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/poxml-25.08.0.tar.xz",
+    "hash": "sha256-voEd4npyMw3sZAHo9zS51mCwlP+hxQXoDcgEA+A3Yi0="
   },
   "qmlkonsole": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/qmlkonsole-25.04.3.tar.xz",
-    "hash": "sha256-cFDfgoJjKlNPgd352vmGl24BYLCQj0Eqviccf2nm31U="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/qmlkonsole-25.08.0.tar.xz",
+    "hash": "sha256-BsuRVVNgedQKaM+OisUtyOaG37aOn7LweMhYwUZcpCQ="
   },
   "qrca": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/qrca-25.04.3.tar.xz",
-    "hash": "sha256-puEtUCAUNIzmSomT9iwCDDL55HsTjm2nCIvxGvZHvUc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/qrca-25.08.0.tar.xz",
+    "hash": "sha256-Dcjso8582FkDZU6aBzyH1EpTYuOgZs7GxA5Dv357O90="
   },
   "rocs": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/rocs-25.04.3.tar.xz",
-    "hash": "sha256-eqCVtmBdvZB1JQsHDTiLePwtc59IO0BKQRgse/twWpk="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/rocs-25.08.0.tar.xz",
+    "hash": "sha256-tOjnAjA3ZyaUY0c3B89LJKPZn1+UM8x8LOLl5A3zHIk="
   },
   "signon-kwallet-extension": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/signon-kwallet-extension-25.04.3.tar.xz",
-    "hash": "sha256-dZGItNxhPvd1AyxlOAqN/A81uJM+v1Nl6rynfbZ95dA="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/signon-kwallet-extension-25.08.0.tar.xz",
+    "hash": "sha256-mCiZqFZ+zb5HUwtT/TXBGabOyOrPdJtlmKHZa7ScjPw="
   },
   "skanlite": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/skanlite-25.04.3.tar.xz",
-    "hash": "sha256-psFsUwovkQUwJVjQajd6e8B2vnUXp2kHfJSmQxcn9Gg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/skanlite-25.08.0.tar.xz",
+    "hash": "sha256-TXkLjLqg8vGTEYo73dyOzYnoUT7aT5rmGIYt+QNM4Pg="
   },
   "skanpage": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/skanpage-25.04.3.tar.xz",
-    "hash": "sha256-Zyf/2b1XbtvQtKCEFiXP9dc3DmyLZnxm1fU1XNsaLi0="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/skanpage-25.08.0.tar.xz",
+    "hash": "sha256-t3VgEMmNUHtiuKX6Q97lClhfK+eM80KZak6AWngxnQM="
   },
   "skladnik": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/skladnik-25.04.3.tar.xz",
-    "hash": "sha256-nce8LnFI2dBVGme9Vrao+sNPwXzPEbrwQHW4s5ryffw="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/skladnik-25.08.0.tar.xz",
+    "hash": "sha256-UwJW5ufE+mWiHxy7NnoqY42u803cwqURgN4iP7G6aU0="
   },
   "step": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/step-25.04.3.tar.xz",
-    "hash": "sha256-CqhuLdC+u9nai4t30No82STiW+cISsyvEYUNUYV/uj4="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/step-25.08.0.tar.xz",
+    "hash": "sha256-mUurTQdQz96zrx+S1kU+4XPNSD45KtFwv1JQsjtN3zo="
   },
   "svgpart": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/svgpart-25.04.3.tar.xz",
-    "hash": "sha256-GT+FLX0fuk7HrSXdWdVn1Yu2Uz5DalDYD1T+G5QgKyQ="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/svgpart-25.08.0.tar.xz",
+    "hash": "sha256-yDZSn1pAFMT5ra19VP2Ffkyznalc7XEOcE1PgNOvDzA="
   },
   "sweeper": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/sweeper-25.04.3.tar.xz",
-    "hash": "sha256-yinXHLoWSQDFNCgzvy/HdMkkOQMCzAjbkUaYwHDsB/M="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/sweeper-25.08.0.tar.xz",
+    "hash": "sha256-YoI8OMq9j7t8mkQBRk7dPDP4pPgHQDNGAb9aSEstTcw="
   },
   "telly-skout": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/telly-skout-25.04.3.tar.xz",
-    "hash": "sha256-l1ob5vZ2NwnAzi7ob4+B5d4vOHRKrhKoYNiaUFsROrU="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/telly-skout-25.08.0.tar.xz",
+    "hash": "sha256-Uvl7EP/1UWAV3QzyVPCJPfOSs5LCpCr5G1+VnX/k3jI="
   },
   "tokodon": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/tokodon-25.04.3.tar.xz",
-    "hash": "sha256-fv+8Z+zC9sATiYtOORkkZ09BGJLlE8fo9b3lalReMxc="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/tokodon-25.08.0.tar.xz",
+    "hash": "sha256-jPNFjwfe8cvN2z5CcHzsHaKANMrO8NvBead6LjXGrmo="
   },
   "umbrello": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/umbrello-25.04.3.tar.xz",
-    "hash": "sha256-6aBlu2Jsl6SLtD6ZJIm1jBUCYWYBRQXkKFLW6Wm+jsM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/umbrello-25.08.0.tar.xz",
+    "hash": "sha256-dVz6eoraFRdhShdaQCk6mC3OTD60c5yjl6QSRxO0/G0="
   },
   "yakuake": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/yakuake-25.04.3.tar.xz",
-    "hash": "sha256-t6v1ftjmjRe+31HULco8tqJrMWuDBHb+3NtByzWdbAM="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/yakuake-25.08.0.tar.xz",
+    "hash": "sha256-Iru6bJeO4msbdDNQHHc/0cO2XEuVoK/Gw3mPCcw7Oxk="
   },
   "zanshin": {
-    "version": "25.04.3",
-    "url": "mirror://kde/stable/release-service/25.04.3/src/zanshin-25.04.3.tar.xz",
-    "hash": "sha256-92+VsMc6eY0fudzAU2dFas4yIpbz7Kpow089amZAQVg="
+    "version": "25.08.0",
+    "url": "mirror://kde/stable/release-service/25.08.0/src/zanshin-25.08.0.tar.xz",
+    "hash": "sha256-FswV8iZX5WkU0WN4MPi3y0ZQBO6KpzkwQ5+X76zHQ0U="
   }
 }
\ No newline at end of file
