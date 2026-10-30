From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] love_11: Use Lua 5.1 when LuaJIT is unavailable
Date: Fri, 30 Oct 2026 15:58:09 +0000
Message-ID: <581032.patch.dfd8c8a1ba91@nixpkgs.nixlore.dev>
In-Reply-To: <581032@nixpkgs.nixlore.dev>
References: <581032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581032/commits/dfd8c8a1ba91df161cf5c1c272a89e6fd3898963
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/love_11/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/love_11/package.nix b/pkgs/by-name/lo/love_11/package.nix
index 4c66e0ad08b1..272cba29a128 100644
--- a/pkgs/by-name/lo/love_11/package.nix
+++ b/pkgs/by-name/lo/love_11/package.nix
@@ -7,6 +7,7 @@
   libGLU,
   libGL,
   openal,
+  lua5_1,
   luajit,
   freetype,
   physfs,
@@ -19,6 +20,7 @@
   libtool,
   libx11,
   cmake,
+  withLuajit ? lib.meta.availableOn stdenv.hostPlatform luajit,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     openal
-    luajit
+    (if withLuajit then luajit else lua5_1)
     freetype
     physfs
     libmodplug
@@ -63,10 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") # Required by LÖVE's CMakeLists.txt
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true) # Don't include build directory in RPATH
     (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_RPATH" true) # Use install RPATH even during build
-    (lib.cmakeBool "LOVE_JIT" true) # Enable LuaJIT support even though it is warned about for Apple
+    (lib.cmakeBool "LOVE_JIT" withLuajit) # Enable LuaJIT support even though it is warned about for Apple
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
+  env.NIX_CFLAGS_COMPILE = lib.optionalString withLuajit "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
 
   # CMake doesn't define install target for LÖVE, so install manually
   installPhase = ''
