From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viennarna: 2.7.0 -> 2.7.2
Date: Tue, 27 Jan 2026 16:19:54 +0000
Message-ID: <484425.patch.d57652eb723b@nixpkgs.nixlore.dev>
In-Reply-To: <484425@nixpkgs.nixlore.dev>
References: <484425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484425/commits/d57652eb723b5b6dde11d588b0bf24ba0581cd95
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viennarna/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/viennarna/package.nix b/pkgs/by-name/vi/viennarna/package.nix
index 61cf15ea0db0..3231c61f2b2a 100644
--- a/pkgs/by-name/vi/viennarna/package.nix
+++ b/pkgs/by-name/vi/viennarna/package.nix
@@ -2,20 +2,20 @@
   lib,
   stdenv,
   fetchurl,
+  pkg-config,
   dlib,
   gsl,
   mpfr,
   perl,
   python3,
 }:
-
 stdenv.mkDerivation rec {
   pname = "viennarna";
-  version = "2.7.0";
+  version = "2.7.2";
 
   src = fetchurl {
     url = "https://www.tbi.univie.ac.at/RNA/download/sourcecode/2_7_x/ViennaRNA-${version}.tar.gz";
-    hash = "sha256-mpn9aO04CJTe+01eaooocWKScAKM338W8KBdpujHFHM=";
+    hash = "sha256-GrX0pPdvyFoiQ1RgiORfXYXy16VsxlbpabAFzOm/q18=";
   };
 
   # use nixpkgs dlib sources instead of bundled ones
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     find ./src/dlib-19.24 -type d -exec chmod +w {} \;
   '';
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     gsl
     mpfr
