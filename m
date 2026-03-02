From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: only build GLX on darwin when targetting x11
Date: Mon, 02 Mar 2026 20:39:45 +0000
Message-ID: <495951.patch.7100ac2deebe@nixpkgs.nixlore.dev>
In-Reply-To: <495951@nixpkgs.nixlore.dev>
References: <495951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495951/commits/7100ac2deebef13452f3ec1ae2dd757953393386
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps X11 support by default but makes it easy to
remove any X11 dependencies when just wanting KosmicKrisp
on darwin.
---
 pkgs/development/libraries/mesa/darwin.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index 5e7743f117b6..c52ce1f0e251 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -45,6 +45,7 @@
 
 let
   common = import ./common.nix { inherit lib fetchFromGitLab; };
+  withGLX = lib.elem "x11" eglPlatforms;
 in
 stdenv.mkDerivation {
   inherit (common)
@@ -90,12 +91,14 @@ stdenv.mkDerivation {
     python3Packages.python # for shebang
     spirv-llvm-translator
     spirv-tools
+    zlib
+  ]
+  ++ lib.optionals withGLX [
     libx11
     libxext
     libxfixes
     libxcb
     libxshmfence
-    zlib
   ];
 
   mesonAutoFeatures = "disabled";
@@ -121,6 +124,10 @@ stdenv.mkDerivation {
     (lib.mesonEnable "shared-llvm" true)
     (lib.mesonEnable "spirv-tools" true)
 
+    # Mesa OpenGL can't be built without GLX on darwin
+    (lib.mesonBool "opengl" withGLX)
+  ]
+  ++ lib.optionals withGLX [
     # Needed for Apple GLX support
     (lib.mesonOption "glx" "dri")
   ];
