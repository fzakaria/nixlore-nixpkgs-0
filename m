From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] libppd: use zlib instead of libz
Date: Sun, 06 Dec 2026 01:24:06 +0000
Message-ID: <598159.patch.7a7e9410345f@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/7a7e9410345fef3366ccb54cf0fdc2eda1a0f105
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libz is the Sortix fork of zlib 1.2.8. Unlike zlib it rejects
deflate streams that reach back further than the declared
window in their header. Loaded through libppd, this serves
qpdf inside the cups-filters processes and affected PDFs
print a blank page.

Fixes #592605

Assisted-by: Claude Code (Claude Fable 5.2)
(cherry picked from commit d8047880b1663fbe468101ec35690a358b5336ca)
---
 pkgs/by-name/li/libppd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
index 5c6879fca097..5681a8830742 100644
--- a/pkgs/by-name/li/libppd/package.nix
+++ b/pkgs/by-name/li/libppd/package.nix
@@ -5,11 +5,11 @@
   ghostscript,
   lib,
   libcupsfilters,
-  libz,
   mupdf,
   pkg-config,
   poppler-utils,
   stdenv,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     ghostscript
     libcupsfilters
     mupdf
-    libz
+    zlib
   ];
   configureFlags = [
     "--with-mutool-path=${mupdf}/bin/mutool"
