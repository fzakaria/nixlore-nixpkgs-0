From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] altus: use finalAttrs pattern in appimageTools.wrapType2
Date: Sun, 16 Aug 2026 16:56:05 +0000
Message-ID: <553377.patch.65b21638d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/65b21638d6aa6103a0bf072bc85ed903d5f77495
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altus/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index 9736ca9dbba7..16cb6345f523 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -5,28 +5,21 @@
   makeWrapper,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
   version = "5.8.1";
 
   src = fetchurl {
-    name = "altus-${version}.AppImage";
-    url = "https://github.com/amanharwara/altus/releases/download/${version}/Altus-${version}.AppImage";
+    name = "altus-${finalAttrs.version}.AppImage";
+    url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
     hash = "sha256-FSyXs9thTQ5T5bvCfg/+QXBZMIOyoijAw0dUsvLRGH8=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -Dm 644 ${appimageContents}/Altus.desktop -t $out/share/applications
-    install -Dm 644 ${appimageContents}/Altus.png -t $out/share/icons/hicolor/256x256/apps
+    install -Dm 644 ${finalAttrs.contents}/Altus.desktop -t $out/share/applications
+    install -Dm 644 ${finalAttrs.contents}/Altus.png -t $out/share/icons/hicolor/256x256/apps
     substituteInPlace $out/share/applications/Altus.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=altus'
     wrapProgram "$out/bin/altus" \
@@ -36,9 +29,9 @@ appimageTools.wrapType2 {
   meta = {
     description = "Client for WhatsApp Web with themes, notifications and multiple accounts support";
     homepage = "https://github.com/amanharwara/altus";
-    changelog = "https://github.com/amanharwara/altus/releases/tag/v${version}";
+    changelog = "https://github.com/amanharwara/altus/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ johnrtitor ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
