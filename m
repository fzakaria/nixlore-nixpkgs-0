From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desktopToDarwinBundle: use new ImageMagick syntax for `magick` command
Date: Sun, 28 Jun 2026 00:38:01 +0000
Message-ID: <536162.patch.be31149f221b@nixpkgs.nixlore.dev>
In-Reply-To: <536162@nixpkgs.nixlore.dev>
References: <536162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536162/commits/be31149f221bceb324318665c7887a2ea21299aa
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `magick convert` command yields a deprecation warning.
---
 pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
index a54baced2f03..2bbf7cf97c46 100644
--- a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
+++ b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
@@ -91,7 +91,7 @@ convertIconTheme() {
         local dim=$((iconSize * scale))
 
         echo "desktopToDarwinBundle: resizing icon $in to $out, size $dim" >&2
-        magick convert -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$in" "$out"
+        magick "$in" -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$out"
         convertIfUnsupportedIcon "$out" "$iconSize" "$scale"
     }
 
@@ -107,7 +107,7 @@ convertIconTheme() {
 
             echo "desktopToDarwinBundle: rasterizing svg $in to $out, size $dim" >&2
             rsvg-convert --keep-aspect-ratio --width "$dim" --height "$dim" "$in" --output "$out"
-            magick convert -density "$density" -units PixelsPerInch "$out" "$out"
+            magick "$out" -density "$density" -units PixelsPerInch "$out"
             convertIfUnsupportedIcon "$out" "$iconSize" "$scale"
         else
             return 1
@@ -169,7 +169,7 @@ convertIconTheme() {
                 case $type in
                     fixed)
                         local density=$((72 * scale))x$((72 * scale))
-                        magick convert -density "$density" -units PixelsPerInch "$icon" "$result"
+                        magick "$icon" -density "$density" -units PixelsPerInch "$result"
                         convertIfUnsupportedIcon "$result" "$iconSize" "$scale"
                         foundIcon=OTHER
                         ;;
