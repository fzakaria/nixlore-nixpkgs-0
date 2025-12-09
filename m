From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocketchat-desktop: avoid substituting pname/meta.mainProgram
Date: Tue, 09 Dec 2025 21:01:46 +0000
Message-ID: <469399.patch.25f82719d3a0@nixpkgs.nixlore.dev>
In-Reply-To: <469399@nixpkgs.nixlore.dev>
References: <469399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469399/commits/25f82719d3a00cac103ff903ea1b15ba014d52da
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this for pname is an anti pattern and meta.mainProgram could be done with finalAttrs, but lets keep things simple.
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 84a9e0ce88fb..a0706d5aeba2 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -102,12 +102,12 @@ stdenv.mkDerivation rec {
         "Network"
         "InstantMessaging"
       ];
-      name = pname;
+      name = "rocketchat-desktop";
       desktopName = "Rocket.Chat";
       genericName = "Rocket.Chat";
       comment = "Official Desktop Client for Rocket.Chat";
-      icon = pname;
-      exec = meta.mainProgram;
+      icon = "rocketchat-desktop";
+      exec = "rocketchat-desktop";
       terminal = false;
       startupWMClass = "Rocket.Chat";
       mimeTypes = [ "x-scheme-handler/rocketchat" ];
@@ -119,16 +119,16 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/bin $out/share/applications
 
-    cp -a dist/*-unpacked/resources $out/share/${pname}
+    cp -a dist/*-unpacked/resources $out/share/rocketchat-desktop
 
     for icon in build/icons/*.png
     do
-      install -Dm644 $icon $out/share/icons/hicolor/$(basename ''${icon%.png})/apps/${pname}.png
+      install -Dm644 $icon $out/share/icons/hicolor/$(basename ''${icon%.png})/apps/rocketchat-desktop.png
     done
 
-    makeWrapper '${lib.getExe electron}' $out/bin/${meta.mainProgram} \
+    makeWrapper '${lib.getExe electron}' $out/bin/rocketchat-desktop \
       --set-default ELECTRON_IS_DEV 0 \
-      --add-flags $out/share/${pname}/app.asar \
+      --add-flags $out/share/rocketchat-desktop/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
     runHook postInstall
