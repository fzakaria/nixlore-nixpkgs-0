From: "aytizren" <yslynx274@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.18.6 -> 4.20.1
Date: Sat, 20 Sep 2025 14:20:54 +0000
Message-ID: <444650.patch.84b18a69230b@nixpkgs.nixlore.dev>
In-Reply-To: <444650@nixpkgs.nixlore.dev>
References: <444650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444650/commits/84b18a69230b435d1be77b1ea56fd0a82fd577da
X-GitHub-Login: aytizren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk/-/compare/4.18.6...4.20.1
---
 pkgs/development/libraries/gtk/4.x.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index a9217ba92d14..1f6ebafd2a5e 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -27,6 +27,7 @@
   libepoxy,
   libxkbcommon,
   libpng,
+  librsvg,
   libtiff,
   libjpeg,
   libxml2,
@@ -68,7 +69,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.18.6";
+  version = "4.20.1";
 
   outputs = [
     "out"
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-4YF8ZQ3cMmH5qDRbOyKial2ArxVGMN7cA8x77O//0Po=";
+    hash = "sha256-vzL6wBkXHEVoGyxF0FZY7oWYxjQVcuMqamvLC1ZzmY0=";
   };
 
   depsBuildBuild = [
@@ -118,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxkbcommon
     libpng
+    librsvg
     libtiff
     libjpeg
     (libepoxy.override { inherit x11Support; })
