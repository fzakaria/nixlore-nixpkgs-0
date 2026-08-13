From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddrescueview: gtk2 -> gtk3
Date: Thu, 13 Aug 2026 17:25:22 +0000
Message-ID: <552355.patch.59cc65d7742a@nixpkgs.nixlore.dev>
In-Reply-To: <552355@nixpkgs.nixlore.dev>
References: <552355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552355/commits/59cc65d7742a77f40d5835fc838cee6b81e4ee8e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is long deprecated and going away, and now that our lazarus uses
gtk 3, we can switch ddrescueview as well.
---
 pkgs/by-name/dd/ddrescueview/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddrescueview/package.nix b/pkgs/by-name/dd/ddrescueview/package.nix
index 9dd6ca8b32d3..d97a414a4664 100644
--- a/pkgs/by-name/dd/ddrescueview/package.nix
+++ b/pkgs/by-name/dd/ddrescueview/package.nix
@@ -8,9 +8,11 @@
   cairo,
   gdk-pixbuf,
   glib,
-  gtk2,
+  gtk3,
+  harfbuzz,
   libx11,
   pango,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +28,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     fpc
     lazarus
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -33,7 +36,8 @@ stdenv.mkDerivation rec {
     cairo
     gdk-pixbuf
     glib
-    gtk2
+    gtk3
+    harfbuzz
     libx11
     pango
   ];
@@ -45,7 +49,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
-    lazbuild --lazarusdir=${lazarus}/share/lazarus ddrescueview.lpi
+    lazbuild --lazarusdir=${lazarus}/share/lazarus --ws=gtk3 ddrescueview.lpi
   '';
 
   installPhase = ''
