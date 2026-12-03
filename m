From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gdlauncher-carbon: make updatable by nixpkgs-update
Date: Thu, 03 Dec 2026 19:00:29 +0000
Message-ID: <597169.patch.278412a852d2@nixpkgs.nixlore.dev>
In-Reply-To: <597169@nixpkgs.nixlore.dev>
References: <597169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597169/commits/278412a852d22950f4c9b345705b8e5cca083446
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gd/gdlauncher-carbon/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index 941875d3abd7..501922e6cce4 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -36,14 +36,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gdlauncher-carbon";
   version = "2.0.24";
 
-  src = appimageTools.extract {
-    inherit (finalAttrs) pname version;
-    src = fetchurl {
-      url = "https://cdn-raw.gdl.gg/launcher/GDLauncher__${finalAttrs.version}__linux__x64.AppImage";
-      hash = "sha256-d5ZvWSLA/7mY0540TDLMW9qmEFA5xC6Zd83IWakOmGo=";
-    };
+  src = fetchurl {
+    url = "https://cdn-raw.gdl.gg/launcher/GDLauncher__${finalAttrs.version}__linux__x64.AppImage";
+    hash = "sha256-d5ZvWSLA/7mY0540TDLMW9qmEFA5xC6Zd83IWakOmGo=";
   };
 
+  appimageContents = appimageTools.extract { inherit (finalAttrs) pname version src; };
+
+  dontUnpack = true;
+
   nativeBuildInputs = [
     graphicsmagick
     makeWrapper
@@ -62,11 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/gdlauncher-carbon/resources
-    cp -r $src/resources/{binaries,app.asar} $out/share/gdlauncher-carbon/resources/
+    cp -r ${finalAttrs.appimageContents}/resources/{binaries,app.asar} $out/share/gdlauncher-carbon/resources/
 
     # The provided icon is a bit large for some systems, so make smaller ones
     for size in 48 96 128 256 512; do
-      gm convert $src/@gddesktop.png -resize ''${size}x''${size} icon_$size.png
+      gm convert ${finalAttrs.appimageContents}/@gddesktop.png -resize ''${size}x''${size} icon_$size.png
       install -D icon_$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/gdlauncher-carbon.png
     done
 
