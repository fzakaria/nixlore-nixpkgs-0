From: "Gregor Burger" <gregor.burger@bhs-technologies.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libwebp: fix mingw build
Date: Wed, 18 Mar 2026 10:03:39 +0000
Message-ID: <500981.patch.b23840cb1dde@nixpkgs.nixlore.dev>
In-Reply-To: <500981@nixpkgs.nixlore.dev>
References: <500981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500981/commits/b23840cb1dde859a5c0ec27a14d6805c92b3d296
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable building binaries as they don't compile. Following msys2
packaging here https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-libwebp/PKGBUILD#L58
---
 pkgs/by-name/li/libwebp/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
index ba0c095a593d..7a685f8c784c 100644
--- a/pkgs/by-name/li/libwebp/package.nix
+++ b/pkgs/by-name/li/libwebp/package.nix
@@ -58,13 +58,21 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     (lib.cmakeBool "WEBP_USE_THREAD" threadingSupport)
-    (lib.cmakeBool "WEBP_BUILD_VWEBP" openglSupport)
-    (lib.cmakeBool "WEBP_BUILD_IMG2WEBP" (pngSupport || jpegSupport || tiffSupport))
-    (lib.cmakeBool "WEBP_BUILD_GIF2WEBP" gifSupport)
+    (lib.cmakeBool "WEBP_BUILD_VWEBP" (openglSupport && !stdenv.hostPlatform.isMinGW))
+    (lib.cmakeBool "WEBP_BUILD_IMG2WEBP" (
+      (pngSupport || jpegSupport || tiffSupport) && !stdenv.hostPlatform.isMinGW
+    ))
+    (lib.cmakeBool "WEBP_BUILD_GIF2WEBP" (gifSupport && !stdenv.hostPlatform.isMinGW))
     (lib.cmakeBool "WEBP_BUILD_ANIM_UTILS" false) # Not installed
     (lib.cmakeBool "WEBP_BUILD_EXTRAS" false) # Not installed
     (lib.cmakeBool "WEBP_ENABLE_SWAP_16BIT_CSP" swap16bitcspSupport)
     (lib.cmakeBool "WEBP_BUILD_LIBWEBPMUX" libwebpmuxSupport)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    (lib.cmakeBool "WEBP_BUILD_CWEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_DWEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_WEBPINFO" false)
+    (lib.cmakeBool "WEBP_BUILD_WEBPMUX" false)
   ];
 
   nativeBuildInputs = [ cmake ];
