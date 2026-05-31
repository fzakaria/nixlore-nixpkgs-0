From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcupsfilters: custom test page
Date: Sun, 31 May 2026 08:51:27 +0000
Message-ID: <526255.patch.b869059d2db2@nixpkgs.nixlore.dev>
In-Reply-To: <526255@nixpkgs.nixlore.dev>
References: <526255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526255/commits/b869059d2db21b4f07493530d0c3d598c3c705e2
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream CUPS test page is terrible: it includes images that are way lower-quality than today's consumer printers, both in terms of resolution and colour depth.

Upstream [doesn't seem interested](https://github.com/OpenPrinting/libcupsfilters/pull/100) in improving this. The next best thing is to at least have a slightly-better test page in Nix, and take the opportunity to throw in a Nix logo or two.

I spoke to someone who is familiar with print and they mentioned solid rgbcmyk blocks are more useful than the 'color wheel'.

I could imagine further improvements (maybe adding a 'rainbow gradient', text in various point sizes, 'hyperbolic wedges'), but this seems like a good first step.
---
 pkgs/by-name/li/libcupsfilters/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
index 9a89e9b29886..a7024801ff9f 100644
--- a/pkgs/by-name/li/libcupsfilters/package.nix
+++ b/pkgs/by-name/li/libcupsfilters/package.nix
@@ -5,6 +5,7 @@
   dejavu_fonts,
   fetchFromGitHub,
   fetchpatch,
+  fetchurl,
   fontconfig,
   ghostscript,
   lcms2,
@@ -21,6 +22,12 @@
   stdenv,
 }:
 
+let
+  testpage = fetchurl {
+    url = "https://codeberg.org/raboof/cups-testpage/releases/download/v0.1/default-testpage.pdf";
+    hash = "sha256-gtR/r/tORsXLw4PlFhxm29+//YNAKTT0c4z3GsgtzNw=";
+  };
+in
 stdenv.mkDerivation {
   pname = "libcupsfilters";
   version = "2.1.1";
@@ -100,6 +107,10 @@ stdenv.mkDerivation {
     "CUPS_SERVERROOT=$(out)/etc/cups"
   ];
 
+  preBuild = ''
+    cp ${testpage} data/default-testpage.pdf
+  '';
+
   meta = {
     homepage = "https://github.com/OpenPrinting/libcupsfilters";
     description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
