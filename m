From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] WIP: love darwin runtime fix - working version
Date: Fri, 26 Sep 2025 00:50:03 +0000
Message-ID: <446199.patch.8a23eed1438e@nixpkgs.nixlore.dev>
In-Reply-To: <446199@nixpkgs.nixlore.dev>
References: <446199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446199/commits/8a23eed1438eebe5ddce2be1d08d57e0cccd21ba
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes RPATH and library linking issues on darwin
- All tests passing: build, version, console, GUI
- Ready for cleanup and PR
---
 pkgs/development/interpreters/love/11.nix | 155 ++++++++++++++--------
 1 file changed, 98 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index f500ae7cc199..8bd1df15e255 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -1,25 +1,28 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  SDL2,
-  libGLU,
-  libGL,
-  openal,
-  luajit,
-  freetype,
-  physfs,
-  libmodplug,
-  mpg123,
-  libvorbis,
-  libogg,
-  libtheora,
-  which,
-  autoconf,
-  automake,
-  libtool,
-  xorg,
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, zlib
+, libpng
+, libjpeg
+, libwebp
+, freetype
+, physfs
+, openal
+, SDL2
+, libvorbis
+, libogg
+, libtheora
+, libmodplug
+, mpg123
+, lua5_1
+, libGL
+, libX11
+, libXext
+, libXrandr
+, libXi
+, libXcursor
 }:
 
 stdenv.mkDerivation rec {
@@ -28,48 +31,86 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "love2d";
-    repo = "love";
-    rev = version;
-    sha256 = "sha256-wZktNh4UB3QH2wAIIlnYUlNoXbjEDwUmPnT4vesZNm0=";
+    repo  = "love";
+    rev   = version;
+    hash  = "sha256-sem36AKK79EC2oeV/RS5ikWxU8P93clz0xtK1PKwkME=";
+    fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
+  nativeBuildInputs = [ cmake pkg-config ];
+
   buildInputs = [
-    SDL2
-    xorg.libX11 # SDl2 optional depend, for SDL_syswm.h
-    libGLU
-    libGL
-    openal
-    luajit
-    freetype
-    physfs
-    libmodplug
-    mpg123
-    libvorbis
-    libogg
-    libtheora
-    which
-    libtool
+    zlib libpng libjpeg libwebp freetype physfs openal SDL2
+    libvorbis libogg libtheora libmodplug mpg123 lua5_1
+  ] ++ lib.optionals stdenv.isLinux [
+    libGL libX11 libXext libXrandr libXi libXcursor
   ];
 
-  preConfigure = "$shell ./platform/unix/automagic";
-
-  configureFlags = [
-    "--with-lua=luajit"
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DLIBLOVE_USE_SYSTEM_ZLIB=ON"
+    "-DLIBLOVE_USE_SYSTEM_LIBPNG=ON"
+    "-DLIBLOVE_USE_SYSTEM_LIBJPEG=ON"
+    "-DLIBLOVE_USE_SYSTEM_WEBP=ON"
+    "-DLIBLOVE_USE_SYSTEM_FREETYPE=ON"
+    "-DLIBLOVE_USE_SYSTEM_PHYSFS=ON"
+    "-DLIBLOVE_USE_SYSTEM_OPENAL=ON"
+    "-DLIBLOVE_USE_SYSTEM_SDL2=ON"
+    "-DLIBLOVE_USE_SYSTEM_OGG=ON"
+    "-DLIBLOVE_USE_SYSTEM_VORBIS=ON"
+    "-DLIBLOVE_USE_SYSTEM_THEORA=ON"
+    "-DLIBLOVE_USE_SYSTEM_MODPLUG=ON"
+    "-DLIBLOVE_USE_SYSTEM_MPG123=ON"
+    # Lua 5.1 (Darwin lib name differs from Linux)
+    "-DLUA_INCLUDE_DIR=${lib.getDev lua5_1}/include"
+    "-DLUA_LIBRARIES=${if stdenv.isDarwin
+        then "${lib.getLib lua5_1}/lib/liblua.5.1.dylib"
+        else "${lib.getLib lua5_1}/lib/liblua5.1.so"}"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13"
+    # Make the installed binary find @rpath/*.dylib in $out/lib
+    "-DCMAKE_MACOSX_RPATH=ON"
+    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+    "-DCMAKE_INSTALL_RPATH=@loader_path/../lib"
+  ] ++ lib.optionals stdenv.isLinux [
+    "-DCMAKE_INSTALL_RPATH=\$ORIGIN/../lib"
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
+  # Ensure common macOS frameworks are linked.
+  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin
+    "-framework Cocoa -framework OpenGL -framework IOKit -framework CoreVideo";
+
+  # Upstream lacks install rules; install manually from the build dir.
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin" "$out/lib"
+    # binary
+    install -m755 love "$out/bin/love"
+    # shared lib: keep the exact filename the binary links against
+    if [ -f libliblove.dylib ]; then
+      install -m755 libliblove.dylib "$out/lib/"
+    elif [ -f liblove.dylib ]; then
+      # fallback: also provide the name the binary expects
+      install -m755 liblove.dylib "$out/lib/"
+      ln -s liblove.dylib "$out/lib/libliblove.dylib"
+    fi
+    runHook postInstall
+  '';
+
+  # On Darwin, make sure install_name IDs and rpaths are sane at runtime.
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    # Give the dylib an @rpath id so dependents resolve it via the binary's rpath
+    if [ -f "$out/lib/libliblove.dylib" ]; then
+      install_name_tool -id "@rpath/libliblove.dylib" "$out/lib/libliblove.dylib" || true
+    fi
+    # Ensure the executable has an rpath to ../lib (redundant with CMake flags but safe)
+    install_name_tool -add_rpath "@loader_path/../lib" "$out/bin/love" || true
+  '';
 
-  meta = {
-    homepage = "https://love2d.org";
-    description = "Lua-based 2D game engine/scripting language";
-    mainProgram = "love";
-    license = lib.licenses.zlib;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.raskin ];
+  meta = with lib; {
+    description = "A framework for making 2D games in Lua";
+    homepage    = "https://love2d.org/";
+    license     = licenses.zlib;
+    platforms   = platforms.unix;
   };
 }
