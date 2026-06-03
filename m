From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alienarea: switch to finalAttrs, fix compiliation, add glPath
Date: Wed, 03 Jun 2026 19:45:36 +0000
Message-ID: <527709.patch.be849221e88c@nixpkgs.nixlore.dev>
In-Reply-To: <527709@nixpkgs.nixlore.dev>
References: <527709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527709/commits/be849221e88cc17db47a04256fabd53a7cdbbcef
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/al/alienarena/package.nix | 37 +++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/alienarena/package.nix b/pkgs/by-name/al/alienarena/package.nix
index 7bd034f88a31..d750257e04d3 100644
--- a/pkgs/by-name/al/alienarena/package.nix
+++ b/pkgs/by-name/al/alienarena/package.nix
@@ -8,24 +8,32 @@
   libogg,
   libvorbis,
   libx11,
+  libxext,
   libxxf86vm,
+  makeWrapper,
+  mesa,
   openal,
   pkg-config,
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alienarena";
   version = "7.71.7";
 
   src = fetchFromGitHub {
     owner = "alienarena";
     repo = "alienarena";
-    rev = version;
-    hash = "sha256-ri0p/0onI5DU7kDxwdFxRyT1LQLVe89VNEYPXPgilOs=";
+    tag = finalAttrs.version;
+    hash = "sha256-uuCjpmU7ZrWrO79bhDRUzZF1pXkHHZRjf5UFKoHmh4A=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types -Wno-return-mismatch -Wno-int-conversion";
 
   buildInputs = [
     curl
@@ -35,10 +43,27 @@ stdenv.mkDerivation rec {
     libogg
     libvorbis
     libx11
+    libxext
     libxxf86vm
     openal
   ];
 
+  postFixup = ''
+    glPath=${
+      lib.makeLibraryPath [
+        libGL
+        mesa
+      ]
+    }
+    for bin in alienarena alienarena-ded; do
+      wrapProgram $out/bin/$bin \
+        --prefix LD_LIBRARY_PATH : "$glPath" \
+        --prefix LIBGL_DRIVERS_PATH : "${mesa}/lib/dri" \
+        --prefix LIBGL_DRIVERS_PATH : "/run/opengl-driver/lib/dri" \
+        --set-default __GLX_VENDOR_LIBRARY_NAME mesa
+    done
+  '';
+
   patchPhase = ''
     substituteInPlace ./configure \
       --replace libopenal.so.1 ${openal}/lib/libopenal.so.1 \
@@ -46,7 +71,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    changelog = "https://github.com/alienarena/alienarena/releases/tag/${version}";
+    changelog = "https://github.com/alienarena/alienarena/releases/tag/${finalAttrs.version}";
     description = "Free, stand-alone first-person shooter computer game";
     longDescription = ''
       Do you like old school deathmatch with modern features? How
@@ -63,4 +88,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
   };
-}
+})
