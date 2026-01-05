From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] sdl3-image: enable jxl
Date: Mon, 05 Jan 2026 21:00:21 +0000
Message-ID: <477278.patch.bb7c6378101b@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/bb7c6378101ba62f9a2d3ab942d177d7c8ac334a
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 014f8bf1d4cddd216629f97c6639771bf9ac7ad7)
---
 pkgs/by-name/sd/sdl3-image/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index eb318ef2fdd1..a4f2ca869fcd 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -10,6 +10,7 @@
   validatePkgConfig,
   libpng,
   libjpeg,
+  libjxl,
   nix-update-script,
   # Boolean flags
   enableTests ? true,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     libwebp
     libavif
+    libjxl
   ]
   ++ (lib.optionals (!enableSTB) [
     libpng
@@ -64,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SDLIMAGE_BACKEND_IMAGEIO" enableImageIO)
     # enable tests
     (lib.cmakeBool "SDLIMAGE_TESTS" enableTests)
+    # enable jxl
+    (lib.cmakeBool "SDLIMAGE_JXL" true)
   ];
 
   passthru.updateScript = nix-update-script {
