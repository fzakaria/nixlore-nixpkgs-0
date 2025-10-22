From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/data: remove with lib
Date: Wed, 22 Oct 2025 13:42:11 +0000
Message-ID: <454555.patch.89c88ca37025@nixpkgs.nixlore.dev>
In-Reply-To: <454555@nixpkgs.nixlore.dev>
References: <454555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454555/commits/89c88ca370257939b946d8f514e06c9095675cba
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/font-awesome/default.nix         |  8 ++++----
 pkgs/data/fonts/iosevka/comfy.nix                |  6 +++---
 pkgs/data/fonts/liberation-fonts/default.nix     |  6 +++---
 pkgs/data/fonts/maple-font/default.nix           |  8 ++++----
 pkgs/data/fonts/mplus-outline-fonts/default.nix  | 16 ++++++++--------
 pkgs/data/fonts/openmoji/default.nix             |  8 ++++----
 pkgs/data/fonts/pretendard/default.nix           |  8 ++++----
 pkgs/data/fonts/tex-gyre-math/default.nix        |  8 ++++----
 pkgs/data/fonts/tex-gyre/default.nix             |  6 +++---
 .../icons/beauty-line-icon-theme/default.nix     |  8 ++++----
 pkgs/data/icons/bibata-cursors/translucent.nix   |  6 +++---
 .../data/icons/flat-remix-icon-theme/default.nix |  6 +++---
 pkgs/data/icons/gruppled-cursors/default.nix     |  6 +++---
 .../data/icons/gruppled-lite-cursors/default.nix |  6 +++---
 .../icons/gruvbox-dark-icons-gtk/default.nix     |  8 ++++----
 .../icons/la-capitaine-icon-theme/default.nix    |  8 ++++----
 pkgs/data/icons/maia-icon-theme/default.nix      |  8 ++++----
 pkgs/data/icons/numix-icon-theme/default.nix     |  8 ++++----
 pkgs/data/icons/tango-icon-theme/default.nix     |  6 +++---
 pkgs/data/misc/fedora-backgrounds/generic.nix    |  6 +++---
 pkgs/data/misc/nixos-artwork/wallpapers.nix      |  4 ++--
 pkgs/data/themes/adwaita-qt/default.nix          |  6 +++---
 pkgs/data/themes/andromeda-gtk-theme/default.nix |  8 ++++----
 pkgs/data/themes/ant-theme/ant-bloody.nix        |  8 ++++----
 pkgs/data/themes/ant-theme/ant-nebula.nix        |  8 ++++----
 pkgs/data/themes/ant-theme/ant.nix               |  8 ++++----
 pkgs/data/themes/chili-sddm/default.nix          |  4 ++--
 pkgs/data/themes/elegant-sddm/default.nix        |  6 +++---
 pkgs/data/themes/gtk-theme-framework/default.nix |  4 ++--
 .../kde-rounded-corners/default.nix              |  6 +++---
 .../sierra-breeze-enhanced/default.nix           |  6 +++---
 pkgs/data/themes/plata/default.nix               |  8 ++++----
 pkgs/data/themes/qtcurve/default.nix             |  6 +++---
 33 files changed, 116 insertions(+), 116 deletions(-)

diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
index 2461436017e9..81af752fc3df 100644
--- a/pkgs/data/fonts/font-awesome/default.nix
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -28,16 +28,16 @@ let
         runHook postInstall
       '';
 
