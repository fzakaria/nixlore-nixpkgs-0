From: "Vladislav Glagolev" <glagol15@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coin3d: fix runtime discovery of required libs
Date: Wed, 28 Oct 2026 20:07:47 +0000
Message-ID: <580217.patch.d6b6ed934046@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217/commits/d6b6ed934046ac514ff201c4ff5ece1eda2d4969
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add GLU, FreeType, and Fontconfig to libCoin's Linux runtime search path after RPATH shrinking.
This fixes FreeCAD's draft text rendering issue in 3D View.

Assisted-by: Copilot <223556219+Copilot@users.noreply.github.com> (GPT-6.1 Sol)
---
 pkgs/by-name/co/coin3d/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index e6631df9b49d..571e89163e28 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   boost,
   cmake,
+  fontconfig,
+  freetype,
   libGL,
   libGLU,
   libx11,
@@ -25,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
+    fontconfig
+    freetype
     libGL
     libGLU
     expat
@@ -35,6 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_EXTERNAL_EXPAT" true)
   ];
 
+  postFixup =
+    lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.hasSharedLibraries)
+      ''
+        patchelf --add-rpath ${
+          lib.makeLibraryPath [
+            libGLU
+            freetype
+            fontconfig
+          ]
+        } "$out/lib/libCoin.so"
+      '';
+
   meta = {
     homepage = "https://github.com/coin3d/coin";
     description = "High-level, retained-mode toolkit for effective 3D graphics development";
