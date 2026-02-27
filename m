From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 08:52:06 +0000
Message-ID: <494642.patch.26965d89f662@nixpkgs.nixlore.dev>
In-Reply-To: <494642@nixpkgs.nixlore.dev>
References: <494642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494642/commits/26965d89f662d9d892da4ee3ad00c6e0d44d336a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index 08063580d0d5..e69e8f2fbcf3 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -8,6 +8,7 @@
   makeDesktopItem,
   copyDesktopItems,
   autoPatchelfHook,
+  imagemagick,
 }:
 
 let
@@ -64,6 +65,7 @@ flutter335.buildFlutterApplication {
   nativeBuildInputs = [
     copyDesktopItems
     autoPatchelfHook
+    imagemagick
   ];
 
   buildInputs = [
@@ -96,7 +98,8 @@ flutter335.buildFlutterApplication {
   '';
 
   postInstall = ''
-    install -D --mode=0644 assets/images/icon.png $out/share/pixmaps/flclash.png
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    magick assets/images/icon.png -resize 512x512 $out/share/icons/hicolor/512x512/apps/flclash.png
   '';
 
   passthru = {
