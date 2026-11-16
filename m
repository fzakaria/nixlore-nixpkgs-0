From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2_gfx: 1.0.4 -> 1.1.0, migrate to cmake
Date: Mon, 16 Nov 2026 12:46:25 +0000
Message-ID: <588995.patch.35579ccab190@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995/commits/35579ccab19027131c3b8a5efc5fabdfe694d0df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_gfx/package.nix | 41 ++++++++++++++++++----------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_gfx/package.nix b/pkgs/by-name/sd/SDL2_gfx/package.nix
index ba1eebb4773f..9ac107f9adb7 100644
--- a/pkgs/by-name/sd/SDL2_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL2_gfx/package.nix
@@ -1,25 +1,35 @@
 {
   lib,
   SDL2,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   stdenv,
   testers,
-  # Boolean flags
-  enableMmx ? stdenv.hostPlatform.isx86,
-  enableSdltest ? (!stdenv.hostPlatform.isDarwin),
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2_gfx";
-  version = "1.0.4";
+  version = "1.1.0";
 
-  src = fetchurl {
-    url = "http://www.ferzkopp.net/Software/SDL2_gfx/SDL2_gfx-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Y+DgGt3tyd8vhbk6JI8G6KBK/6AUqDXC6jS/405XYmI=";
+  src = fetchFromGitHub {
+    tag = "v${finalAttrs.version}";
+    repo = "SDL2_gfx";
+    owner = "ferzkopp";
+    hash = "sha256-17HgBM58y4nah310uXcMLn9df2YUqjAdKWNc2m34gjA=";
   };
 
+  # upstream is silly
+  postPatch = ''
+    substituteInPlace cmake/SDL2_gfx.pc.in \
+      --replace-fail '=''${prefix}/@CMAKE_INSTALL_LIBDIR@' '=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail '=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' '=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    cmake
     SDL2
     pkg-config
   ];
@@ -33,13 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  # Missing 'sincos()' implementation fails linking projects
-  # like 'freeciv_sdl2'.
-  env.NIX_LDFLAGS = "-lm";
-
-  configureFlags = [
-    (lib.enableFeature enableMmx "mmx")
-    (lib.enableFeature enableSdltest "sdltest")
+  cmakeFlags = [
+    (lib.cmakeBool "SDL2GFX_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "SDL2GFX_STATIC" stdenv.hostPlatform.isStatic)
+    (lib.cmakeBool "SDL2GFX_DEMOS" false)
+    (lib.cmakeBool "SDL2GFX_BENCH" false)
+    (lib.cmakeBool "SDL2GFX_DOCS" false) # somewhat broken
+    (lib.cmakeBool "SDL2GFX_TESTS" false) # needs SDL2::SDL2test
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
 
   strictDeps = true;
