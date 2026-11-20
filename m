From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox: use finalAttrs
Date: Fri, 20 Nov 2026 21:16:51 +0000
Message-ID: <591001.patch.95579ef4828d@nixpkgs.nixlore.dev>
In-Reply-To: <591001@nixpkgs.nixlore.dev>
References: <591001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591001/commits/95579ef4828ddd1be0e2ae4f095a7efffd63cada
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rambox/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ra/rambox/package.nix b/pkgs/by-name/ra/rambox/package.nix
index a4f54add4e06..f68b29ff38de 100644
--- a/pkgs/by-name/ra/rambox/package.nix
+++ b/pkgs/by-name/ra/rambox/package.nix
@@ -5,12 +5,12 @@
   makeDesktopItem,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "rambox";
   version = "3.2.0";
 
   src = fetchurl {
-    url = "https://github.com/ramboxapp/download/releases/download/v${version}/Rambox-${version}-linux-x64.AppImage";
+    url = "https://github.com/ramboxapp/download/releases/download/v${finalAttrs.version}/Rambox-${finalAttrs.version}-linux-x64.AppImage";
     hash = "sha256-v+zf28sn2LlEs33ZQBsNgvIO6aTcM6EJJVwrcJoArwE=";
   };
 
@@ -22,14 +22,10 @@ appimageTools.wrapType2 rec {
     categories = [ "Network" ];
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
   extraInstallCommands = ''
     mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
-    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/256x256/apps/rambox*.png $out/share/icons/hicolor/256x256/apps/rambox.png
-    install -Dm644 ${desktopItem}/share/applications/* $out/share/applications
+    install -Dm644 ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/apps/rambox*.png $out/share/icons/hicolor/256x256/apps/rambox.png
+    install -Dm644 ${finalAttrs.desktopItem}/share/applications/* $out/share/applications
   '';
 
   extraPkgs = pkgs: [ pkgs.procps ];
@@ -42,4 +38,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
