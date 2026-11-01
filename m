From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fteqw, fteqw-dedicated, fteqcc: move to by-name
Date: Sun, 01 Nov 2026 09:43:07 +0000
Message-ID: <581678.patch.7418683d1f77@nixpkgs.nixlore.dev>
In-Reply-To: <581678@nixpkgs.nixlore.dev>
References: <581678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581678/commits/7418683d1f7760874226a8f0fac2729dabc22be2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pkgs/games/fteqw to pkgs/by-name/ft/fteqw. The set in default.nix
is split up: fteqw becomes package.nix, and fteqw-dedicated and fteqcc
get their own files there, called from all-packages.nix. All three
still share generic.nix.

No rebuilds: all three derivations are unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ft/fteqw/fteqcc.nix          |  22 +++++
 pkgs/by-name/ft/fteqw/fteqw-dedicated.nix |  30 ++++++
 pkgs/by-name/ft/fteqw/generic.nix         |  70 ++++++++++++++
 pkgs/by-name/ft/fteqw/package.nix         |  66 ++++++++++++++
 pkgs/games/fteqw/default.nix              | 106 ----------------------
 pkgs/games/fteqw/generic.nix              |  70 --------------
 pkgs/top-level/all-packages.nix           |   8 +-
 7 files changed, 191 insertions(+), 181 deletions(-)
 create mode 100644 pkgs/by-name/ft/fteqw/fteqcc.nix
 create mode 100644 pkgs/by-name/ft/fteqw/fteqw-dedicated.nix
 create mode 100644 pkgs/by-name/ft/fteqw/generic.nix
 create mode 100644 pkgs/by-name/ft/fteqw/package.nix
 delete mode 100644 pkgs/games/fteqw/default.nix
 delete mode 100644 pkgs/games/fteqw/generic.nix

