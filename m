From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] love2d: add Darwin platform support
Date: Sat, 20 Sep 2025 10:56:28 +0000
Message-ID: <444598.patch.72f4f1c4c15c@nixpkgs.nixlore.dev>
In-Reply-To: <444598@nixpkgs.nixlore.dev>
References: <444598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444598/commits/72f4f1c4c15c32041c8a9559fecb3269f2a27681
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
 pkgs/development/interpreters/love/11.nix | 29 ++++++++++++++++++-----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 981deff03127..31a074e5ebab 100644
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
@@ -41,11 +42,8 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     SDL2
-    xorg.libX11 # SDl2 optional depend, for SDL_syswm.h
-    libGLU
-    libGL
     openal
-    luajit
+    (if stdenv.isDarwin then lua5_1 else luajit)
     libdevil
     freetype
     physfs
@@ -56,22 +54,41 @@ stdenv.mkDerivation rec {
     libtheora
     which
     libtool
+  ] ++ lib.optionals stdenv.isLinux [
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
 
+  # Fix Darwin bundle/dylib linking and macOS function calls
+  preBuild = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace libtool \
+      --replace "-bundle" "-dynamiclib" \
+      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
+    
+    substituteInPlace src/love.cpp \
+      --replace "love::macosx::checkDropEvents()" "std::string(\"\")" \
+      --replace "love::macosx::getLoveInResources()" "std::string(\"\")"
+  '';
+
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change ".libs/liblove-11.5.so" "$out/lib/liblove-11.5.so" "$out/bin/love"
+  '';
+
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
