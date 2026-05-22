From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/42] gogui: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:20 +0000
Message-ID: <522846.patch.1608120e861c@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/1608120e861c69c7bfcc722aee06c032ced7e5af
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogui/package.nix b/pkgs/by-name/go/gogui/package.nix
index 224ac8d00199..c398d2cde848 100644
--- a/pkgs/by-name/go/gogui/package.nix
+++ b/pkgs/by-name/go/gogui/package.nix
@@ -49,12 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     sizes=( 16x16 24x24 32x32 48x48 64x64 )
     for i in src/net/sf/gogui/images/*.svg; do
       for j in ''${sizes[@]}; do
-        convert $i -resize $j src/net/sf/gogui/images/$(basename $i .svg)-''${j}.png
+        magick $i -resize $j src/net/sf/gogui/images/$(basename $i .svg)-''${j}.png
       done
     done
 
     for i in src/net/sf/gogui/images/gogui-{black,white,setup}.svg; do
-      convert $i -resize 8x8 src/net/sf/gogui/images/$(basename $i .svg)-8x8.png
+      magick $i -resize 8x8 src/net/sf/gogui/images/$(basename $i .svg)-8x8.png
     done
 
     ant -Ddocbook-xsl.dir=${docbook-xsl-ns}/xml/xsl/docbook