-      meta = with lib; {
+      meta = {
         description = "Font Awesome - OTF font";
         longDescription = ''
           Font Awesome gives you scalable vector icons that can instantly be customized.
           This package includes only the OTF font. For full CSS etc. see the project website.
         '';
         homepage = "https://fontawesome.com/";
-        license = licenses.ofl;
-        platforms = platforms.all;
-        maintainers = with maintainers; [
+        license = lib.licenses.ofl;
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [
           abaldeau
           johnazoidberg
         ];
diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
index 7269a62c2837..0fc7c0a76d7b 100644
--- a/pkgs/data/fonts/iosevka/comfy.nix
+++ b/pkgs/data/fonts/iosevka/comfy.nix
@@ -57,16 +57,16 @@ let
 
             npmDepsHash = "sha256-xwGR21+CpZRFdZYz8SQrSf1tkp3fjGudoMmP5TGgEe8=";
 
-            meta = with lib; {
+            meta = {
               inherit (src.meta) homepage;
               description = ''
                 Customised build of the Iosevka typeface, with a consistent
                 rounded style and overrides for almost all individual glyphs
                 in both roman (upright) and italic (slanted) variants.
               '';
-              license = licenses.ofl;
+              license = lib.licenses.ofl;
               platforms = iosevka.meta.platforms;
-              maintainers = [ maintainers.DamienCassou ];
+              maintainers = [ lib.maintainers.DamienCassou ];
             };
           }
         );
diff --git a/pkgs/data/fonts/liberation-fonts/default.nix b/pkgs/data/fonts/liberation-fonts/default.nix
index 2e1e0e68cae3..bf211347e022 100644
--- a/pkgs/data/fonts/liberation-fonts/default.nix
+++ b/pkgs/data/fonts/liberation-fonts/default.nix
@@ -42,7 +42,7 @@ let
         done
       '';
 
-      meta = with lib; {
+      meta = {
         description = "Liberation Fonts, replacements for Times New Roman, Arial, and Courier New";
         longDescription = ''
           The Liberation Fonts are intended to be replacements for the three most
@@ -56,9 +56,9 @@ let
           Bitstream Vera Sans Mono).
         '';
 
-        license = licenses.ofl;
+        license = lib.licenses.ofl;
         homepage = "https://github.com/liberationfonts";
-        maintainers = with maintainers; [ raskin ];
+        maintainers = with lib.maintainers; [ raskin ];
       };
     };
 in
diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
index 721d73c96d1f..4e608b10636f 100644
--- a/pkgs/data/fonts/maple-font/default.nix
+++ b/pkgs/data/fonts/maple-font/default.nix
@@ -33,14 +33,14 @@ let
         find . -name '*.woff2'  -exec install -Dt $out/share/fonts/woff2 {} \;
       '';
 
-      meta = with lib; {
+      meta = {
         homepage = "https://github.com/subframe7536/Maple-font";
         description = ''
           Open source ${desc} font with round corner and ligatures for IDE and command line
         '';
-        license = licenses.ofl;
-        platforms = platforms.all;
-        maintainers = with maintainers; [ oluceps ];
+        license = lib.licenses.ofl;
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [ oluceps ];
       };
     };
 
diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index 9c2404822a82..d9fcbcbfec75 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -26,12 +26,12 @@ in
       runHook postInstall
     '';
 
-    meta = with lib; {
+    meta = {
       description = "M+ Outline Fonts (legacy OSDN release)";
       homepage = "https://mplus-fonts.osdn.jp";
-      maintainers = with maintainers; [ uakci ];
-      platforms = platforms.all;
-      license = licenses.mplus;
+      maintainers = with lib.maintainers; [ uakci ];
+      platforms = lib.platforms.all;
+      license = lib.licenses.mplus;
     };
   };
 
@@ -56,12 +56,12 @@ in
       runHook postInstall
     '';
 
-    meta = with lib; {
+    meta = {
       description = "M+ Outline Fonts (GitHub release)";
       homepage = "https://mplusfonts.github.io";
-      maintainers = with maintainers; [ uakci ];
-      platforms = platforms.all;
-      license = licenses.ofl;
+      maintainers = with lib.maintainers; [ uakci ];
+      platforms = lib.platforms.all;
+      license = lib.licenses.ofl;
     };
   };
 }
diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 2814c04d0b71..f8def2919da2 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -95,13 +95,13 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
-    license = licenses.cc-by-sa-40;
-    maintainers = with maintainers; [
+  meta = {
+    license = lib.licenses.cc-by-sa-40;
+    maintainers = with lib.maintainers; [
       _999eagle
       fgaz
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     homepage = "https://openmoji.org/";
     downloadPage = "https://github.com/hfg-gmuend/openmoji/releases";
     description = "Open-source emojis for designers, developers and everyone else";
diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index b51de3cfd627..bb0d2287a198 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -30,12 +30,12 @@ let
         runHook postInstall
       '';
 
-      meta = with lib; {
+      meta = {
         homepage = "https://github.com/orioncactus/pretendard";
         description = "Alternative font to system-ui for all platforms";
-        license = licenses.ofl;
-        platforms = platforms.all;
-        maintainers = with maintainers; [ sudosubin ];
+        license = lib.licenses.ofl;
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [ sudosubin ];
       };
     };
 
diff --git a/pkgs/data/fonts/tex-gyre-math/default.nix b/pkgs/data/fonts/tex-gyre-math/default.nix
index fbed169a7e03..6e0b5cffab17 100644
--- a/pkgs/data/fonts/tex-gyre-math/default.nix
+++ b/pkgs/data/fonts/tex-gyre-math/default.nix
@@ -61,7 +61,7 @@ let
       outputHashMode = "recursive";
       inherit outputHash;
 
-      meta = with lib; {
+      meta = {
         longDescription = ''
           TeX Gyre ${displayName} Math is a math companion for the TeX Gyre
           ${displayName} family of fonts (see
@@ -71,9 +71,9 @@ let
         # "The TeX Gyre Math fonts are licensed under the GUST Font License (GFL),
         # which is a free license, legally equivalent to the LaTeX Project Public
         # License (LPPL), version 1.3c or later." - GUST website
-        license = licenses.lppl13c;
-        maintainers = with maintainers; [ siddharthist ];
-        platforms = platforms.all;
+        license = lib.licenses.lppl13c;
+        maintainers = with lib.maintainers; [ siddharthist ];
+        platforms = lib.platforms.all;
       };
     };
 in
diff --git a/pkgs/data/fonts/tex-gyre/default.nix b/pkgs/data/fonts/tex-gyre/default.nix
index a0b7b01cff6b..bc6a7a0336f3 100644
--- a/pkgs/data/fonts/tex-gyre/default.nix
+++ b/pkgs/data/fonts/tex-gyre/default.nix
@@ -34,14 +34,14 @@ let
       outputHashMode = "recursive";
       inherit outputHash;
 
-      meta = with lib; {
+      meta = {
         homepage = "http://www.gust.org.pl/projects/e-foundry/tex-gyre";
         # "The TeX Gyre fonts are licensed under the GUST Font License (GFL),
         # which is a free license, legally equivalent to the LaTeX Project Public
         # License (LPPL), version 1.3c or later." - GUST website
-        license = licenses.lppl13c;
+        license = lib.licenses.lppl13c;
         maintainers = [ ];
-        platforms = platforms.all;
+        platforms = lib.platforms.all;
       };
     };
 in
diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
index af4c09e9adff..02bd407f9507 100644
--- a/pkgs/data/icons/beauty-line-icon-theme/default.nix
+++ b/pkgs/data/icons/beauty-line-icon-theme/default.nix
@@ -53,11 +53,11 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "BeautyLine icon theme";
     homepage = "https://www.gnome-look.org/p/1425426/";
-    platforms = platforms.linux;
-    license = [ licenses.publicDomain ];
-    maintainers = with maintainers; [ lwb-2021 ];
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.publicDomain ];
+    maintainers = with lib.maintainers; [ lwb-2021 ];
   };
 }
diff --git a/pkgs/data/icons/bibata-cursors/translucent.nix b/pkgs/data/icons/bibata-cursors/translucent.nix
index 1de84b0ff499..f8756a855c50 100644
--- a/pkgs/data/icons/bibata-cursors/translucent.nix
+++ b/pkgs/data/icons/bibata-cursors/translucent.nix
@@ -20,11 +20,11 @@ stdenvNoCC.mkDerivation rec {
     cp -pr Bibata_* $out/share/icons/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Translucent Varient of the Material Based Cursor";
     homepage = "https://github.com/Silicasandwhich/Bibata_Cursor_Translucent";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/data/icons/flat-remix-icon-theme/default.nix b/pkgs/data/icons/flat-remix-icon-theme/default.nix
index ad9d166a5a6b..402502e3a02c 100644
--- a/pkgs/data/icons/flat-remix-icon-theme/default.nix
+++ b/pkgs/data/icons/flat-remix-icon-theme/default.nix
@@ -45,12 +45,12 @@ stdenvNoCC.mkDerivation rec {
     recordPropagatedDependencies
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Flat remix is a pretty simple icon theme inspired on material design";
     homepage = "https://drasite.com/flat-remix";
-    license = with licenses; [ gpl3Only ];
+    license = with lib.licenses; [ gpl3Only ];
     # breeze-icons and pantheon.elementary-icon-theme dependencies are restricted to linux
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/data/icons/gruppled-cursors/default.nix b/pkgs/data/icons/gruppled-cursors/default.nix
index 4a223fc67d33..f03313de4e77 100644
--- a/pkgs/data/icons/gruppled-cursors/default.nix
+++ b/pkgs/data/icons/gruppled-cursors/default.nix
@@ -21,10 +21,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r ${theme}/{cursors,index.theme} $out/share/icons/${theme}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Gruppled Cursors theme";
     homepage = "https://github.com/nim65s/gruppled-cursors";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ nim65s ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ nim65s ];
   };
 })
