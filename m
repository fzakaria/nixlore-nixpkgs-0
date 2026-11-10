From: "Yolo-TM" <yolo.tm@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] googleearth-pro: fix desktop entry
Date: Tue, 10 Nov 2026 14:31:21 +0000
Message-ID: <586151.patch.b2fc96d4c8bb@nixpkgs.nixlore.dev>
In-Reply-To: <586151@nixpkgs.nixlore.dev>
References: <586151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586151/commits/b2fc96d4c8bbf3990a48de623bcf1f3f13620258
X-GitHub-Login: Yolo-TM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Name=Google Earth Pro, so launchers find it when searching "earth pro"
- add Keywords
- Categories=Education;Geography; ("Application" is not a registered category)
- drop the non-standard MultipleArgs key so desktop-file-validate passes
---
 pkgs/by-name/go/googleearth-pro/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
index c077b9e6347b..c5bae8c9bc32 100644
--- a/pkgs/by-name/go/googleearth-pro/package.nix
+++ b/pkgs/by-name/go/googleearth-pro/package.nix
@@ -109,7 +109,13 @@ stdenv.mkDerivation rec {
     # Add desktop config file and icons
     mkdir -p $out/share/{applications,icons/hicolor/{16x16,22x22,24x24,32x32,48x48,64x64,128x128,256x256}/apps,pixmaps}
     ln -s $out/opt/google/earth/pro/google-earth-pro.desktop $out/share/applications/google-earth-pro.desktop
-    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" $out/opt/google/earth/pro/google-earth-pro.desktop
+    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" -e "/^MultipleArgs=/d" $out/opt/google/earth/pro/google-earth-pro.desktop
+    substituteInPlace $out/opt/google/earth/pro/google-earth-pro.desktop \
+      --replace-fail "Name=Google Earth" "Name=Google Earth Pro" \
+      --replace-fail "Categories=Application;Network" "Categories=Education;Geography;" \
+      --replace-fail "Comment=Explore, search and discover the planet" \
+        "Comment=Explore, search and discover the planet
+    Keywords=google;earth;pro;globe;maps;map;satellite;planet;"
     for size in 16 22 24 32 48 64 128 256; do
       ln -s $out/opt/google/earth/pro/product_logo_"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/google-earth-pro.png
     done
