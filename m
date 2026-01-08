From: "Lukas Werling" <lukas@lwrl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-cups-ufr2: Link with libxml2_13
Date: Thu, 08 Jan 2026 18:20:23 +0000
Message-ID: <478155.patch.9d0c4ec2ef95@nixpkgs.nixlore.dev>
In-Reply-To: <478155@nixpkgs.nixlore.dev>
References: <478155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478155/commits/9d0c4ec2ef95e48019b80c6f5765fee158acf3e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some pre-built binaries in the package might expect the old libxml2
version.

Fixes #440634

(cherry picked from commit 6b34ee405c683427884354710bcba08ed9872afe)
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