diff --git a/pkgs/data/icons/gruppled-lite-cursors/default.nix b/pkgs/data/icons/gruppled-lite-cursors/default.nix
index bd564ea565c1..9b1b6b073302 100644
--- a/pkgs/data/icons/gruppled-lite-cursors/default.nix
+++ b/pkgs/data/icons/gruppled-lite-cursors/default.nix
@@ -21,10 +21,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r ${theme}/{cursors,index.theme} $out/share/icons/${theme}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Gruppled Lite Cursors theme";
     homepage = "https://github.com/nim65s/gruppled-lite-cursors";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ nim65s ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ nim65s ];
   };
 })
diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
index f0cd2ed87c5f..8e1236a2222e 100644
--- a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
+++ b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
@@ -36,11 +36,11 @@ stdenvNoCC.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
-  meta = with lib; {
+  meta = {
     description = "Gruvbox icons for GTK based desktop environments";
     homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.nomisiv ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.nomisiv ];
   };
 }
diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
index 05d115b2be91..a5ccf9e328b1 100644
--- a/pkgs/data/icons/la-capitaine-icon-theme/default.nix
+++ b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
@@ -43,14 +43,14 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Icon theme inspired by macOS and Google's Material Design";
     homepage = "https://github.com/keeferrourke/la-capitaine-icon-theme";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3Plus
       mit
     ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
   };
 }
diff --git a/pkgs/data/icons/maia-icon-theme/default.nix b/pkgs/data/icons/maia-icon-theme/default.nix
index e0558ce70c38..618109efdf6c 100644
--- a/pkgs/data/icons/maia-icon-theme/default.nix
+++ b/pkgs/data/icons/maia-icon-theme/default.nix
@@ -45,11 +45,11 @@ stdenv.mkDerivation {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Icons based on Breeze and Super Flat Remix";
     homepage = "https://gitlab.manjaro.org/artwork/themes/maia";
-    license = licenses.lgpl3;
-    maintainers = with maintainers; [ mounium ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ mounium ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/data/icons/numix-icon-theme/default.nix b/pkgs/data/icons/numix-icon-theme/default.nix
index efe9fa722c65..26ea62baa7b0 100644
--- a/pkgs/data/icons/numix-icon-theme/default.nix
+++ b/pkgs/data/icons/numix-icon-theme/default.nix
@@ -51,12 +51,12 @@ stdenvNoCC.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Numix icon theme";
     homepage = "https://numixproject.github.io";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     # darwin cannot deal with file names differing only in case
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
   };
 }
