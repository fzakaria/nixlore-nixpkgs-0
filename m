From: "Ricardo Campos" <ricardopaivacampos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vesta-viewer: use makeWrapper instead of symlinks for GSettings on KDE
Date: Sat, 18 Apr 2026 23:55:42 +0000
Message-ID: <511270.patch.e9feb05aafb3@nixpkgs.nixlore.dev>
In-Reply-To: <511270@nixpkgs.nixlore.dev>
References: <511270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270/commits/e9feb05aafb373a2fa392e4d2f7f99a9d2d3760c
X-GitHub-Login: layzyoldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesta-viewer/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
index ddc228aecf83..ba26315b11fe 100644
--- a/pkgs/by-name/ve/vesta-viewer/package.nix
+++ b/pkgs/by-name/ve/vesta-viewer/package.nix
@@ -7,6 +7,7 @@
   copyDesktopItems,
   autoPatchelfHook,
   wrapGAppsHook3,
+  makeWrapper,
   _7zz,
   glib,
   gsettings-desktop-schemas,
@@ -45,6 +46,7 @@ let
       copyDesktopItems
       autoPatchelfHook
       wrapGAppsHook3
+      makeWrapper
     ];
     buildInputs = [
       glib
@@ -59,6 +61,9 @@ let
       libxtst
     ];
 
+    # Prevent wrapGAppsHook3 from auto-wrapping binaries.
+    dontWrapGApps = true;
+
     src = fetchzip {
       url = "https://jp-minerals.org/vesta/archives/${version}/VESTA-gtk3.tar.bz2";
       hash = "sha256-Dm4exMUgNZ6Sh8dVhsvLZGS38UXxe9t+9s3ttBQajGg=";
@@ -71,16 +76,7 @@ let
       cp -r * $out/lib/VESTA
 
       mkdir -p $out/bin
-      ln -s $out/lib/VESTA/VESTA{,-core,-gui} -t $out/bin
-
-      # VESTA resolves resources (img/, *.ini, *.dat) relative to argv[0].
-      # wrapProgram replaces the binary with a wrapper script, changing argv[0].
-      # Symlinking data files into $out/bin/ ensures they are found correctly.
-      for f in $out/lib/VESTA/*.ini $out/lib/VESTA/*.dat $out/lib/VESTA/asfdc; do
-        ln -s $f $out/bin/$(basename $f)
-      done
-
-      ln -s $out/lib/VESTA/img $out/bin/img
+      ln -s $out/lib/VESTA/VESTA{-core,-gui} -t $out/bin
 
       mkdir -p $out/share/icons/hicolor/{128x128,256x256}/apps
       ln -s $out/lib/VESTA/img/logo.png $out/share/icons/hicolor/128x128/apps/VESTA.png
@@ -89,6 +85,11 @@ let
       runHook postInstall
     '';
 
+    # Wrap GSettings/XDG_DATA_DIRS into a single wrapper.
+    postFixup = ''
+      makeWrapper $out/lib/VESTA/VESTA $out/bin/VESTA "''${gappsWrapperArgs[@]}"
+    '';
+
     desktopItems = [
       (makeDesktopItem {
         name = "vesta";
@@ -130,7 +131,7 @@ stdenvNoCC.mkDerivation (
   {
     inherit pname version meta;
     # I could've written an update script here,
-    # but I didn't bother because the stable version hasn't been updated foryears.
+    # but I didn't bother because the stable version hasn't been updated for years.
   }
   // {
     "x86_64-linux" = linuxArgs;
