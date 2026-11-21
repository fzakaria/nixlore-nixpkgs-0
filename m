From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskreen: use finalAttrs
Date: Sat, 21 Nov 2026 14:13:08 +0000
Message-ID: <591336.patch.4faca5aa12d2@nixpkgs.nixlore.dev>
In-Reply-To: <591336@nixpkgs.nixlore.dev>
References: <591336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591336/commits/4faca5aa12d2b759274417eaeab682c96846098a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskreen/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
index ff76914a8f86..5f922c9c45a6 100644
--- a/pkgs/by-name/de/deskreen/package.nix
+++ b/pkgs/by-name/de/deskreen/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   appimageTools,
 }:
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "deskreen";
   version = "3.2.16";
 
@@ -23,20 +23,16 @@ appimageTools.wrapType2 rec {
       inherit (stdenvNoCC.hostPlatform) system;
     in
     fetchurl {
-      url = "https://github.com/pavlobu/deskreen/releases/download/v${version}/deskreen-ce-${version}-${sources.${system}.arch}.AppImage";
+      url = "https://github.com/pavlobu/deskreen/releases/download/v${finalAttrs.version}/deskreen-ce-${finalAttrs.version}-${sources.${system}.arch}.AppImage";
       inherit (sources.${system}) hash;
     };
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -m 444 -D ${contents}/deskreen-ce.desktop $out/share/applications/deskreen-ce.desktop
-      install -m 444 -D ${contents}/usr/share/icons/hicolor/256x256/apps/deskreen-ce.png \
-        $out/share/icons/hicolor/512x512/apps/deskreen-ce.png
-      substituteInPlace $out/share/applications/deskreen-ce.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=deskreen'
-    '';
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/deskreen-ce.desktop $out/share/applications/deskreen-ce.desktop
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/apps/deskreen-ce.png \
+      $out/share/icons/hicolor/512x512/apps/deskreen-ce.png
+    substituteInPlace $out/share/applications/deskreen-ce.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=deskreen'
+  '';
 
   meta = {
     description = "Turn any device into a secondary screen for your computer";
@@ -51,4 +47,4 @@ appimageTools.wrapType2 rec {
       "aarch64-linux"
     ];
   };
-}
+})
