From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alisthelper: move icon to spec-compliant location, resize
Date: Mon, 16 Feb 2026 00:56:17 +0000
Message-ID: <490888.patch.16eac92a2361@nixpkgs.nixlore.dev>
In-Reply-To: <490888@nixpkgs.nixlore.dev>
References: <490888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490888/commits/16eac92a236142cae5731f95b1346ee8248d34b9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alisthelper/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
index e13e899ed337..abc9520e1a88 100644
--- a/pkgs/by-name/al/alisthelper/package.nix
+++ b/pkgs/by-name/al/alisthelper/package.nix
@@ -7,6 +7,7 @@
   makeDesktopItem,
   runCommand,
   yq-go,
+  imagemagick,
   _experimental-update-script-combinators,
   nix-update-script,
 }:
@@ -26,7 +27,10 @@ flutter332.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    imagemagick
+    copyDesktopItems
+  ];
 
   buildInputs = [ libayatana-appindicator ];
 
@@ -44,7 +48,8 @@ flutter332.buildFlutterApplication {
   ];
 
   postInstall = ''
-    install -D --mode=0644 assets/alisthelper.png -t $out/share/pixmaps
+    mkdir -p $out/share/icons/hicolor/1024x1024/apps
+    magick assets/alisthelper.png -resize 1024x1024 $out/share/icons/hicolor/1024x1024/apps/alisthelper.png
   '';
 
   passthru = {
