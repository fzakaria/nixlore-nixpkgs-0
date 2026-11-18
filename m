From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lens: switch to finalAttrs, hardcode ${pname}
Date: Wed, 18 Nov 2026 21:55:23 +0000
Message-ID: <590093.patch.75d1de172ed6@nixpkgs.nixlore.dev>
In-Reply-To: <590093@nixpkgs.nixlore.dev>
References: <590093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590093/commits/75d1de172ed60478815b7cac7b31360edc99eec7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/linux.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/le/lens/linux.nix b/pkgs/by-name/le/lens/linux.nix
index 63f7b56011b7..2ec346bbccbd 100644
--- a/pkgs/by-name/le/lens/linux.nix
+++ b/pkgs/by-name/le/lens/linux.nix
@@ -7,14 +7,8 @@
   appimageTools,
   makeWrapper,
 }:
-let
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
 
-in
-
-appimageTools.wrapType2 {
+appimageTools.wrapType2 (finalAttrs: {
   inherit
     pname
     version
@@ -27,14 +21,14 @@ appimageTools.wrapType2 {
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    wrapProgram $out/bin/${pname} \
+    wrapProgram $out/bin/lens-desktop \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png \
-       $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${finalAttrs.contents}/lens-desktop.desktop $out/share/applications/lens-desktop.desktop
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/lens-desktop.png \
+       $out/share/icons/hicolor/512x512/apps/lens-desktop.png
+    substituteInPlace $out/share/applications/lens-desktop.desktop \
+      --replace 'Exec=AppRun' 'Exec=lens-desktop'
   '';
 
   extraPkgs = pkgs: [ pkgs.nss_latest ];
-}
+})
