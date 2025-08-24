From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulauncher: add desktop item
Date: Sun, 24 Aug 2025 13:42:19 +0000
Message-ID: <436476.patch.de255942cfcd@nixpkgs.nixlore.dev>
In-Reply-To: <436476@nixpkgs.nixlore.dev>
References: <436476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436476/commits/de255942cfcdc1c59a0907f1326b486f25e8573c
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulauncher/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ul/ulauncher/package.nix b/pkgs/by-name/ul/ulauncher/package.nix
index c9fdbcf6defa..6af6aaf5dd44 100644
--- a/pkgs/by-name/ul/ulauncher/package.nix
+++ b/pkgs/by-name/ul/ulauncher/package.nix
@@ -18,6 +18,8 @@
   xvfb-run,
   librsvg,
   libX11,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -35,6 +37,7 @@ python3Packages.buildPythonApplication rec {
     intltool
     wrapGAppsHook3
     gdk-pixbuf
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -123,6 +126,16 @@ python3Packages.buildPythonApplication rec {
     updateScript = nix-update-script { };
   };
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ulauncher";
+      desktopName = "Ulauncher";
+      exec = "ulauncher";
+      categories = [ "Utility" ];
+      icon = "ulauncher";
+    })
+  ];
+
   meta = with lib; {
     description = "Fast application launcher for Linux, written in Python, using GTK";
     homepage = "https://ulauncher.io/";
