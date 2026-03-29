From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: use ffmpeg_7 instead of ffmpeg_8
Date: Sun, 29 Mar 2026 14:24:57 +0000
Message-ID: <504702.patch.6279ce386d32@nixpkgs.nixlore.dev>
In-Reply-To: <504702@nixpkgs.nixlore.dev>
References: <504702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504702/commits/6279ce386d328a315235df042c9c0af9a23406e2
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes vaapi error messages, as ALVR uses ffmpeg 6, but ffmpeg 7 works
fine based on testing.
---
 pkgs/by-name/al/alvr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index c564fe2f7e34..6de02465903e 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -11,7 +11,7 @@
   brotli,
   bzip2,
   celt,
-  ffmpeg,
+  ffmpeg_7,
   gmp,
   jack2,
   lame,
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   patches = [
     (replaceVars ./fix-finding-libs.patch {
-      ffmpeg = lib.getDev ffmpeg;
+      ffmpeg = lib.getDev ffmpeg_7;
       x264 = lib.getDev x264;
     })
   ];
@@ -107,7 +107,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     brotli
     bzip2
     celt
-    ffmpeg
+    ffmpeg_7
     gmp
     jack2
     lame
