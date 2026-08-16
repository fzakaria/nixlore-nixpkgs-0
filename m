From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] cables: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:21 +0000
Message-ID: <553377.patch.eeb87a972072@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/eeb87a9720720c7f4a0fc129b15a567d168f7f90
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cables/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
index ea241c78ca5a..c11018162fa1 100644
--- a/pkgs/by-name/ca/cables/package.nix
+++ b/pkgs/by-name/ca/cables/package.nix
@@ -5,29 +5,19 @@
   stdenv,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "cables";
   version = "0.10.6";
 
   src = fetchurl {
-    url = "https://github.com/cables-gl/cables_electron/releases/download/v${version}/cables-${version}-linux-x64.AppImage";
+    url = "https://github.com/cables-gl/cables_electron/releases/download/v${finalAttrs.version}/cables-${finalAttrs.version}-linux-x64.AppImage";
     sha256 = "sha256-Pk6rtWzIWzAlp5WwI7cKAjAlhjqLZJUO+39v44ZD93k=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-    postExtract = ''
-      substituteInPlace $out/cables-${version}.desktop --replace 'Exec=AppRun' 'Exec=cables'
-    '';
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/cables-${version}.desktop $out/share/applications/cables.desktop
-    install -m 444 -D ${appimageContents}/cables-${version}.png $out/share/icons/hicolor/512x512/apps/cables.png
+    install -m 444 -D ${finalAttrs.contents}/cables-${finalAttrs.version}.desktop $out/share/applications/cables.desktop
+    install -m 444 -D ${finalAttrs.contents}/cables-${finalAttrs.version}.png $out/share/icons/hicolor/512x512/apps/cables.png
+      substituteInPlace $out/share/applications/cables.desktop --replace-fail 'Exec=AppRun' 'Exec=cables'
   '';
 
   meta = {
@@ -40,4 +30,4 @@ appimageTools.wrapType2 {
     broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
     mainProgram = "cables";
   };
-}
+})
