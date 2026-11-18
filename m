From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notable: switch to finalAttrs
Date: Wed, 18 Nov 2026 22:27:12 +0000
Message-ID: <590124.patch.fff3c518c363@nixpkgs.nixlore.dev>
In-Reply-To: <590124@nixpkgs.nixlore.dev>
References: <590124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590124/commits/fff3c518c3636d611654c8f96fdc516baaa5a445
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notable/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/no/notable/package.nix b/pkgs/by-name/no/notable/package.nix
index cc51bd55e874..865d38827f08 100644
--- a/pkgs/by-name/no/notable/package.nix
+++ b/pkgs/by-name/no/notable/package.nix
@@ -5,23 +5,15 @@
   lib,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
+
   pname = "notable";
   version = "1.8.4";
-  sha256 = "0rvz8zwsi62kiq89pv8n2wh9h5yb030kvdr1vf65xwqkhqcrzrby";
 
   src = fetchurl {
-    url = "https://github.com/notable/notable/releases/download/v${version}/Notable-${version}.AppImage";
-    inherit sha256;
-  };
-
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
+    url = "https://github.com/notable/notable/releases/download/v${finalAttrs.version}/Notable-${finalAttrs.version}.AppImage";
+    sha256 = "0rvz8zwsi62kiq89pv8n2wh9h5yb030kvdr1vf65xwqkhqcrzrby";
   };
-in
-appimageTools.wrapType2 {
-
-  inherit pname version src;
 
   profile = ''
     export LC_ALL=C.UTF-8
@@ -35,12 +27,12 @@ appimageTools.wrapType2 {
   ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/notable.desktop $out/share/applications/notable.desktop
+    install -m 444 -D ${finalAttrs.contents}/notable.desktop $out/share/applications/notable.desktop
     for size in 16 32 48 64 128 256 512; do
-      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/''${size}x''${size}/apps/notable.png \
+      install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/''${size}x''${size}/apps/notable.png \
         $out/share/icons/hicolor/''${size}x''${size}/apps/notable.png
     done
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/notable.png \
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/1024x1024/apps/notable.png \
       $out/share/icons/notable.png
     substituteInPlace $out/share/applications/notable.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=notable'
@@ -55,4 +47,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
   };
-}
+})
