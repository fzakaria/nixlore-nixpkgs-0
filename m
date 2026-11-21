From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kirimoto: use finalAttrs
Date: Sat, 21 Nov 2026 13:58:22 +0000
Message-ID: <591330.patch.b813f43d0491@nixpkgs.nixlore.dev>
In-Reply-To: <591330@nixpkgs.nixlore.dev>
References: <591330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591330/commits/b813f43d04913009a2a713273d85092ab8384075
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirimoto/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ki/kirimoto/package.nix b/pkgs/by-name/ki/kirimoto/package.nix
index 650caeebcb30..2874365a0aa2 100644
--- a/pkgs/by-name/ki/kirimoto/package.nix
+++ b/pkgs/by-name/ki/kirimoto/package.nix
@@ -4,27 +4,21 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   version = "4.7.3";
   pname = "kirimoto";
 
   src = fetchurl {
-    url = "https://github.com/GridSpace/grid-apps/releases/download/${version}/KiriMoto-linux-x86_64.AppImage";
+    url = "https://github.com/GridSpace/grid-apps/releases/download/${finalAttrs.version}/KiriMoto-linux-x86_64.AppImage";
     hash = "sha256-XPF9JbBM2Hoxyed+2tYyb4FU6/a8bCoKnyTuTG7/iXE=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/grid-apps.desktop -t $out/share/applications/
-    install -Dm444 ${appimageContents}/grid-apps.png -t $out/share/icons/hicolor/512x512/apps/
+    install -Dm444 ${finalAttrs.contents}/grid-apps.desktop -t $out/share/applications/
+    install -Dm444 ${finalAttrs.contents}/grid-apps.png -t $out/share/icons/hicolor/512x512/apps/
 
     substituteInPlace $out/share/applications/grid-apps.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram} --no-sandbox --ozone-platform=x11 --disable-gpu-sandbox --in-process-gpu'
+      --replace-fail 'Exec=AppRun' 'Exec=kirimoto --no-sandbox --ozone-platform=x11 --disable-gpu-sandbox --in-process-gpu'
   '';
 
   meta = {
@@ -38,4 +32,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "kirimoto";
   };
-}
+})
