From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gtk3: propagate `x11Support` further
Date: Fri, 25 Jul 2025 18:59:10 +0000
Message-ID: <428426.patch.c947a07f803f@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/c947a07f803f6fe8a7f3e53c07c7cda13fac6202
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 2fcbd9611180..7124b77b3340 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -20,8 +20,7 @@
   cairo,
   pango,
   gdk-pixbuf,
-  atk,
-  at-spi2-atk,
+  at-spi2-core,
   gobject-introspection,
   buildPackages,
   withIntrospection ?
@@ -143,10 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
   #TODO: colord?
 
   propagatedBuildInputs = [
-    at-spi2-atk
-    atk
-    cairo
-    pango
+    (at-spi2-core.override { inherit x11Support; })
+    (cairo.override { inherit x11Support; })
+    (pango.override { inherit x11Support; })
     expat
     fribidi
     gdk-pixbuf
