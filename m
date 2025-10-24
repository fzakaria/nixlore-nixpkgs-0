From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: remove superflous usage of pname
Date: Fri, 24 Oct 2025 23:14:45 +0000
Message-ID: <455395.patch.74d587a4d31b@nixpkgs.nixlore.dev>
In-Reply-To: <455395@nixpkgs.nixlore.dev>
References: <455395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455395/commits/74d587a4d31b436ee616120b57281501f04910e2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alda/package.nix              |  4 ++--
 pkgs/by-name/al/alephone/package.nix          | 17 +++++++-------
 pkgs/by-name/de/deepgit/package.nix           |  8 +++----
 pkgs/by-name/gc/gcab/package.nix              |  2 +-
 pkgs/by-name/gr/grilo/package.nix             |  4 ++--
 pkgs/by-name/jo/johnny/package.nix            | 14 +++++------
 pkgs/by-name/la/lasem/package.nix             |  4 ++--
 pkgs/by-name/py/pyfa/package.nix              | 10 ++++----
 pkgs/by-name/ra/rambox/package.nix            | 23 ++++++++-----------
 pkgs/by-name/ra/raylib/package.nix            |  5 ++--
 .../sp/space-station-14-launcher/package.nix  | 13 ++++-------
 pkgs/by-name/vi/vimix-gtk-themes/package.nix  | 14 ++++-------
 pkgs/by-name/vi/vimix-icon-theme/package.nix  |  8 ++-----
 13 files changed, 54 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
