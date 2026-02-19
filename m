From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxpaint: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 01:37:34 +0000
Message-ID: <491944.patch.1e932584a4bf@nixpkgs.nixlore.dev>
In-Reply-To: <491944@nixpkgs.nixlore.dev>
References: <491944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491944/commits/1e932584a4bf8a9faefb21e7ca0e6af87764fbb0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxpaint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxpaint/package.nix b/pkgs/by-name/tu/tuxpaint/package.nix
index 27146a18264b..3152be909715 100644
--- a/pkgs/by-name/tu/tuxpaint/package.nix
+++ b/pkgs/by-name/tu/tuxpaint/package.nix
@@ -91,7 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Install desktop file
     mkdir -p $out/share/applications
-    cp hildon/tuxpaint.xpm $out/share/pixmaps
     sed -e "s+Exec=tuxpaint+Exec=$out/bin/tuxpaint+" < src/tuxpaint.desktop > $out/share/applications/tuxpaint.desktop
 
     # Install stamps
@@ -99,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     cd tuxpaint-stamps-*
     make install-all PREFIX=$out
 
+    mkdir -p $out/share/icons/hicolor/32x32/apps
+    magick $out/share/pixmaps/tuxpaint.png -resize 32x32 $out/share/icons/hicolor/32x32/apps/tuxpaint.png
+    rm -r $out/share/pixmaps
+
     # Requirements for tuxpaint-import
     wrapProgram $out/bin/tuxpaint-import \
       --prefix PATH : ${lib.makeBinPath [ netpbm ]}
