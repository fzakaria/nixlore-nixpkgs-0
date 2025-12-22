From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lx-music-desktop: add desktop item and icons
Date: Mon, 22 Dec 2025 02:57:27 +0000
Message-ID: <473149.patch.14d8d4519e68@nixpkgs.nixlore.dev>
In-Reply-To: <473149@nixpkgs.nixlore.dev>
References: <473149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473149/commits/14d8d4519e68d9a3a2eb7e78f48a0d2376650676
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe6705cbce4a2c107fdb13d7defd33016fa8934f)
---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 30 ++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 6dfb17d1c8e2..cf45e52ae796 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -6,7 +6,9 @@
   fetchFromGitHub,
   replaceVars,
 
+  copyDesktopItems,
   makeWrapper,
+  makeDesktopItem,
 
   electron_37,
   commandLineArgs ? "",
@@ -26,6 +28,28 @@ buildNpmPackage rec {
     hash = "sha256-g4QVpymzoRKIq70aRLXGFmUmIpSiXIZThrp8fumBKTQ=";
   };
 
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [
+        "Utility"
+        "AudioVideo"
+        "Audio"
+        "Player"
+        "Music"
+      ];
+      desktopName = "LX Music Desktop";
+      exec = "lx-music-desktop";
+      genericName = "Music Player";
+      icon = "lx-music-desktop";
+      mimeTypes = [ "x-scheme-handler/lxmusic" ];
+      name = "lx-music-desktop";
+      startupNotify = false;
+      startupWMClass = "lx-music-desktop";
+      terminal = false;
+      type = "Application";
+    })
+  ];
+
   patches = [
     # set electron version and dist dir
     # disable before-pack: it would copy prebuilt libraries
@@ -36,6 +60,7 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     makeWrapper
+    copyDesktopItems
   ];
 
   npmDepsHash = "sha256-t6I8ch36Yh6N+qZy4/yr/gSyJ3qdyMWss5LbsagEFMQ=";
@@ -75,6 +100,11 @@ buildNpmPackage rec {
     cp -r build/*-unpacked/{locales,resources{,.pak}} "$out/opt/lx-music-desktop"
     rm "$out/opt/lx-music-desktop/resources/app-update.yml"
 
+    for size in 16 32 48 64 128 256 512; do
+      install -D -m 444 resources/icons/"$size"x"$size".png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/lx-music-desktop.png
+    done
+
     runHook postInstall
   '';
 
