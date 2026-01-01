From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sdl3-image: disable avif on darwin
Date: Thu, 01 Jan 2026 09:58:39 +0000
Message-ID: <475844.patch.74cb5fc92e99@nixpkgs.nixlore.dev>
In-Reply-To: <475844@nixpkgs.nixlore.dev>
References: <475844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475844/commits/74cb5fc92e994eeefa805e736cf78e9c7521d084
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-image/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index a4f2ca869fcd..c765a02c6b9f 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -47,9 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     sdl3
     libtiff
     libwebp
-    libavif
     libjxl
   ]
+  ++ (lib.optional (!stdenv.hostPlatform.isDarwin) libavif)
   ++ (lib.optionals (!enableSTB) [
     libpng
     libjpeg
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SDLIMAGE_TESTS" enableTests)
     # enable jxl
     (lib.cmakeBool "SDLIMAGE_JXL" true)
+    # disable avif on darwin (see https://github.com/NixOS/nixpkgs/issues/400910)
+    (lib.cmakeBool "SDLIMAGE_AVIF" (!stdenv.hostPlatform.isDarwin))
   ];
 
   passthru.updateScript = nix-update-script {
