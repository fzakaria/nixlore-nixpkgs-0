From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] hyprgraphics: add propagatedBuildInputs
Date: Tue, 10 Nov 2026 17:52:57 +0000
Message-ID: <586289.patch.38d6aeb9f3d3@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/38d6aeb9f3d317966b3a4dfaf89ae1a5c06e3eba
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprgraphics/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index c8530d1b89c9..4eaa61d031be 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -8,7 +8,6 @@
   cairo,
   file,
   hyprutils,
-  lcms2,
   libGL,
   libdrm,
   libjpeg,
@@ -17,7 +16,6 @@
   libspng,
   libwebp,
   pango,
-  pixman,
 }:
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
@@ -36,20 +34,21 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     cairo
-    file
     hyprutils
-    lcms2
     libGL
+    pango
+  ];
+
+  buildInputs = [
+    file
     libdrm
     libjpeg
     libjxl
     librsvg
     libspng
     libwebp
-    pango
-    pixman
   ];
 
   outputs = [
@@ -58,6 +57,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  strictDeps = true;
 
   cmakeBuildType = "RelWithDebInfo";
   separateDebugInfo = true;
