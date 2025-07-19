From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libppd: add meta attribute set
Date: Sat, 19 Jul 2025 17:43:37 +0000
Message-ID: <426720.patch.a3021e096cb3@nixpkgs.nixlore.dev>
In-Reply-To: <426720@nixpkgs.nixlore.dev>
References: <426720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426720/commits/a3021e096cb32ef3c099e1d603f0fcbadd07d8af
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libppd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
index c268cd552028..5e0b0706d0bd 100644
--- a/pkgs/by-name/li/libppd/package.nix
+++ b/pkgs/by-name/li/libppd/package.nix
@@ -3,6 +3,7 @@
   cups,
   fetchFromGitHub,
   ghostscript,
+  lib,
   libcupsfilters,
   libz,
   mupdf,
@@ -46,4 +47,11 @@ stdenv.mkDerivation rec {
     "CUPS_DATADIR=$(out)/share/cups"
     "CUPS_SERVERROOT=$(out)/etc/cups"
   ];
+
+  meta = {
+    description = "Library designed to support legacy printer drivers by handling PostScript Printer Description (PPD) file";
+    homepage = "https://github.com/OpenPrinting/libppd";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
 }
