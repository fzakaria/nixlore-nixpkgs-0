From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: use finalAttrs
Date: Fri, 20 Nov 2026 21:55:38 +0000
Message-ID: <591024.patch.70e02c9a845b@nixpkgs.nixlore.dev>
In-Reply-To: <591024@nixpkgs.nixlore.dev>
References: <591024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591024/commits/70e02c9a845b95d2b1204a84609d77489bfb810d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 9ad1291430a5..fa55d24c0261 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -37,10 +37,6 @@ let
     updateScript = ./update.sh;
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
   meta = {
     description = "Fully open source & end-to-end encrypted note taking alternative to Evernote";
     longDescription = ''
@@ -60,7 +56,7 @@ let
     mainProgram = "notesnook";
   };
 
-  linux = appimageTools.wrapType2 rec {
+  linux = appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
@@ -78,12 +74,12 @@ let
     extraInstallCommands = ''
       wrapProgram $out/bin/notesnook \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
-      install -Dm444 ${appimageContents}/notesnook.desktop -t $out/share/applications
-      install -Dm444 ${appimageContents}/notesnook.png -t $out/share/icons
+      install -Dm444 ${finalAttrs.contents}/notesnook.desktop -t $out/share/applications
+      install -Dm444 ${finalAttrs.contents}/notesnook.png -t $out/share/icons
       substituteInPlace $out/share/applications/notesnook.desktop \
-        --replace-fail 'Exec=AppRun %U' 'Exec=${pname}'
+        --replace-fail 'Exec=AppRun %U' 'Exec=notesnook'
     '';
-  };
+  });
 
   darwin = stdenv.mkDerivation {
     inherit
