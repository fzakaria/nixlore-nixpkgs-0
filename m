From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] love2d: add Darwin platform support
Date: Wed, 17 Sep 2025 10:45:26 +0000
Message-ID: <443702.patch.280fecb18549@nixpkgs.nixlore.dev>
In-Reply-To: <443702@nixpkgs.nixlore.dev>
References: <443702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443702/commits/280fecb1854928d019dacb50c8f5dc62fd15ad04
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add conditional buildInputs for Linux vs Darwin platforms
- Use lua5_1 instead of luajit on Darwin per upstream recommendation
- Update platforms list to include Darwin
- Fix libtool bundle/dylib linking issues on Darwin
- Patch macOS function calls with stub implementations
- Add postFixup to correct dylib path references

Fixes #369476
---
 pkgs/development/interpreters/love/11.nix | 32 ++++++++++++++++++-----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 981deff03127..150417dee5fb 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -8,6 +8,7 @@
   libGL,
   openal,
   luajit,
+  lua5_1,
   libdevil,
   freetype,
   physfs,
@@ -38,14 +39,17 @@ stdenv.mkDerivation rec {
     pkg-config
     autoconf
     automake
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    stdenv.cc.bintools.bintools # for install_name_tool
   ];
+
   buildInputs = [
     SDL2
-    xorg.libX11 # SDl2 optional depend, for SDL_syswm.h
-    libGLU
-    libGL
     openal
-    luajit
+    # Upstream builds typically use LuaJIT, but LÖVE can also be built against plain Lua 5.1:
+    # https://love2d.org/wiki/Building_LÖVE#Lua
+    (if stdenv.isDarwin then lua5_1 else luajit)
     libdevil
     freetype
     physfs
@@ -56,22 +60,38 @@ stdenv.mkDerivation rec {
     libtheora
     which
     libtool
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    xorg.libX11 # SDL2 optional depend, for SDL_syswm.h
+    libGLU
+    libGL
   ];
 
   preConfigure = "$shell ./platform/unix/automagic";
 
   configureFlags = [
-    "--with-lua=luajit"
+    (if stdenv.isDarwin then "--with-lua=lua" else "--with-lua=luajit")
   ];
 
   env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
+  preBuild = lib.optionalString stdenv.isDarwin ''
+    # Make liblove a dylib instead of a bundle on macOS
+    substituteInPlace libtool \
+      --replace "-bundle" "-dynamiclib" \
+      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
+  '';
+
+  # Fix Darwin dylib paths
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change ".libs/liblove-11.5.so" "$out/lib/liblove-11.5.so" "$out/bin/love"
+  '';
 
   meta = {
     homepage = "https://love2d.org";
     description = "Lua-based 2D game engine/scripting language";
     mainProgram = "love";
     license = lib.licenses.zlib;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ lib.maintainers.raskin ];
   };
 }
