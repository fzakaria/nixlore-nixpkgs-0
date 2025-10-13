From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp3: enable QOI format support
Date: Mon, 13 Oct 2025 16:41:17 +0000
Message-ID: <451721.patch.a6cf3654bc26@nixpkgs.nixlore.dev>
In-Reply-To: <451721@nixpkgs.nixlore.dev>
References: <451721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451721/commits/a6cf3654bc269db048e54cf31820e3cbfffa29a6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the 3.0 release GIMP supports the QOI format [1], however, it is
only enabled if the qoi.h header is present during building.

[1]: https://www.gimp.org/release-notes/gimp-3.0.html#improved-file-format-support

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/applications/graphics/gimp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index c0f63b9f11f5..b86fbcc62e9f 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -68,6 +68,7 @@
   alsa-lib,
   desktopToDarwinBundle,
   fetchpatch,
+  qoi,
 }:
 
 let
@@ -191,6 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     libmypaint
     mypaint-brushes1
+    qoi
 
     # New file dialogue crashes with “Icon 'image-missing' not present in theme Symbolic” without an icon theme.
     adwaita-icon-theme
