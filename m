From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trucky: use finalAttrs
Date: Thu, 19 Nov 2026 20:51:52 +0000
Message-ID: <590592.patch.207368185868@nixpkgs.nixlore.dev>
In-Reply-To: <590592@nixpkgs.nixlore.dev>
References: <590592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590592/commits/2073681858680dfb7e920372bc7400dc250fe39b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trucky/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tr/trucky/package.nix b/pkgs/by-name/tr/trucky/package.nix
index bbad341ba646..b604ccf3d4a5 100644
--- a/pkgs/by-name/tr/trucky/package.nix
+++ b/pkgs/by-name/tr/trucky/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "trucky";
   version = "3.8.2";
 
@@ -13,19 +13,14 @@ let
     hash = "sha256-8F6tIyooqzjgH2+qHsaoFwJkFzzW07fjqK9znDW/AyA=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
   extraBwrapArgs = [ "--setenv QT_QPA_PLATFORM xcb" ];
 
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/trucky-electron.desktop $out/share/applications/trucky-electron.desktop
+    install -Dm444 ${finalAttrs.contents}/trucky-electron.desktop $out/share/applications/trucky-electron.desktop
     substituteInPlace $out/share/applications/trucky-electron.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=trucky'
 
-    install -Dm444 ${appimageContents}/trucky-electron.png $out/share/icons/hicolor/48x48/apps/trucky-electron.png
+    install -Dm444 ${finalAttrs.contents}/trucky-electron.png $out/share/icons/hicolor/48x48/apps/trucky-electron.png
   '';
 
   meta = {
@@ -36,4 +31,4 @@ appimageTools.wrapType2 rec {
     maintainers = [ lib.maintainers.liamthexpl0rer ];
     platforms = lib.platforms.all;
   };
-}
+})
