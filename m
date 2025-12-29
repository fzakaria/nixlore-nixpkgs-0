From: "Lukas Werling" <lukas@lwrl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-cups-ufr2: Link with libxml2_13
Date: Mon, 29 Dec 2025 20:49:23 +0000
Message-ID: <475147.patch.6b34ee405c68@nixpkgs.nixlore.dev>
In-Reply-To: <475147@nixpkgs.nixlore.dev>
References: <475147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475147/commits/6b34ee405c683427884354710bcba08ed9872afe
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some pre-built binaries in the package might expect the old libxml2
version.

Fixes #440634
---
 pkgs/by-name/ca/canon-cups-ufr2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index 5db657dbe64a..963a2040d134 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -20,7 +20,7 @@
   cairo,
   atk,
   pkg-config,
-  libxml2,
+  libxml2_13,
   libredirect,
   ghostscript,
   pkgs,
@@ -57,7 +57,7 @@ let
     libgcrypt
     glib
     gtk3
-    libxml2
+    libxml2_13
     gdk-pixbuf
     pango
     cairo
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace $(find cnrdrvcups-lb-${version}/cngplp -name Makefile.am) \
-      --replace-quiet /usr/include/libxml2/ ${libxml2.dev}/include/libxml2/
+      --replace-quiet /usr/include/libxml2/ ${libxml2_13.dev}/include/libxml2/
 
     substituteInPlace \
       cnrdrvcups-common-${version}/{{backend,cngplp/src,rasterfilter}/Makefile.am,rasterfilter/cnrasterproc.h} \
