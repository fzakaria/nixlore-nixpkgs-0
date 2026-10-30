From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] love_0_10: Use Lua 5.1 when LuaJIT is unavailable
Date: Fri, 30 Oct 2026 15:58:10 +0000
Message-ID: <581032.patch.1adbeaba5044@nixpkgs.nixlore.dev>
In-Reply-To: <581032@nixpkgs.nixlore.dev>
References: <581032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581032/commits/1adbeaba50449c45f09e843be0194cbba5fbc83f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/love_0_10/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/love_0_10/package.nix b/pkgs/by-name/lo/love_0_10/package.nix
index fe0375b5e35c..65df1cdb8115 100644
--- a/pkgs/by-name/lo/love_0_10/package.nix
+++ b/pkgs/by-name/lo/love_0_10/package.nix
@@ -7,6 +7,7 @@
   libGLU,
   libGL,
   openal,
+  lua5_1,
   luajit,
   freetype,
   physfs,
@@ -20,6 +21,7 @@
   automake,
   libtool,
   libx11,
+  withLuajit ? lib.meta.availableOn stdenv.hostPlatform luajit,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +46,7 @@ stdenv.mkDerivation rec {
     libGLU
     libGL
     openal
-    luajit
+    (if withLuajit then luajit else lua5_1)
     freetype
     physfs
     libmodplug
@@ -59,10 +61,10 @@ stdenv.mkDerivation rec {
   preConfigure = "$shell ./platform/unix/automagic";
 
   configureFlags = [
-    "--with-lua=luajit"
+    (lib.strings.withFeatureAs true "lua" (if withLuajit then "luajit" else "lua"))
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
+  env.NIX_CFLAGS_COMPILE = lib.optionalString withLuajit "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
 
   meta = {
     homepage = "https://love2d.org";
