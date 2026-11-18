From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsender: use finalAttrs
Date: Wed, 18 Nov 2026 21:09:27 +0000
Message-ID: <590073.patch.072771caf603@nixpkgs.nixlore.dev>
In-Reply-To: <590073@nixpkgs.nixlore.dev>
References: <590073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590073/commits/072771caf603c68b81b6364fb727a63bf42a4f65
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsender/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gs/gsender/package.nix b/pkgs/by-name/gs/gsender/package.nix
index 180d7f92d393..833a221124cb 100644
--- a/pkgs/by-name/gs/gsender/package.nix
+++ b/pkgs/by-name/gs/gsender/package.nix
@@ -4,38 +4,32 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   version = "1.6.4";
   pname = "gsender";
 
   src = fetchurl {
-    url = "https://github.com/Sienci-Labs/gsender/releases/download/v${version}/gSender-${version}-Linux-Intel-64Bit.AppImage";
+    url = "https://github.com/Sienci-Labs/gsender/releases/download/v${finalAttrs.version}/gSender-${finalAttrs.version}-Linux-Intel-64Bit.AppImage";
     hash = "sha256-N8jAy5+2UPC7trtUF7kVztDA3aiFyHEAcyfcCobIRe4=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/gsender.desktop -t $out/share/applications/
-    install -Dm444 ${appimageContents}/gsender.png -t $out/share/icons/hicolor/512x512/apps/
+    install -Dm444 ${finalAttrs.contents}/gsender.desktop -t $out/share/applications/
+    install -Dm444 ${finalAttrs.contents}/gsender.png -t $out/share/icons/hicolor/512x512/apps/
 
     substituteInPlace $out/share/applications/gsender.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
+      --replace-fail 'Exec=AppRun' 'Exec=gsender'
   '';
 
   meta = {
     description = "G-code sender for grbl and grblHAL-based CNCs";
     homepage = "https://sienci.com/gsender/";
     downloadPage = "https://resources.sienci.com/view/gs-installation/";
-    changelog = "https://github.com/Sienci-Labs/gsender/releases/tag/v${version}";
+    changelog = "https://github.com/Sienci-Labs/gsender/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ FlorisMenninga ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "gsender";
   };
-}
+})
