From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scantpaper: 3.0.11 -> 4.0.3
Date: Sat, 14 Nov 2026 06:45:54 +0000
Message-ID: <587986.patch.a41c5bb49e52@nixpkgs.nixlore.dev>
In-Reply-To: <587986@nixpkgs.nixlore.dev>
References: <587986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587986/commits/a41c5bb49e52952e75f05a2d3aa412d647b11f00
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pacien <pacien@users.noreply.github.com>
---
 pkgs/by-name/sc/scantpaper/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index ac26f8a5c81a..948c8bdbbfd4 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -2,10 +2,11 @@
   lib,
   python3,
   fetchFromGitHub,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
 
   # libs
   gobject-introspection,
+  gtk4,
   goocanvas_2,
   unpaper,
   djvulibre,
@@ -33,14 +34,14 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "scantpaper";
-  version = "3.0.11";
+  version = "4.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "carygravel";
     repo = "scantpaper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6zjIEwDHdOIAIucV4T/zY10F80nQNOgnRkA+i2n7Sng=";
+    hash = "sha256-sn8VvMSMyWaEWhEHQrIUlW9BXGG9dnIKwgpsUkPd74s=";
   };
 
   dontWrapGApps = true;
@@ -72,8 +73,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       goocanvas_2
     ];
 
+  buildInputs = [ gtk4 ];
+
   nativeBuildInputs = [
-    wrapGAppsHook3
+    wrapGAppsHook4
     gobject-introspection
     writableTmpDirAsHomeHook
   ];
@@ -103,7 +106,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postInstall = ''
     install -Dm644 \
-      icons/hicolor/scalable/apps/scantpaper.svg \
+      src/scantpaper/icons/hicolor/scalable/apps/scantpaper.svg \
       $out/share/icons/hicolor/scalable/apps/scantpaper.svg
 
     install -Dm444 \
