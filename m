From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drumgizmo: fix non ascii characters rendering
Date: Thu, 21 May 2026 14:29:34 +0000
Message-ID: <522677.patch.62bc3543cf4f@nixpkgs.nixlore.dev>
In-Reply-To: <522677@nixpkgs.nixlore.dev>
References: <522677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522677/commits/62bc3543cf4fdd5b99e89f8c6c6e1efabd3dbe97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f2703710a0bba7f51646949b608f9fe4518c8ef)
---
 pkgs/by-name/dr/drumgizmo/fix-non-ascii.patch | 42 +++++++++++++++++++
 pkgs/by-name/dr/drumgizmo/package.nix         |  1 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/dr/drumgizmo/fix-non-ascii.patch

diff --git a/pkgs/by-name/dr/drumgizmo/fix-non-ascii.patch b/pkgs/by-name/dr/drumgizmo/fix-non-ascii.patch
new file mode 100644
index 000000000000..1bc68ad9867f
--- /dev/null
+++ b/pkgs/by-name/dr/drumgizmo/fix-non-ascii.patch
@@ -0,0 +1,42 @@
+From 17e4e901da64971cbbba4fb310a8cc10197f0ca3 Mon Sep 17 00:00:00 2001
+From: eymeric <hatchchien@protonmail.com>
+Date: Sun, 10 May 2026 20:24:17 +0200
+Subject: [PATCH] dggui: fix non-ASCII character rendering in drawText()
+
+Painter::drawText() was passing strings directly to font.render()
+which indexes the glyph bitmap by raw byte value (Latin-1).
+Strings coming from gettext .mo files (charset=ISO-8859-1) or
+embedded resource files (UTF-8) were not converted before rendering,
+causing multi-byte UTF-8 sequences to produce garbled/missing glyphs
+for accented characters (French, etc.).
+
+Fix: convert text to Latin-1 via UTF8::toLatin1() inside drawText()
+so all text rendering paths are correctly handled in one place.
+---
+ dggui/painter.cc | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/dggui/painter.cc b/dggui/painter.cc
+index c326601..1c4539e 100644
+--- a/dggui/painter.cc
++++ b/dggui/painter.cc
+@@ -29,6 +29,7 @@
+ #include <cmath>
+ #include <cassert>
+ 
++#include "utf8.h"
+ #include "pixelbuffer.h"
+ #include "font.h"
+ #include "drawable.h"
+@@ -177,7 +178,8 @@ void Painter::clear()
+ void Painter::drawText(int x0, int y0, const Font& font,
+                        const std::string& text, bool nocolour, bool rotate)
+ {
+-	PixelBufferAlpha* textbuf = font.render(text);
++	UTF8 utf8conv;
++	PixelBufferAlpha* textbuf = font.render(utf8conv.toLatin1(text));
+ 
+ 	if(!rotate)
+ 	{
+-- 
+2.53.0
diff --git a/pkgs/by-name/dr/drumgizmo/package.nix b/pkgs/by-name/dr/drumgizmo/package.nix
index b37e56fa9757..b8464711e810 100644
--- a/pkgs/by-name/dr/drumgizmo/package.nix
+++ b/pkgs/by-name/dr/drumgizmo/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       patch = "0005-fix_ftbfs_with_gcc13.patch";
       hash = "sha256-y5NDZ+3t6GkBeF/5UY8dwtH8k0cuM+5SGBGPSV7AX7M=";
     })
+    ./fix-non-ascii.patch
   ];
 
   configureFlags = [ "--enable-lv2" ];
