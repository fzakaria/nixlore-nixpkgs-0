From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mjpegtools: enable strictDeps
Date: Sat, 05 Dec 2026 15:05:14 +0000
Message-ID: <597961.patch.eb2fc84ddc62@nixpkgs.nixlore.dev>
In-Reply-To: <597961@nixpkgs.nixlore.dev>
References: <597961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597961/commits/eb2fc84ddc6252d4dce8ca7fe5f745e5f1889806
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjpegtools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mj/mjpegtools/package.nix b/pkgs/by-name/mj/mjpegtools/package.nix
index fb6511452c38..b669d0db2eb9 100644
--- a/pkgs/by-name/mj/mjpegtools/package.nix
+++ b/pkgs/by-name/mj/mjpegtools/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  bashNonInteractive,
   libdv,
   libjpeg,
   libpng,
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    bashNonInteractive
     libdv
     libjpeg
     libpng
@@ -50,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL_gfx
   ];
 
+  strictDeps = true;
+
   configureFlags = [ "--without-gtk" ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (!withMinimal) "-I${lib.getDev SDL}/include/SDL";
