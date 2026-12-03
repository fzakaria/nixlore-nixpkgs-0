From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libppd: use zlib instead of libz
Date: Thu, 03 Dec 2026 13:16:53 +0000
Message-ID: <597055.patch.d8047880b166@nixpkgs.nixlore.dev>
In-Reply-To: <597055@nixpkgs.nixlore.dev>
References: <597055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597055/commits/d8047880b1663fbe468101ec35690a358b5336ca
X-GitHub-Login: fraggerfox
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
