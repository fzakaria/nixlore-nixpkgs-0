From: "stackcoder" <stackcoder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: add rav1e support for AVIF encoding
Date: Thu, 30 Apr 2026 22:10:18 +0000
Message-ID: <515208.patch.c5280d49eeb7@nixpkgs.nixlore.dev>
In-Reply-To: <515208@nixpkgs.nixlore.dev>
References: <515208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515208/commits/c5280d49eeb76998c1fddc98f679c8b1f84997d9
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index c778d78d66a7..ccee4e96e5fa 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -15,6 +15,7 @@
   gdk-pixbuf,
   makeWrapper,
   gtest,
+  rav1e,
 }:
 
 let
@@ -56,7 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
-    "-DAVIF_CODEC_AOM=SYSTEM" # best encoder (slow but small)
+    "-DAVIF_CODEC_AOM=SYSTEM" # reference encoder (slow but small)
+    "-DAVIF_CODEC_RAV1E=SYSTEM" # advanced encoder (required for large images)
     "-DAVIF_CODEC_DAV1D=SYSTEM" # best decoder (fast)
     "-DAVIF_BUILD_APPS=ON"
     "-DAVIF_BUILD_GDK_PIXBUF=ON"
@@ -87,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     dav1d
     libaom
     libyuv
+    rav1e
   ];
 
   env.PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = gdkPixbufModuleDir;
