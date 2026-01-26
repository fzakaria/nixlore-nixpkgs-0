From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: remove nulls from inputs
Date: Mon, 26 Jan 2026 14:25:20 +0000
Message-ID: <484035.patch.8255b06ccb98@nixpkgs.nixlore.dev>
In-Reply-To: <484035@nixpkgs.nixlore.dev>
References: <484035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484035/commits/8255b06ccb98ecf036f89613c93343f429170393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gnuplot/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index b94567b12009..637d74873aed 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -17,16 +17,16 @@
   lua,
   withCaca ? false,
   libcaca,
-  libX11 ? null,
-  libXt ? null,
-  libXpm ? null,
-  libXaw ? null,
+  libX11,
+  libXt,
+  libXpm,
+  libXaw,
   aquaterm ? false,
   withWxGTK ? false,
   wxGTK32,
-  fontconfig ? null,
-  gnused ? null,
-  coreutils ? null,
+  fontconfig,
+  gnused,
+  coreutils,
   withQt ? false,
   mkDerivation,
   qttools,
@@ -34,16 +34,15 @@
   qtsvg,
 }:
 
-assert libX11 != null -> (fontconfig != null && gnused != null && coreutils != null);
 let
-  withX = libX11 != null && !aquaterm && !stdenv.hostPlatform.isDarwin;
+  withX = !aquaterm && !stdenv.hostPlatform.isDarwin;
 in
 (if withQt then mkDerivation else stdenv.mkDerivation) rec {
   pname = "gnuplot";
   version = "6.0.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/gnuplot/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/gnuplot/gnuplot-${version}.tar.gz";
     sha256 = "sha256-RY2UdpYl5z1fYjJQD0nLrcsrGDOA1D0iZqD5cBrrnFs=";
   };
 
