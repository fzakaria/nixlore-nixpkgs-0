From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xonotic-darkplaces: init at 0.8.6
Date: Tue, 19 May 2026 00:36:23 +0000
Message-ID: <521771.patch.5fb179ffcd2d@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771/commits/5fb179ffcd2d37481be76cf13ac63fd32e9cd3b2
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xonotic-darkplaces: init at 0.8.6

Assisted-by: Codex (gpt-6-luna)
---
 .../fix-build-with-c23.patch                  |  43 ++++++
 .../by-name/xo/xonotic-darkplaces/package.nix | 143 ++++++++++++++++++
 2 files changed, 186 insertions(+)
 create mode 100644 pkgs/by-name/xo/xonotic-darkplaces/fix-build-with-c23.patch
 create mode 100644 pkgs/by-name/xo/xonotic-darkplaces/package.nix

diff --git a/pkgs/by-name/xo/xonotic-darkplaces/fix-build-with-c23.patch b/pkgs/by-name/xo/xonotic-darkplaces/fix-build-with-c23.patch
new file mode 100644
index 000000000000..ce540aa92f5a
--- /dev/null
+++ b/pkgs/by-name/xo/xonotic-darkplaces/fix-build-with-c23.patch
@@ -0,0 +1,43 @@
+---
+ dpsoftrast.c | 4 ----
+ qtypes.h     | 7 +------
+ 2 files changed, 1 insertion(+), 10 deletions(-)
+
+diff --git a/dpsoftrast.c b/dpsoftrast.c
+index fff29b8..1eda341 100644
+--- a/dpsoftrast.c
++++ b/dpsoftrast.c
+@@ -10,10 +10,6 @@
+ #pragma warning(disable : 4324)
+ #endif
+
+-#ifndef __cplusplus
+-typedef qboolean bool;
+-#endif
+-
+ #define ALIGN_SIZE 16
+ #define ATOMIC_SIZE 4
+
+diff --git a/qtypes.h b/qtypes.h
+index 6c09614..e6e277b 100644
+--- a/qtypes.h
++++ b/qtypes.h
+@@ -2,14 +2,9 @@
+ #ifndef QTYPES_H
+ #define QTYPES_H
+
+-#undef true
+-#undef false
++#include <stdbool.h>
+
+-#ifndef __cplusplus
+-typedef enum qboolean_e {false, true} qboolean;
+-#else
+ typedef bool qboolean;
+-#endif
+
+ #ifndef NULL
+ #define NULL ((void *)0)
+--
+2.50.1
+
diff --git a/pkgs/by-name/xo/xonotic-darkplaces/package.nix b/pkgs/by-name/xo/xonotic-darkplaces/package.nix
new file mode 100644
index 000000000000..8cde78d67982
--- /dev/null
+++ b/pkgs/by-name/xo/xonotic-darkplaces/package.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  d0-blind-id,
+  gmp,
+  libjpeg,
+  zlib,
+  libvorbis,
+  libpng,
+  libtheora,
+  freetype,
+  curl,
+  SDL2,
+  libx11,
+  libGLU,
+  libGL,
+  libxpm,
+  libxext,
+  libxxf86vm,
+  alsa-lib,
+}:
+
+let
+  inherit (stdenv.hostPlatform) isLinux isDarwin;
+
+  engines = {
+    dedicated = "sv-release";
+  }
+  // lib.optionalAttrs (isLinux || isDarwin) {
+    sdl = "sdl-release";
+  }
+  // lib.optionalAttrs isLinux {
+    glx = "cl-release";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xonotic-darkplaces";
+  version = "0.8.6";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "xonotic";
+    repo = "darkplaces";
+    tag = "xonotic-v${finalAttrs.version}";
+    hash = "sha256-rNG9scpgwE5T7iUvzfzMUYmqM0Os8CRkIe1X54JZSRw=";
+  };
+
+  patches = [ ./fix-build-with-c23.patch ];
+
+  # The makefile invokes sdl2-config during the build.
+  nativeBuildInputs = [ SDL2 ];
+
+  postPatch = lib.optionalString isDarwin ''
+    substituteInPlace makefile.inc \
+      --replace-fail 'LDFLAGS_BSDSDL=$(LDFLAGS_UNIXCOMMON) $(LDFLAGS_UNIXSDL)' \
+        'LDFLAGS_BSDSDL=$(LDFLAGS_UNIXCOMMON) $(LDFLAGS_UNIXSDL) -framework IOKit -framework CoreFoundation'
+  '';
+
+  buildInputs = [
+    d0-blind-id
+    gmp
+    libjpeg
+    zlib
+    libvorbis
+    libpng
+    libtheora
+    freetype
+    curl
+    SDL2
+    libx11
+  ]
+  ++ lib.optionals isLinux [
+    libGLU
+    libGL
+    libxpm
+    libxext
+    libxxf86vm
+    alsa-lib
+  ];
+
+  makeFlags = [
+    # Set crypto flags as make variables so sub-makes inherit them.
+    # DP_LINK_CRYPTO=foo avoids matching "shared"/"dlopen" conditionals.
+    "DP_LINK_CRYPTO=foo"
+    "CFLAGS_CRYPTO=-DLINK_TO_CRYPTO"
+    "LIB_CRYPTO=-ld0_blind_id -lgmp"
+    "DP_LINK_CRYPTO_RIJNDAEL=shared"
+    "DP_PRELOAD_DEPENDENCIES=1"
+    # ODE physics is unused by Xonotic; when left in dlopen mode the engine
+    # resolves its symbols against itself and crashes.
+    "DP_LINK_ODE=none"
+  ];
+
+  buildFlags = builtins.attrValues engines;
+
+  # DP_MAKE_TARGET=bsd only fills in SDLCONFIG_CFLAGS/LIBS when DP_ARCH is
+  # FreeBSD, so on Darwin the SDL2 include/link flags never get set by the
+  # makefile itself; add them here instead of relying on sdl2-config, which
+  # isn't on PATH during the build anyway.
+  env = {
+    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+      [ "-I${lib.getDev d0-blind-id}/include" ]
+      ++ lib.optional isDarwin "-I${lib.getDev SDL2}/include/SDL2"
+    );
+    NIX_LDFLAGS = lib.concatStringsSep " " (
+      [ "-L${lib.getLib d0-blind-id}/lib" ]
+      ++ lib.optionals isDarwin [
+        "-L${lib.getLib SDL2}/lib"
+        "-lSDL2"
+      ]
+    );
+  }
+  // lib.optionalAttrs isDarwin {
+    DP_MAKE_TARGET = "bsd";
+    DP_SOUND_API = "COREAUDIO";
+  };
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -t $out/bin ${
+      lib.concatStringsSep " " (map (engine: "darkplaces-${engine}") (builtins.attrNames engines))
+    }
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "DarkPlaces engine built for Xonotic";
+    homepage = "https://gitlab.com/xonotic/darkplaces";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      zalakain
+      philocalyst
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "darkplaces-sdl";
+  };
+})