diff --git a/pkgs/by-name/ft/fteqw/fteqcc.nix b/pkgs/by-name/ft/fteqw/fteqcc.nix
new file mode 100644
index 000000000000..3362d22a975e
--- /dev/null
+++ b/pkgs/by-name/ft/fteqw/fteqcc.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libopus,
+  libxrandr,
+  zlib,
+}@attrs:
+import ./generic.nix (
+  {
+    pname = "fteqcc";
+
+    buildFlags = [ "qcc-rel" ];
+
+    buildInputs = [
+      zlib
+    ];
+
+    description = "User friendly QuakeC compiler";
+  }
+  // attrs
+)
diff --git a/pkgs/by-name/ft/fteqw/fteqw-dedicated.nix b/pkgs/by-name/ft/fteqw/fteqw-dedicated.nix
new file mode 100644
index 000000000000..3436b69762e8
--- /dev/null
+++ b/pkgs/by-name/ft/fteqw/fteqw-dedicated.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libopus,
+  libxrandr,
+  gnutls,
+  zlib,
+}@attrs:
+import ./generic.nix (
+  rec {
+    pname = "fteqw-dedicated";
+    releaseFile = "fteqw-sv";
+
+    buildFlags = [ "sv-rel" ];
+
+    buildInputs = [
+      gnutls
+      zlib
+    ];
+
+    postFixup = ''
+      patchelf $out/bin/${pname} \
+        --add-needed ${gnutls}/lib/libgnutls.so
+    '';
+
+    description = "Dedicated server for FTEQW";
+  }
+  // attrs
+)
diff --git a/pkgs/by-name/ft/fteqw/generic.nix b/pkgs/by-name/ft/fteqw/generic.nix
new file mode 100644
index 000000000000..3646c4871fa0
--- /dev/null
+++ b/pkgs/by-name/ft/fteqw/generic.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  libopus,
+  libxrandr,
+  pname,
+  releaseFile ? pname,
+  buildFlags,
+  buildInputs,
+  nativeBuildInputs ? [ ],
+  postFixup ? "",
+  description,
+  ...
+}:
+
+stdenv.mkDerivation {
+  inherit
+    pname
+    buildFlags
+    buildInputs
+    nativeBuildInputs
+    postFixup
+    ;
+  version = "0-unstable-2025-06-25";
+
+  src = fetchFromGitHub {
+    owner = "fte-team";
+    repo = "fteqw";
+    rev = "41f35720eda2d1e54d039975db28f46d68a963cb";
+    hash = "sha256-g8dKNRHAZvNfCT3ciDSyKJVqjENml39k26NqkP7sQvA=";
+  };
+
+  makeFlags = [
+    "PKGCONFIG=$(PKG_CONFIG)"
+    "-C"
+    "engine"
+  ];
+
+  enableParallelBuilding = true;
+  postPatch = ''
+    substituteInPlace ./engine/Makefile \
+      --replace "I/usr/include/opus" "I${libopus.dev}/include/opus"
+    substituteInPlace ./engine/gl/gl_vidlinuxglx.c \
+      --replace 'Sys_LoadLibrary("libXrandr"' 'Sys_LoadLibrary("${libxrandr}/lib/libXrandr.so"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 engine/release/${releaseFile} $out/bin/${pname}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit description;
+    homepage = "https://fteqw.org";
+    longDescription = ''
+      FTE is a game engine baed on QuakeWorld able to
+      play games such as Quake 1, 2, 3, and Hexen 2.
+      It includes various features such as extended map
+      limits, vulkan and OpenGL renderers, a dedicated
+      server, and fteqcc, for easier QuakeC development
+    '';
+    maintainers = with lib.maintainers; [ necrophcodr ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ft/fteqw/package.nix b/pkgs/by-name/ft/fteqw/package.nix
new file mode 100644
index 000000000000..9f7cfa4fb758
--- /dev/null
+++ b/pkgs/by-name/ft/fteqw/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gzip,
+  libvorbis,
+  libmad,
+  SDL2,
+  SDL2_mixer,
+  libpng,
+  alsa-lib,
+  gnutls,
+  libjpeg,
+  vulkan-loader,
+  vulkan-headers,
+  speex,
+  libopus,
+  libxscrnsaver,
+  libxcb,
+  libxrandr,
+  libxcursor,
+  libGL,
+}@attrs:
+import ./generic.nix (
+  rec {
+    pname = "fteqw";
+
+    buildFlags = [ "m-rel" ];
+
+    nativeBuildInputs = [
+      vulkan-headers
+    ];
+
+    buildInputs = [
+      gzip
+      libvorbis
+      libmad
+      SDL2
+      SDL2_mixer
+      libGL
+      libpng
+      alsa-lib
+      gnutls
+      libjpeg
+      vulkan-loader
+      speex
+      libopus
+      libxcb
+      libxrandr
+      libxcursor
+      libxscrnsaver
+    ];
+
+    postFixup = ''
+      patchelf $out/bin/${pname} \
+        --add-needed ${SDL2}/lib/libSDL2.so \
+        --add-needed ${libGL}/lib/libGLX.so \
+        --add-needed ${libGL}/lib/libGL.so \
+        --add-needed ${lib.getLib gnutls}/lib/libgnutls.so \
+        --add-needed ${vulkan-loader}/lib/libvulkan.so
+    '';
+
+    description = "Hybrid and versatile game engine";
+  }
+  // attrs
+)
diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
deleted file mode 100644
index 8bb7cd851eac..000000000000
--- a/pkgs/games/fteqw/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gzip,
-  libvorbis,
-  libmad,
-  SDL2,
-  SDL2_mixer,
-  libpng,
-  alsa-lib,
-  gnutls,
-  zlib,
-  libjpeg,
-  vulkan-loader,
-  vulkan-headers,
-  speex,
-  libopus,
-  libxscrnsaver,
-  libxcb,
-  libxrandr,
-  libxcursor,
-  libGL,
-}@attrs:
-{
-  fteqw = import ./generic.nix (
-    rec {
-      pname = "fteqw";
-
-      buildFlags = [ "m-rel" ];
-
-      nativeBuildInputs = [
-        vulkan-headers
-      ];
-
-      buildInputs = [
-        gzip
-        libvorbis
-        libmad
-        SDL2
-        SDL2_mixer
-        libGL
-        libpng
-        alsa-lib
-        gnutls
-        libjpeg
-        vulkan-loader
-        speex
-        libopus
-        libxcb
-        libxrandr
-        libxcursor
-        libxscrnsaver
-      ];
-
-      postFixup = ''
-        patchelf $out/bin/${pname} \
-          --add-needed ${SDL2}/lib/libSDL2.so \
-          --add-needed ${libGL}/lib/libGLX.so \
-          --add-needed ${libGL}/lib/libGL.so \
-          --add-needed ${lib.getLib gnutls}/lib/libgnutls.so \
-          --add-needed ${vulkan-loader}/lib/libvulkan.so
-      '';
-
-      description = "Hybrid and versatile game engine";
-    }
-    // attrs
-  );
-
-  fteqw-dedicated = import ./generic.nix (
-    rec {
-      pname = "fteqw-dedicated";
-      releaseFile = "fteqw-sv";
-
-      buildFlags = [ "sv-rel" ];
-
-      buildInputs = [
-        gnutls
-        zlib
-      ];
-
-      postFixup = ''
-        patchelf $out/bin/${pname} \
-          --add-needed ${gnutls}/lib/libgnutls.so
-      '';
-
-      description = "Dedicated server for FTEQW";
-    }
-    // attrs
-  );
-
-  fteqcc = import ./generic.nix (
-    {
-      pname = "fteqcc";
-
-      buildFlags = [ "qcc-rel" ];
-
-      buildInputs = [
-        zlib
-      ];
-
-      description = "User friendly QuakeC compiler";
-    }
-    // attrs
-  );
-}
diff --git a/pkgs/games/fteqw/generic.nix b/pkgs/games/fteqw/generic.nix
deleted file mode 100644
index 3646c4871fa0..000000000000
--- a/pkgs/games/fteqw/generic.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  libopus,
-  libxrandr,
-  pname,
-  releaseFile ? pname,
-  buildFlags,
-  buildInputs,
-  nativeBuildInputs ? [ ],
-  postFixup ? "",
-  description,
-  ...
-}:
-
-stdenv.mkDerivation {
-  inherit
-    pname
-    buildFlags
-    buildInputs
-    nativeBuildInputs
-    postFixup
-    ;
-  version = "0-unstable-2025-06-25";
-
-  src = fetchFromGitHub {
-    owner = "fte-team";
-    repo = "fteqw";
-    rev = "41f35720eda2d1e54d039975db28f46d68a963cb";
-    hash = "sha256-g8dKNRHAZvNfCT3ciDSyKJVqjENml39k26NqkP7sQvA=";
-  };
-
-  makeFlags = [
-    "PKGCONFIG=$(PKG_CONFIG)"
-    "-C"
-    "engine"
-  ];
-
-  enableParallelBuilding = true;
-  postPatch = ''
-    substituteInPlace ./engine/Makefile \
-      --replace "I/usr/include/opus" "I${libopus.dev}/include/opus"
-    substituteInPlace ./engine/gl/gl_vidlinuxglx.c \
-      --replace 'Sys_LoadLibrary("libXrandr"' 'Sys_LoadLibrary("${libxrandr}/lib/libXrandr.so"'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 engine/release/${releaseFile} $out/bin/${pname}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit description;
-    homepage = "https://fteqw.org";
-    longDescription = ''
-      FTE is a game engine baed on QuakeWorld able to
-      play games such as Quake 1, 2, 3, and Hexen 2.
-      It includes various features such as extended map
-      limits, vulkan and OpenGL renderers, a dedicated
-      server, and fteqcc, for easier QuakeC development
-    '';
-    maintainers = with lib.maintainers; [ necrophcodr ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..8c789266310f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9280,11 +9280,9 @@ with pkgs;
 
   ### GAMES
 
-  inherit (callPackages ../games/fteqw { })
-    fteqw
-    fteqw-dedicated
-    fteqcc
-    ;
+  fteqw-dedicated = callPackage ../by-name/ft/fteqw/fteqw-dedicated.nix { };
+
+  fteqcc = callPackage ../by-name/ft/fteqw/fteqcc.nix { };
 
   pmars-x11 = pmars.override { enableXwinGraphics = true; };
 
