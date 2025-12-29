From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inkscape: Fix Raster extensions
Date: Mon, 29 Dec 2025 09:11:38 +0000
Message-ID: <474995.patch.bb636865266a@nixpkgs.nixlore.dev>
In-Reply-To: <474995@nixpkgs.nixlore.dev>
References: <474995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474995/commits/bb636865266a082713b73b59d90e4e6973f5c7ad
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkscape currently requires ImageMagick < 7:
https://gitlab.com/inkscape/inkscape/-/issues/1294

Let’s switch to GraphicsMagic, which still ships the old API, for now.
This is required for the Raster extensions.
---
 pkgs/applications/graphics/inkscape/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index f8c18f091a2d..a54fc5d1685c 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -21,7 +21,7 @@
   gtkmm3,
   gtksourceview4,
   gdk-pixbuf,
-  imagemagick,
+  graphicsmagick,
   lcms,
   lib2geom,
   libcdr,
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsl
     gtkmm3
     gtksourceview4
-    imagemagick
+    graphicsmagick
     lcms
     lib2geom
     libcdr
