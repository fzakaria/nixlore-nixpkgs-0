From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feh: get rid of generic arguments
Date: Thu, 28 Aug 2025 07:40:46 +0000
Message-ID: <437823.patch.d4c11beaf170@nixpkgs.nixlore.dev>
In-Reply-To: <437823@nixpkgs.nixlore.dev>
References: <437823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437823/commits/d4c11beaf170365931764857f04a63cfa56d2f98
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/feh/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix            | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
index fdd7cd5186a0..09c9d15efb99 100644
--- a/pkgs/applications/graphics/feh/default.nix
+++ b/pkgs/applications/graphics/feh/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   xorg,
-  imlib2,
+  imlib2Full,
   libjpeg,
   libpng,
   curl,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXt
     xorg.libX11
     xorg.libXinerama
-    imlib2
+    imlib2Full
     libjpeg
     libpng
     curl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaa461e12614..9c0a9779f47f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11620,9 +11620,7 @@ with pkgs;
 
   fclones = callPackage ../tools/misc/fclones { };
 
-  feh = callPackage ../applications/graphics/feh {
-    imlib2 = imlib2Full;
-  };
+  feh = callPackage ../applications/graphics/feh { };
 
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
