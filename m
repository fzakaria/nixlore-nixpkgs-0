From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3-image: 3.2.4 -> 3.2.6
Date: Thu, 01 Jan 2026 10:58:48 +0000
Message-ID: <475844.r3621779828@nixpkgs.nixlore.dev>
In-Reply-To: <475844@nixpkgs.nixlore.dev>
References: <475844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475844#pullrequestreview-3621779828
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look sane.
Upstream mostly bumped vendor deps, which doesn't affect us - we devendor all the things.

While going through all the deps, i found upstream sdl3 having optional support for jxl, which we do not enable. Enabling jxl support isn't terribly difficult:
```diff
diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index eb318ef2fdd1..f3e1f37e8d02 100644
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
@@ -64,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SDLIMAGE_BACKEND_IMAGEIO" enableImageIO)
     # enable tests
     (lib.cmakeBool "SDLIMAGE_TESTS" enableTests)
+    (lib.cmakeBool "SDLIMAGE_JXL" true)
   ];
 
   passthru.updateScript = nix-update-script {
```

This is currently default-disabled: https://github.com/libsdl-org/SDL_image/blob/a6f4d44411018eb701b3a6f4ac3070b8fca09d50/CMakeLists.txt#L118, but jpegXL occasionally pops up and the dependency isn't really expensive.
