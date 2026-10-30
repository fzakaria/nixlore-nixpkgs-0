From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] jellyfin-mpv-shim: install upstream desktop entry, metainfo and icons
Date: Fri, 30 Oct 2026 15:50:03 +0000
Message-ID: <581026.patch.60614b0fb0f6@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026/commits/60614b0fb0f63c3ad7a29be3e953323c3b9a276f
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 26 +++----------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index fa82393f7f81..b5734baa53b2 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -1,10 +1,8 @@
 {
   lib,
   python3Packages,
-  copyDesktopItems,
   fetchPypi,
   gobject-introspection,
-  makeDesktopItem,
   wrapGAppsHook3,
 }:
 
@@ -21,7 +19,6 @@ python3Packages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [
-    copyDesktopItems
     wrapGAppsHook3
     gobject-introspection
   ];
@@ -63,12 +60,12 @@ python3Packages.buildPythonApplication rec {
       --replace-fail "mpv-jsonipc" "python_mpv_jsonipc"
   '';
 
-  # Install all the icons for the desktop item
   postInstall = ''
+    install -Dm644 -t "$out"/share/applications jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.desktop
+    install -Dm644 -t "$out"/share/metainfo jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.appdata.xml
     for s in 16 32 48 64 128 256; do
-      mkdir -p $out/share/icons/hicolor/''${s}x''${s}/apps
-      ln -s $out/${python3Packages.python.sitePackages}/jellyfin_mpv_shim/integration/jellyfin-''${s}.png \
-        $out/share/icons/hicolor/''${s}x''${s}/apps/jellyfin-mpv-shim.png
+      install -Dm644 jellyfin_mpv_shim/integration/jellyfin-"$s".png \
+        "$out"/share/icons/hicolor/"$s"x"$s"/apps/com.github.iwalton3.jellyfin-mpv-shim.png
     done
   '';
 
@@ -80,21 +77,6 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "jellyfin_mpv_shim" ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "jellyfin-mpv-shim";
-      exec = "jellyfin-mpv-shim";
-      icon = "jellyfin-mpv-shim";
-      desktopName = "Jellyfin MPV Shim";
-      categories = [
-        "Video"
-        "AudioVideo"
-        "TV"
-        "Player"
-      ];
-    })
-  ];
-
   meta = {
     homepage = "https://github.com/jellyfin/jellyfin-mpv-shim";
     description = "Allows casting of videos to MPV via the jellyfin mobile and web app";
