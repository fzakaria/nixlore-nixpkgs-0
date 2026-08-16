From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] bootstrap-studio: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:18 +0000
Message-ID: <553377.patch.2c5d5417542e@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/2c5d5417542ecc07370f42627260bebebff7f921
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootstrap-studio/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bo/bootstrap-studio/package.nix b/pkgs/by-name/bo/bootstrap-studio/package.nix
index 1309ec81b352..dbc184491639 100644
--- a/pkgs/by-name/bo/bootstrap-studio/package.nix
+++ b/pkgs/by-name/bo/bootstrap-studio/package.nix
@@ -4,25 +4,22 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "bootstrap-studio";
   version = "8.0.1";
+
   src = fetchurl {
-    url = "https://releases.bootstrapstudio.io/${version}/Bootstrap%20Studio.AppImage";
+    url = "https://releases.bootstrapstudio.io/${finalAttrs.version}/Bootstrap%20Studio.AppImage";
     sha256 = "sha256-uVeD6g3A9ITKkBp3AxTPUM3nyhCbW79gPVTU7bIDmhs=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/bstudio.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/bstudio.desktop -t $out/share/applications
 
     substituteInPlace $out/share/applications/bstudio.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=bootstrap-studio'
 
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/bstudio.png \
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/0x0/apps/bstudio.png \
       $out/share/icons/hicolor/512x512/apps/bstudio.png
   '';
 
@@ -33,4 +30,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