index c497fd4bc6bd..6e45ac10679a 100644
--- a/pkgs/by-name/al/alda/package.nix
+++ b/pkgs/by-name/al/alda/package.nix
@@ -20,7 +20,7 @@ let
   license = lib.licenses.epl20;
 
   alda_client = buildGoModule {
-    pname = "${pname}-client";
+    pname = "alda-client";
     inherit version src;
 
     sourceRoot = "${src.name}/client";
@@ -51,7 +51,7 @@ let
     };
   };
   alda_player = stdenv.mkDerivation {
-    pname = "${pname}-player";
+    pname = "alda-player";
     inherit version src;
 
     sourceRoot = "${src.name}/player";
diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 1442f6c5263f..42fb25a838dc 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.makeWrapper =
     {
-      pname,
       desktopName,
       version,
       zip,
@@ -116,12 +115,12 @@ stdenv.mkDerivation (finalAttrs: {
     }@extraArgs:
     stdenv.mkDerivation (
       {
-        inherit pname version;
+        inherit version;
 
         desktopItem = makeDesktopItem {
           name = desktopName;
-          exec = pname;
-          genericName = pname;
+          exec = "alephone";
+          genericName = "alephone";
           categories = [ "Game" ];
           comment = meta.description;
           inherit desktopName icon;
@@ -138,11 +137,11 @@ stdenv.mkDerivation (finalAttrs: {
         dontBuild = true;
 
         installPhase = ''
-          mkdir -p $out/bin $out/data/$pname $out/share/applications
-          cp -a * $out/data/$pname
+          mkdir -p $out/bin $out/data/alephone $out/share/applications
+          cp -a * $out/data/alephone
           cp $desktopItem/share/applications/* $out/share/applications
-          makeWrapper ${finalAttrs.finalPackage}/bin/alephone $out/bin/$pname \
-            --add-flags $out/data/$pname
+          makeWrapper ${finalAttrs.finalPackage}/bin/alephone $out/bin/alephone \
+            --add-flags $out/data/alephone
         '';
       }
       // extraArgs
@@ -151,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
           finalAttrs.finalPackage.meta
           // {
             license = lib.licenses.free;
-            mainProgram = pname;
+            mainProgram = "alephone";
             hydraPlatforms = [ ];
           }
           // meta;
diff --git a/pkgs/by-name/de/deepgit/package.nix b/pkgs/by-name/de/deepgit/package.nix
index 8329f22511ad..4b6ca8b29758 100644
--- a/pkgs/by-name/de/deepgit/package.nix
+++ b/pkgs/by-name/de/deepgit/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   desktopItems = [
     (makeDesktopItem rec {
-      name = pname;
+      name = "deepgit";
       desktopName = "DeepGit";
       keywords = [ "git" ];
       comment = "Git-Client";
@@ -59,12 +59,12 @@ stdenv.mkDerivation rec {
       terminal = false;
       startupNotify = true;
       startupWMClass = desktopName;
-      exec = pname;
+      exec = "deepgit";
       mimeTypes = [
-        "x-scheme-handler/${pname}"
+        "x-scheme-handler/deepgit"
         "x-scheme-handler/sourcetree"
       ];
-      icon = pname;
+      icon = "deepgit";
     })
   ];
 
diff --git a/pkgs/by-name/gc/gcab/package.nix b/pkgs/by-name/gc/gcab/package.nix
index ef0fd4e45a4e..3e57dcdc2dc4 100644
--- a/pkgs/by-name/gc/gcab/package.nix
+++ b/pkgs/by-name/gc/gcab/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gcab";
       versionPolicy = "none";
     };
 
diff --git a/pkgs/by-name/gr/grilo/package.nix b/pkgs/by-name/gr/grilo/package.nix
index 4f8d2eefb3f1..ac1129b46b67 100644
--- a/pkgs/by-name/gr/grilo/package.nix
+++ b/pkgs/by-name/gr/grilo/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   setupHook = ./setup-hook.sh;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/grilo/${lib.versions.majorMinor version}/grilo-${version}.tar.xz";
     sha256 = "CGnIHRmrE5xmfXlWfBTdy2y1y/wBCNBMreKH6ylTZwY=";
   };
 
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "grilo";
       versionPolicy = "none";
     };
   };
diff --git a/pkgs/by-name/jo/johnny/package.nix b/pkgs/by-name/jo/johnny/package.nix
index 0c41b21e0c6c..7d04afef0ded 100644
--- a/pkgs/by-name/jo/johnny/package.nix
+++ b/pkgs/by-name/jo/johnny/package.nix
@@ -32,12 +32,12 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    install -D ${pname} $out/bin/${pname}
-    wrapProgram $out/bin/${pname} \
+    install -D johnny $out/bin/johnny
+    wrapProgram $out/bin/johnny \
       --prefix PATH : ${lib.makeBinPath [ john ]}
-    install -D README $out/share/doc/${pname}/README
-    install -D LICENSE $out/share/licenses/${pname}/LICENSE
-    install -D resources/icons/${pname}_128.png $out/share/pixmaps/${pname}.png
+    install -D README $out/share/doc/johnny/README
+    install -D LICENSE $out/share/licenses/johnny/LICENSE
+    install -D resources/icons/johnny_128.png $out/share/pixmaps/johnny.png
     runHook postInstall
   '';
 
@@ -46,8 +46,8 @@ stdenv.mkDerivation rec {
       name = "Johnny";
       desktopName = "Johnny";
       comment = "A GUI for John the Ripper";
-      icon = pname;
-      exec = pname;
+      icon = "johnny";
+      exec = "johnny";
       terminal = false;
       categories = [
         "Application"
diff --git a/pkgs/by-name/la/lasem/package.nix b/pkgs/by-name/la/lasem/package.nix
index f7482e5dec81..17eec751b730 100644
--- a/pkgs/by-name/la/lasem/package.nix
+++ b/pkgs/by-name/la/lasem/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/lasem/${lib.versions.majorMinor version}/lasem-${version}.tar.xz";
     sha256 = "0fds3fsx84ylsfvf55zp65y8xqjj5n8gbhcsk02vqglivk7izw4v";
   };
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "lasem";
       versionPolicy = "odd-unstable";
     };
   };
diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index a96c1b76024c..45d0569508ad 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -27,10 +27,10 @@ python3Packages.buildPythonApplication rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = "${pname} %U";
+      name = "pyfa";
+      exec = "pyfa %U";
       icon = "pyfa";
-      desktopName = pname;
+      desktopName = "pyfa";
       genericName = "Python fitting assistant for Eve Online";
       categories = [ "Game" ];
     })
@@ -76,7 +76,7 @@ python3Packages.buildPythonApplication rec {
     cat > setup.py <<EOF
       from setuptools import setup
       setup(
-        name = "${pname}",
+        name = "pyfa",
         version = "${version}",
         scripts = ["pyfa.py"],
         packages = setuptools.find_packages(),
@@ -115,7 +115,7 @@ python3Packages.buildPythonApplication rec {
 
     cp -r dist/pyfa $out/share/
     cp imgs/gui/pyfa64.png $out/share/pixmaps/pyfa.png
-    cp imgs/gui/pyfa64.png $out/share/icons/hicolor/64x64/apps/${pname}.png
+    cp imgs/gui/pyfa64.png $out/share/icons/hicolor/64x64/apps/pyfa.png
     ln -sf $out/share/pyfa/pyfa $out/bin/pyfa
 
     runHook postInstall
diff --git a/pkgs/by-name/ra/rambox/package.nix b/pkgs/by-name/ra/rambox/package.nix
index c7be7bc13afa..1e5631700bcd 100644
--- a/pkgs/by-name/ra/rambox/package.nix
+++ b/pkgs/by-name/ra/rambox/package.nix
@@ -5,7 +5,7 @@
   makeDesktopItem,
 }:
 
-let
+appimageTools.wrapType2 rec {
   pname = "rambox";
   version = "2.5.2";
 
@@ -14,26 +14,21 @@ let
     hash = "sha256-sx/XLrsDIt2cF4xv/J5i1ZTMf7eHsccBjPEMJ/WISmg=";
   };
 
-  desktopItem = (
-    makeDesktopItem {
-      desktopName = "Rambox";
-      name = pname;
-      exec = "rambox";
-      icon = pname;
-      categories = [ "Network" ];
-    }
-  );
+  desktopItem = makeDesktopItem {
+    desktopName = "Rambox";
+    name = "rambox";
+    exec = "rambox";
+    icon = "rambox";
+    categories = [ "Network" ];
+  };
 
   appimageContents = appimageTools.extract {
     inherit pname version src;
   };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
-    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/256x256/apps/rambox*.png $out/share/icons/hicolor/256x256/apps/${pname}.png
+    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/256x256/apps/rambox*.png $out/share/icons/hicolor/256x256/apps/rambox.png
     install -Dm644 ${desktopItem}/share/applications/* $out/share/applications
   '';
 
diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index a21c8674ab76..8f9b58282c63 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -20,10 +20,9 @@
 let
   inherit (lib) optional;
 
-  pname = "raylib";
 in
 
-lib.checkListOfEnum "${pname}: platform"
+lib.checkListOfEnum "raylib: platform"
   [
     "Desktop"
     "Web"
@@ -36,7 +35,7 @@ lib.checkListOfEnum "${pname}: platform"
     stdenv.mkDerivation (finalAttrs: {
       __structuredAttrs = true;
 
-      inherit pname;
+      pname = "raylib";
       version = "5.5";
 
       src = fetchFromGitHub {
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 443fb3d51ab5..b2a8d33a9bab 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -36,15 +36,12 @@
   # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
   soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
 }:
-let
-  version = "0.36.1";
-  pname = "space-station-14-launcher";
-in
 buildDotnetModule rec {
-  inherit pname;
+  pname = "space-station-14-launcher";
+  version = "0.36.1";
 
   # Workaround to prevent buildDotnetModule from overriding assembly versions.
-  name = "${pname}-${version}";
+  name = "space-station-14-launcher-${version}";
 
   # A bit redundant but I don't trust this package to be maintained by anyone else.
   src = fetchFromGitHub {
@@ -114,9 +111,9 @@ buildDotnetModule rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
+      name = "space-station-14-launcher";
       exec = meta.mainProgram;
-      icon = pname;
+      icon = "space-station-14-launcher";
       desktopName = "Space Station 14 Launcher";
       comment = meta.description;
       categories = [ "Game" ];
diff --git a/pkgs/by-name/vi/vimix-gtk-themes/package.nix b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
index 5e1de05e5672..a26020a691cd 100644
--- a/pkgs/by-name/vi/vimix-gtk-themes/package.nix
+++ b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
@@ -14,11 +14,7 @@
   tweaks ? [ ],
 }:
 
-let
-  pname = "vimix-gtk-themes";
-
-in
-lib.checkListOfEnum "${pname}: theme variants"
+lib.checkListOfEnum "vimix-gtk-themes: theme variants"
   [
     "doder"
     "beryl"
@@ -30,21 +26,21 @@ lib.checkListOfEnum "${pname}: theme variants"
   ]
   themeVariants
   lib.checkListOfEnum
-  "${pname}: color variants"
+  "vimix-gtk-themes: color variants"
   [ "standard" "light" "dark" ]
   colorVariants
   lib.checkListOfEnum
-  "${pname}: size variants"
+  "vimix-gtk-themes: size variants"
   [ "standard" "compact" "all" ]
   sizeVariants
   lib.checkListOfEnum
-  "${pname}: tweaks"
+  "vimix-gtk-themes: tweaks"
   [ "flat" "grey" "mix" "translucent" ]
   tweaks
 
   stdenvNoCC.mkDerivation
   rec {
-    inherit pname;
+    pname = "vimix-gtk-themes";
     version = "2025-06-20";
 
     src = fetchFromGitHub {
diff --git a/pkgs/by-name/vi/vimix-icon-theme/package.nix b/pkgs/by-name/vi/vimix-icon-theme/package.nix
index f9c293c953d2..d7a6679ae3aa 100644
--- a/pkgs/by-name/vi/vimix-icon-theme/package.nix
+++ b/pkgs/by-name/vi/vimix-icon-theme/package.nix
@@ -9,11 +9,7 @@
   colorVariants ? [ ], # default: all
 }:
 
-let
-  pname = "vimix-icon-theme";
-
-in
-lib.checkListOfEnum "${pname}: color variants"
+lib.checkListOfEnum "vimix-icon-theme: color variants"
   [
     "standard"
     "Amethyst"
@@ -28,7 +24,7 @@ lib.checkListOfEnum "${pname}: color variants"
 
   stdenvNoCC.mkDerivation
   rec {
-    inherit pname;
+    pname = "vimix-icon-theme";
     version = "2025.02.10";
 
     src = fetchFromGitHub {
