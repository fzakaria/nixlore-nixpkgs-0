From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend-rs: move icons to spec-compliant location
Date: Tue, 17 Feb 2026 04:17:48 +0000
Message-ID: <491273.patch.2484298f74b5@nixpkgs.nixlore.dev>
In-Reply-To: <491273@nixpkgs.nixlore.dev>
References: <491273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491273/commits/2484298f74b5ecfde5796f35c8c6f87c2a2999f6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
index b8ff0967ad3a..a6698fd64774 100644
--- a/pkgs/by-name/wi/windsend-rs/package.nix
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -11,6 +11,7 @@
   xdotool,
   makeDesktopItem,
   libayatana-appindicator,
+  imagemagick,
   nix-update-script,
 }:
 
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
+    imagemagick
   ];
 
   buildInputs = [
@@ -52,7 +54,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    install -Dm644 icon-192.png $out/share/pixmaps/windsend-rs.png
+    mkdir -p $out/share/icons/hicolor/128x128/apps
+    magick icon-192.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/windsend-rs.png
   '';
 
   postFixup = ''
