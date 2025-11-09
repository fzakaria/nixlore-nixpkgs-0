From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] zandronum: add desktop file
Date: Sun, 09 Nov 2025 07:53:45 +0000
Message-ID: <459995.patch.e86da036262b@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/e86da036262bf3656409f1ca8b036e8a77f7e9fb
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zandronum/package.nix | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
index eaeddab5c79a..7cf331bc8468 100644
--- a/pkgs/by-name/za/zandronum/package.nix
+++ b/pkgs/by-name/za/zandronum/package.nix
@@ -20,6 +20,9 @@
   gtk2,
   python3,
   game-music-emu,
+  copyDesktopItems,
+  makeDesktopItem,
+  imagemagick,
   serverOnly ? false,
 }:
 
@@ -72,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     makeWrapper
     python3
+    copyDesktopItems
+    imagemagick
   ];
 
   preConfigure = ''
@@ -93,8 +98,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "zandronum";
+      desktopName = "Zandronum";
+      exec = "zandronum";
+      icon = "zandronum";
+      mimeTypes = [ "application/x-doom-wad" ];
+      categories = [ "Game" ];
+      comment = finalAttrs.meta.description;
+    })
+  ];
+
   # Won't work well without C or en_US. Setting LANG might not be enough if the user is making use of LC_* so wrap with LC_ALL instead
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/lib/zandronum
     cp zandronum${suffix} \
@@ -104,6 +123,16 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper $out/lib/zandronum/zandronum${suffix} $out/bin/zandronum${suffix}
     wrapProgram $out/bin/zandronum${suffix} \
       --set LC_ALL="C"
+
+    # Upstream only provides an icon file for Windows.
+    # This converts the .ico file to PNGs, which are used by the desktop file.
+    for size in 16 24 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      magick $src/src/win32/zandronum.ico -background none -resize "$size"x"$size" -flatten \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/zandronum.png
+    done;
+
+    runHook postInstall
   '';
 
   postFixup = lib.optionalString (!serverOnly) ''
