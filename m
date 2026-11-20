From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsify: use finalAttrs
Date: Fri, 20 Nov 2026 21:23:10 +0000
Message-ID: <591009.patch.9643c4da2ca1@nixpkgs.nixlore.dev>
In-Reply-To: <591009@nixpkgs.nixlore.dev>
References: <591009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591009/commits/9643c4da2ca18ef0ee57fa55d2db066cb17f4a13
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parsify/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pa/parsify/package.nix b/pkgs/by-name/pa/parsify/package.nix
index 7542c98a6699..5a9feca64cd9 100644
--- a/pkgs/by-name/pa/parsify/package.nix
+++ b/pkgs/by-name/pa/parsify/package.nix
@@ -4,27 +4,23 @@
   fetchurl,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "parsify";
   version = "2.0.1";
 
   src = fetchurl {
-    url = "https://github.com/parsify-dev/desktop/releases/download/v${version}/Parsify-${version}-linux-x86_64.AppImage";
+    url = "https://github.com/parsify-dev/desktop/releases/download/v${finalAttrs.version}/Parsify-${finalAttrs.version}-linux-x86_64.AppImage";
     hash = "sha256-ltWqRW+cBvuUJzhya62WsBY5zqIua9xhilxfd9gr24A=";
   };
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -m 444 -D ${contents}/@parsifydesktop.desktop -t $out/share/applications
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/@parsifydesktop.desktop -t $out/share/applications
 
-      substituteInPlace $out/share/applications/@parsifydesktop.desktop \
-        --replace "Exec=AppRun" "Exec=${pname}"
+    substituteInPlace $out/share/applications/@parsifydesktop.desktop \
+      --replace "Exec=AppRun" "Exec=parsify"
 
-      cp -r ${contents}/usr/share/* $out/share
-    '';
+    cp -r ${finalAttrs.contents}/usr/share/* $out/share
+  '';
 
   meta = {
     description = "Next generation notepad-based calculator, built with extendibility and privacy in mind";
@@ -34,4 +30,4 @@ appimageTools.wrapType2 rec {
     platforms = lib.platforms.linux;
     mainProgram = "parsify";
   };
-}
+})
