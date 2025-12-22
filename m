From: "kuba" <jakub.r.pawlowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] love: fix segfault on Darwin by using CMake build
Date: Mon, 22 Dec 2025 02:58:20 +0000
Message-ID: <473150.patch.817aa4e3e590@nixpkgs.nixlore.dev>
In-Reply-To: <473150@nixpkgs.nixlore.dev>
References: <473150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473150/commits/817aa4e3e590d0b896b54ba19b353c6c15816303
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current autotools build doesn't compile src/common/macosx.mm
(macOS-specific module), leading to stubbed macOS functions that
cause segmentation faults on Darwin platforms.

This commit switches to CMake for Darwin builds, which properly
compiles the macOS module. Changes include:

- Add cmake to nativeBuildInputs on Darwin
- Use CMake configurePhase instead of autotools on Darwin
- Add custom installPhase (CMake doesn't define install target)
- Fix rpath to point to libliblove.dylib

This fix enables LÖVE to work on aarch64-darwin (Apple Silicon).

Tested on: M1 Max / macOS 15.7.3
---
 pkgs/development/interpreters/love/11.nix | 83 +++++++++++++----------
 1 file changed, 47 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 755675aca098..182119f2cb2f 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -21,6 +21,7 @@
   automake,
   libtool,
   xorg,
+  cmake,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,53 +35,63 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wZktNh4UB3QH2wAIIlnYUlNoXbjEDwUmPnT4vesZNm0=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    SDL2
-    openal
-    (if stdenv.isDarwin then lua5_1 else luajit)
-    freetype
-    physfs
-    libmodplug
-    mpg123
-    libvorbis
-    libogg
-    libtheora
-    which
-    libtool
-  ]
-  ++ lib.optionals stdenv.isLinux [
-    xorg.libX11 # SDL2 optional depend, for SDL_syswm.h
-    libGLU
-    libGL
-  ];
+  nativeBuildInputs =
+    [ pkg-config ]
+    ++ lib.optionals stdenv.isDarwin [ cmake ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      autoconf
+      automake
+    ];
+  buildInputs =
+    [
+      SDL2
+      openal
+      (if stdenv.isDarwin then lua5_1 else luajit)
+      freetype
+      physfs
+      libmodplug
+      mpg123
+      libvorbis
+      libogg
+      libtheora
+      which
+      libtool
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      xorg.libX11 # SDL2 optional depend, for SDL_syswm.h
+      libGLU
+      libGL
+    ];
 
-  preConfigure = "$shell ./platform/unix/automagic";
+  preConfigure = lib.optionalString (!stdenv.isDarwin) "$shell ./platform/unix/automagic";
 
   configureFlags = [
     (if stdenv.isDarwin then "--with-lua=lua" else "--with-lua=luajit")
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
+  # Use CMake on Darwin to build macOS-specific module (src/common/macosx.mm)
+  # Autotools build doesn't compile this file, leading to stubbed functions and segfaults
+  configurePhase = lib.optionalString stdenv.isDarwin ''
+    mkdir -p build
+    cd build
+    cmake .. \
+      -DCMAKE_INSTALL_PREFIX=$out \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DCMAKE_POLICY_VERSION_MINIMUM=3.5
+  '';
 
-  # Fix Darwin bundle/dylib linking and macOS function calls
-  preBuild = lib.optionalString stdenv.isDarwin ''
-    # Fix libtool to use dynamiclib instead of bundle for Darwin
-    substituteInPlace libtool \
-      --replace "-bundle" "-dynamiclib" \
-      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
+  env.NIX_CFLAGS_COMPILE = "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
 
-    substituteInPlace src/love.cpp \
-      --replace "love::macosx::checkDropEvents()" "std::string(\"\")" \
-      --replace "love::macosx::getLoveInResources()" "std::string(\"\")"
+  # CMake doesn't define install target for LÖVE, so install manually on Darwin
+  installPhase = lib.optionalString stdenv.isDarwin ''
+    mkdir -p $out/bin $out/lib
+    cp love $out/bin/
+    cp libliblove.dylib $out/lib/
   '';
 
   postFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change ".libs/liblove-11.5.so" "$out/lib/liblove-11.5.so" "$out/bin/love"
+    # Fix rpath so love binary can find libliblove.dylib
+    install_name_tool -change "@rpath/libliblove.dylib" "$out/lib/libliblove.dylib" "$out/bin/love"
   '';
 
   meta = {
