From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] djv: drop unnecessary dependencies
Date: Fri, 28 Aug 2026 18:01:24 +0000
Message-ID: <557460.patch.9b6006cbb43f@nixpkgs.nixlore.dev>
In-Reply-To: <557460@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460/commits/9b6006cbb43f709271b245f94910c58e1880daa2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems like these dependencies are only needed for tlrender, which we
package separately and provide to on its own. nothing seems to change
about the djv derivation if we simply remove these.
---
 pkgs/by-name/dj/djv/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index b06440dd5527..d98a14672b1b 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -4,30 +4,21 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  bzip2,
   feather-tk,
   ffmpeg_7,
   freetype,
   glfw,
   imath,
   libGL,
-  libjpeg,
-  libtiff,
-  libpng,
   lunasvg,
   minizip-ng,
   nativefiledialog-extended,
   nlohmann_json,
   opencolorio,
-  openexr_2,
-  openssl,
   opentimelineio,
   plutovg,
   SDL2,
   tlrender,
-  xz,
-  zlib,
-  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,36 +39,30 @@ stdenv.mkDerivation (finalAttrs: {
         " ${tlrender}/etc/tlRender/LICENSE_"
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
   buildInputs = [
-    bzip2
     feather-tk
     ffmpeg_7
     freetype
     glfw
     imath
     tlrender
-    libjpeg
     libGL
-    libpng
-    libtiff
     lunasvg
     minizip-ng
     nativefiledialog-extended
     nlohmann_json
     opencolorio
-    openexr_2
-    openssl
     opentimelineio
     plutovg
     SDL2
-    xz
-    zlib
-    zstd
   ];
 
   # GLFW requires a working X11 session.
