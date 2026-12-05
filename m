From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zaz: fix build on darwin
Date: Sat, 05 Dec 2026 07:47:36 +0000
Message-ID: <597835.patch.c03bc753ac0f@nixpkgs.nixlore.dev>
In-Reply-To: <597835@nixpkgs.nixlore.dev>
References: <597835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597835/commits/c03bc753ac0f5c3d6653a610f0b889e47a2c2d26
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/za/zaz/package.nix | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zaz/package.nix b/pkgs/by-name/za/zaz/package.nix
index c8eb19af1c55..1dda97080ae3 100644
--- a/pkgs/by-name/za/zaz/package.nix
+++ b/pkgs/by-name/za/zaz/package.nix
@@ -23,19 +23,39 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1r3bmwny05zzmdalxm5ah2rray0nnsg1w00r30p47q6x2lpwj8ml";
   };
 
+  postPatch = ''
+    # clang: addition of default argument on redeclaration makes this constructor a default constructor
+    substituteInPlace src/mixer.cpp \
+      --replace-fail "Mixer::Mixer(MixerMode mmode = Realtime)" "Mixer::Mixer(MixerMode mmode)"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/{common.h,ballpath.h,scene.cpp,lineeditor.cpp,textureloader.cpp} \
+      --replace-fail "<GL/gl.h>" "<OpenGL/gl.h>"
+  '';
+
   nativeBuildInputs = [
     pkg-config
   ];
   buildInputs = [
     (lib.getDev SDL)
     SDL_image
-    libgbm
     libGL
     libtheora
     libvorbis.dev
     libogg
     ftgl
     freetype
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libgbm
+  ];
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export NIX_LDFLAGS+=" -L$SDKROOT/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries"
+  '';
+
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "ac_cv_header_GL_gl_h=yes"
   ];
 
   # Fix SDL include problems
@@ -49,10 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
     "ZAZ_LIBS+=-ltheoraenc"
     "ZAZ_LIBS+=-ltheoradec"
     "ZAZ_LIBS+=-lvorbisfile"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "ZAZ_LIBS+=-lSDLmain"
+    "ZAZ_LIBS+=-Wl,-framework,Cocoa"
   ];
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Puzzle game about arranging balls in triplets, like Luxor, Zuma, or Puzzle Bobble";
     homepage = "https://zaz.sourceforge.net/";
     license = lib.licenses.gpl3;
