From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inkscape: Fix Raster extensions
Date: Wed, 04 Feb 2026 07:29:10 +0000
Message-ID: <486839.patch.58028e4ebe8a@nixpkgs.nixlore.dev>
In-Reply-To: <486839@nixpkgs.nixlore.dev>
References: <486839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486839/commits/58028e4ebe8ac49df1583d96327283ed03b6e989
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkscape currently requires ImageMagick < 7:
https://gitlab.com/inkscape/inkscape/-/issues/1294

Let’s switch to GraphicsMagic, which still ships the old API, for now.
This is required for the Raster extensions.

(cherry picked from commit bb636865266a082713b73b59d90e4e6973f5c7ad)
---
 pkgs/applications/graphics/inkscape/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index c7447c25c389..1881247b426b 100644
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
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsl
     gtkmm3
     gtksourceview4
-    imagemagick
+    graphicsmagick
     lcms
     lib2geom
     libcdr
