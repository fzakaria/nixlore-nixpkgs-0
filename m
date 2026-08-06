From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meters-lv2: 0.9.20 -> 0.9.28, drop gtk2 dependency
Date: Thu, 06 Aug 2026 19:43:01 +0000
Message-ID: <549970.patch.b96db9592e7c@nixpkgs.nixlore.dev>
In-Reply-To: <549970@nixpkgs.nixlore.dev>
References: <549970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549970/commits/b96db9592e7cad73fb02b18f506aec32f7fd0729
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/x42/meters.lv2/compare/v0.9.20..v0.9.28

it doesn't seem to me that this project actually uses gtk 2 at all. it
has checks for several other libraries (cairo, pango, etc.) in the
Makefile, but not gtk itself, and robtk seems like an *alternative* to
gtk.
---
 pkgs/by-name/me/meters-lv2/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/me/meters-lv2/package.nix b/pkgs/by-name/me/meters-lv2/package.nix
index 605d9912349c..0fe725efe3d2 100644
--- a/pkgs/by-name/me/meters-lv2/package.nix
+++ b/pkgs/by-name/me/meters-lv2/package.nix
@@ -13,17 +13,16 @@
   libjack2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "meters-lv2";
-  version = "0.9.20";
-  robtkVersion = "0.7.5";
+  version = "0.9.28";
+  robtkVersion = "0.8.6";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     lv2
     libGLU
     libGL
-    gtk2
     cairo
     pango
     fftwFloat
@@ -33,27 +32,27 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "x42";
     repo = "meters.lv2";
-    rev = "v${version}";
-    sha256 = "sha256-eGXTbE83bJEDqTBltL6ZX9qa/OotCFmUxpE/aLqGELU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vNLo16ZFBrbV5AYDGu9CIb+pXW7fAzc8IDDryuAeeLM=";
   };
 
   robtkSrc = fetchFromGitHub {
     owner = "x42";
     repo = "robtk";
-    rev = "v${robtkVersion}";
-    sha256 = "sha256-L1meipOco8esZl+Pgqgi/oYVbhimgh9n8p9Iqj3dZr0=";
+    tag = "v${finalAttrs.robtkVersion}";
+    hash = "sha256-/X7+oZh25IIbji6THwDGcP+SlGIPi/T4HnFtVx/PcZ0=";
   };
 
   postUnpack = ''
     rm -rf $sourceRoot/robtk/
-    ln -s ${robtkSrc} $sourceRoot/robtk
+    ln -s ${finalAttrs.robtkSrc} $sourceRoot/robtk
   '';
 
   postPatch = ''
     substituteInPlace Makefile --replace "-msse -msse2 -mfpmath=sse" ""
   ''; # remove x86-specific flags
 
-  meter_VERSION = version;
+  meter_VERSION = finalAttrs.version;
   enableParallelBuilding = true;
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
@@ -64,4 +63,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
   };
-}
+})
