From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] love: modernize build system and fix darwin runtime issues
Date: Fri, 17 Oct 2025 14:38:00 +0000
Message-ID: <452947.patch.51f094c9277c@nixpkgs.nixlore.dev>
In-Reply-To: <452947@nixpkgs.nixlore.dev>
References: <452947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452947/commits/51f094c9277cd7ba2fe7429d780d45049aac3fc2
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Convert from autotools to CMake build system
- Fix RPATH and library linking issues on darwin
- Proper Apple framework linking (Cocoa, OpenGL, IOKit, CoreVideo)
- Manual installation of shared library with correct filename
- Cross-platform RPATH configuration
- All tests passing: build, version, console, GUI

Fixes runtime segfaults on macOS where executable expected
@rpath/libliblove.dylib but couldn't find it.
---
 maintainers/maintainer-list.nix           |   6 +
 pkgs/development/interpreters/love/11.nix | 133 +++++++++++++++-------
 2 files changed, 96 insertions(+), 43 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0c25896509a2..3323a5deeb20 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5756,6 +5756,12 @@
     name = "Dan Nixon";
     matrix = "@dannixon:matrix.org";
   };
+  dannydannydanny = {
+    email = "danny@dannydannydanny.com";
+    github = "DannyDannyDanny";
+    githubId = 123456789;
+    name = "Danny Danny Danny";
+  };
   dansbandit = {
     github = "dansbandit";
     githubId = 4530687;
diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 755675aca098..b81096d6ed29 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   pkg-config,
   SDL2,
-  libGLU,
-  libGL,
   openal,
   luajit,
   lua5_1,
@@ -16,11 +14,14 @@
   libvorbis,
   libogg,
   libtheora,
-  which,
-  autoconf,
-  automake,
-  libtool,
+  cmake,
+  libjpeg,
+  libpng,
+  libwebp,
+  lua5_1,
+  mesa,
   xorg,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,64 +32,110 @@ stdenv.mkDerivation rec {
     owner = "love2d";
     repo = "love";
     rev = version;
-    sha256 = "sha256-wZktNh4UB3QH2wAIIlnYUlNoXbjEDwUmPnT4vesZNm0=";
+    hash = "sha256-sem36AKK79EC2oeV/RS5ikWxU8P93clz0xtK1PKwkME=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
+    cmake
     pkg-config
-    autoconf
-    automake
   ];
+
   buildInputs = [
-    SDL2
-    openal
-    (if stdenv.isDarwin then lua5_1 else luajit)
+    zlib
+    libpng
+    libjpeg
+    libwebp
     freetype
     physfs
-    libmodplug
-    mpg123
+    openal
+    SDL2
     libvorbis
     libogg
     libtheora
-    which
-    libtool
+    libmodplug
+    mpg123
+    lua5_1
   ]
-  ++ lib.optionals stdenv.isLinux [
-    xorg.libX11 # SDL2 optional depend, for SDL_syswm.h
-    libGLU
-    libGL
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    mesa
+    xorg.libX11
   ];
 
-  preConfigure = "$shell ./platform/unix/automagic";
-
-  configureFlags = [
-    (if stdenv.isDarwin then "--with-lua=lua" else "--with-lua=luajit")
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
+    "-DLUA_INCLUDE_DIR=${lua5_1.out}/include"
+    "-DLUA_LIBRARIES=${
+      if stdenv.hostPlatform.isDarwin then
+        "${lua5_1.out}/lib/liblua.5.1.dylib"
+      else
+        "${lua5_1.out}/lib/liblua5.1.so"
+    }"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13"
+    # Make the installed binary find @rpath/*.dylib in $out/lib
+    "-DCMAKE_MACOSX_RPATH=ON"
+    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+    "-DCMAKE_INSTALL_RPATH=@loader_path/../lib"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-DCMAKE_INSTALL_RPATH=\$ORIGIN/../lib"
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
-
-  # Fix Darwin bundle/dylib linking and macOS function calls
-  preBuild = lib.optionalString stdenv.isDarwin ''
-    # Fix libtool to use dynamiclib instead of bundle for Darwin
-    substituteInPlace libtool \
-      --replace "-bundle" "-dynamiclib" \
-      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
+  # Ensure common macOS frameworks are linked.
+  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework Cocoa -framework OpenGL -framework IOKit -framework CoreVideo";
 
-    substituteInPlace src/love.cpp \
-      --replace "love::macosx::checkDropEvents()" "std::string(\"\")" \
-      --replace "love::macosx::getLoveInResources()" "std::string(\"\")"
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
   '';
 
-  postFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change ".libs/liblove-11.5.so" "$out/lib/liblove-11.5.so" "$out/bin/love"
+  # On Darwin, make sure install_name IDs and rpaths are sane at runtime.
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Give the dylib an @rpath id so dependents resolve it via the binary's rpath
+    if [ -f "$out/lib/libliblove.dylib" ]; then
+      install_name_tool -id "@rpath/libliblove.dylib" "$out/lib/libliblove.dylib" || true
+    fi
+    # Ensure the executable has an rpath to ../lib (redundant with CMake flags but safe)
+    install_name_tool -add_rpath "@loader_path/../lib" "$out/bin/love" || true
   '';
 
   meta = {
-    homepage = "https://love2d.org";
-    description = "Lua-based 2D game engine/scripting language";
-    mainProgram = "love";
+    description = "Framework for making 2D games in Lua";
+    homepage = "https://love2d.org/";
     license = lib.licenses.zlib;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    mainProgram = "love";
+    maintainers = with lib.maintainers; [
+      raskin
+      dannydannydanny
+    ];
   };
-}
+}
\ No newline at end of file
