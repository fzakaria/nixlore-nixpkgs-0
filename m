From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp3: enable QOI format support
Date: Sun, 18 Jan 2026 10:46:29 +0000
Message-ID: <481279.patch.9a039faf4b7c@nixpkgs.nixlore.dev>
In-Reply-To: <481279@nixpkgs.nixlore.dev>
References: <481279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481279/commits/9a039faf4b7c19b77d4a7f1fd900620ed1104a95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the 3.0 release GIMP supports the QOI format [1], however, it is
only enabled if the qoi.h header is present during building.

[1]: https://www.gimp.org/release-notes/gimp-3.0.html#improved-file-format-support

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit a6cf3654bc269db048e54cf31820e3cbfffa29a6)
---
 pkgs/applications/graphics/gimp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 66a79a253ccf..7f13314ab351 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -68,6 +68,7 @@
   alsa-lib,
   desktopToDarwinBundle,
   fetchpatch,
+  qoi,
 }:
 
 let
@@ -192,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     libmypaint
     mypaint-brushes1
+    qoi
 
     # New file dialogue crashes with “Icon 'image-missing' not present in theme Symbolic” without an icon theme.
     adwaita-icon-theme
