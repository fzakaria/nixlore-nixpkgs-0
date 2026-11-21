From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-nyanpasu: use finalAttrs
Date: Sat, 21 Nov 2026 14:19:01 +0000
Message-ID: <591338.patch.01e1acc03066@nixpkgs.nixlore.dev>
In-Reply-To: <591338@nixpkgs.nixlore.dev>
References: <591338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591338/commits/01e1acc030660fda58f6f48c8c627e9c0851eac7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-nyanpasu/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
index 4b460677d4b5..48ab66593e0d 100644
--- a/pkgs/by-name/cl/clash-nyanpasu/package.nix
+++ b/pkgs/by-name/cl/clash-nyanpasu/package.nix
@@ -4,23 +4,19 @@
   fetchurl,
   nix-update-script,
 }:
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "clash-nyanpasu";
   version = "1.6.1";
 
   src = fetchurl {
-    url = "https://github.com/LibNyanpasu/clash-nyanpasu/releases/download/v${version}/clash-nyanpasu_${version}_amd64.AppImage";
+    url = "https://github.com/LibNyanpasu/clash-nyanpasu/releases/download/v${finalAttrs.version}/clash-nyanpasu_${finalAttrs.version}_amd64.AppImage";
     hash = "sha256-buxhsO/X4orChaMYA2JgceeybWRlryPqY1PlF+9KoNI=";
   };
 
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -Dm444 ${appimageContents}/clash-nyanpasu.desktop -t $out/share/applications
-      cp -r ${appimageContents}/usr/share/icons $out/share
-    '';
+  extraInstallCommands = ''
+    install -Dm444 ${finalAttrs.contents}/clash-nyanpasu.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+  '';
 
   passthru.updateScript = nix-update-script { };
 
@@ -33,4 +29,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