diff --git a/pkgs/data/icons/tango-icon-theme/default.nix b/pkgs/data/icons/tango-icon-theme/default.nix
index 5d9a4883b7ba..dfc4fd52af13 100644
--- a/pkgs/data/icons/tango-icon-theme/default.nix
+++ b/pkgs/data/icons/tango-icon-theme/default.nix
@@ -44,10 +44,10 @@ stdenv.mkDerivation rec {
 
   postInstall = '''${gtk.out}/bin/gtk-update-icon-cache' "$out/share/icons/Tango" '';
 
-  meta = with lib; {
+  meta = {
     description = "Basic set of icons";
     homepage = "https://tango.freedesktop.org/Tango_Icon_Library";
-    platforms = platforms.linux;
-    license = licenses.publicDomain;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.publicDomain;
   };
 }
diff --git a/pkgs/data/misc/fedora-backgrounds/generic.nix b/pkgs/data/misc/fedora-backgrounds/generic.nix
index dd75ea9e88b1..e3735865927e 100644
--- a/pkgs/data/misc/fedora-backgrounds/generic.nix
+++ b/pkgs/data/misc/fedora-backgrounds/generic.nix
@@ -40,11 +40,11 @@ stdenvNoCC.mkDerivation {
     "WP_DIR_LN=$(DESTDIR)/share/backgrounds/$(WP_NAME)"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/fedoradesign/backgrounds";
     description = "Set of default and supplemental wallpapers for Fedora";
-    license = licenses.cc-by-sa-40;
-    platforms = platforms.unix;
+    license = lib.licenses.cc-by-sa-40;
+    platforms = lib.platforms.unix;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index 15c5f62d6d84..7a9af779e78f 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -63,10 +63,10 @@ let
           kdeFilePath = "${pkg}/share/wallpapers/${name}/contents/images/${src.name}";
         };
 
-        meta = with lib; {
+        meta = {
           inherit description license;
           homepage = "https://github.com/NixOS/nixos-artwork";
-          platforms = platforms.all;
+          platforms = lib.platforms.all;
         };
       };
     in
diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
index 0bc7a6e0297f..af90b8dd0e41 100644
--- a/pkgs/data/themes/adwaita-qt/default.nix
+++ b/pkgs/data/themes/adwaita-qt/default.nix
@@ -63,11 +63,11 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Style to bend Qt applications to look like they belong into GNOME Shell";
     homepage = "https://github.com/FedoraQt/adwaita-qt";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
index da49e70adeba..281c0eee0b57 100644
--- a/pkgs/data/themes/andromeda-gtk-theme/default.nix
+++ b/pkgs/data/themes/andromeda-gtk-theme/default.nix
@@ -56,12 +56,12 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Elegant dark theme for gnome, mate, budgie, cinnamon, xfce";
     homepage = "https://github.com/EliverLara/Andromeda-gtk";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       jakedevs
       romildo
     ];
diff --git a/pkgs/data/themes/ant-theme/ant-bloody.nix b/pkgs/data/themes/ant-theme/ant-bloody.nix
index b00455b79a67..a4400df7ce6a 100644
--- a/pkgs/data/themes/ant-theme/ant-bloody.nix
+++ b/pkgs/data/themes/ant-theme/ant-bloody.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Bloody variant of the Ant theme";
     homepage = "https://github.com/EliverLara/${themeName}";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alexarice ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ alexarice ];
   };
 }
diff --git a/pkgs/data/themes/ant-theme/ant-nebula.nix b/pkgs/data/themes/ant-theme/ant-nebula.nix
index 3e7a31902cc2..7652f622f98b 100644
--- a/pkgs/data/themes/ant-theme/ant-nebula.nix
+++ b/pkgs/data/themes/ant-theme/ant-nebula.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Nebula variant of the Ant theme";
     homepage = "https://github.com/EliverLara/${themeName}";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alexarice ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ alexarice ];
   };
 }
diff --git a/pkgs/data/themes/ant-theme/ant.nix b/pkgs/data/themes/ant-theme/ant.nix
index e6bc0f848681..6f70e6b3c143 100644
--- a/pkgs/data/themes/ant-theme/ant.nix
+++ b/pkgs/data/themes/ant-theme/ant.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Flat and light theme with a modern look";
     homepage = "https://github.com/EliverLara/${themeName}";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alexarice ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ alexarice ];
   };
 }
diff --git a/pkgs/data/themes/chili-sddm/default.nix b/pkgs/data/themes/chili-sddm/default.nix
index cb6939b3d3e4..891d2a305a67 100644
--- a/pkgs/data/themes/chili-sddm/default.nix
+++ b/pkgs/data/themes/chili-sddm/default.nix
@@ -48,8 +48,8 @@ stdenv.mkDerivation {
 
     echo ${qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
   '';
-  meta = with lib; {
-    license = licenses.gpl3;
+  meta = {
+    license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ sents ];
     homepage = "https://github.com/MarianArlt/sddm-chili";
     description = "Chili login theme for SDDM";
diff --git a/pkgs/data/themes/elegant-sddm/default.nix b/pkgs/data/themes/elegant-sddm/default.nix
index 56545c77c843..260147e4be64 100644
--- a/pkgs/data/themes/elegant-sddm/default.nix
+++ b/pkgs/data/themes/elegant-sddm/default.nix
@@ -58,10 +58,10 @@ stdenvNoCC.mkDerivation {
     echo ${qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Sleek and stylish SDDM theme crafted in QML";
     homepage = "https://github.com/surajmandalcell/Elegant-sddm";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
diff --git a/pkgs/data/themes/gtk-theme-framework/default.nix b/pkgs/data/themes/gtk-theme-framework/default.nix
index 4d9179e8033a..5597066faac9 100644
--- a/pkgs/data/themes/gtk-theme-framework/default.nix
+++ b/pkgs/data/themes/gtk-theme-framework/default.nix
@@ -33,9 +33,9 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/jaxwilko/gtk-theme-framework";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
index d808ae3690a8..d19f0c004cb0 100644
--- a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
+++ b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
@@ -36,10 +36,10 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Rounds the corners of your windows";
     homepage = "https://github.com/matinlotfali/KDE-Rounded-Corners";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ devusb ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ devusb ];
   };
 }
diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
index 6b3331ccd613..835c51aaa9d8 100644
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation rec {
     "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "OSX-like window decoration for KDE Plasma written in C++";
     homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
     changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ A1ca7raz ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ A1ca7raz ];
   };
 }
diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
index 405c818d7ff9..92c770ec7c9a 100644
--- a/pkgs/data/themes/plata/default.nix
+++ b/pkgs/data/themes/plata/default.nix
@@ -96,14 +96,14 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "GTK theme based on Material Design Refresh";
     homepage = "https://gitlab.com/tista500/plata-theme";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2
       cc-by-sa-40
     ];
-    platforms = platforms.linux;
-    maintainers = [ maintainers.tadfisher ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.tadfisher ];
   };
 }
diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
index 9339cdbf3380..dd498aa09a8b 100644
--- a/pkgs/data/themes/qtcurve/default.nix
+++ b/pkgs/data/themes/qtcurve/default.nix
@@ -97,11 +97,11 @@ mkDerivation rec {
     "-DENABLE_QT4=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/QtCurve/qtcurve";
     description = "Widget styles for Qt5/Plasma 5 and gtk2";
-    platforms = platforms.linux;
-    license = licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
   };
 }
