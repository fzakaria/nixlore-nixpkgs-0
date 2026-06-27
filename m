From: "KaiStarkk" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: use non-EGL GLEW
Date: Sat, 27 Jun 2026 10:10:33 +0000
Message-ID: <535974.patch.76061b564f42@nixpkgs.nixlore.dev>
In-Reply-To: <535974@nixpkgs.nixlore.dev>
References: <535974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535974/commits/76061b564f421f9f9c23158c239ff6f3c7255069
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 20e6d3947fa8..861d967f5f13 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -58,6 +58,8 @@ let
           "--enable-secretstore"
         ];
       });
+
+  glew' = glew.override { enableEGL = false; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "orca-slicer";
@@ -98,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     ffmpeg
     gcc-unwrapped
-    glew
+    glew'
     glfw
     glib
     glib-networking
@@ -213,7 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "$out/lib:${
         lib.makeLibraryPath [
-          glew
+          glew'
         ]
       }"
       --set WEBKIT_DISABLE_COMPOSITING_MODE 1
