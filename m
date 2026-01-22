From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-image: 3.2.6 -> 3.4.0, fix compilation with stb
Date: Thu, 22 Jan 2026 09:55:50 +0000
Message-ID: <482633.patch.cd9901b04e56@nixpkgs.nixlore.dev>
In-Reply-To: <482633@nixpkgs.nixlore.dev>
References: <482633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482633/commits/cd9901b04e567ddc48bce63e9f4ef3f2fed9d6a6
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-image/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index c765a02c6b9f..7528527e0ae2 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-image";
-  version = "3.2.6";
+  version = "3.4.0";
 
   outputs = [
     "lib"
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libsdl-org";
     repo = "SDL_image";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-CnUCqFq9ZaM/WQcmaCpQdjtjR9l5ymzgeqEJx7ZW/s4=";
+    hash = "sha256-XRPHDcJ49sZa7y8TCWfS2gPOhpGyUnMMXVqvjV9f8E0=";
   };
 
   strictDeps = true;
@@ -46,21 +46,19 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     sdl3
     libtiff
+    libpng
     libwebp
     libjxl
   ]
   ++ (lib.optional (!stdenv.hostPlatform.isDarwin) libavif)
-  ++ (lib.optionals (!enableSTB) [
-    libpng
-    libjpeg
-  ]);
+  ++ (lib.optional (!enableSTB) libjpeg);
 
   cmakeFlags = [
     # fail when a dependency could not be found
     (lib.cmakeBool "SDLIMAGE_STRICT" true)
     # disable shared dependencies as they're opened at runtime using SDL_LoadObject otherwise.
     (lib.cmakeBool "SDLIMAGE_DEPS_SHARED" false)
-    # disable stbi
+    # enable stb conditionally
     (lib.cmakeBool "SDLIMAGE_BACKEND_STB" enableSTB)
     # enable imageio backend
     (lib.cmakeBool "SDLIMAGE_BACKEND_IMAGEIO" enableImageIO)
