From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox: migrate to by-name
Date: Sat, 01 Nov 2025 20:13:59 +0000
Message-ID: <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
In-Reply-To: <457621@nixpkgs.nixlore.dev>
References: <457621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457621/commits/47502d47722cc8dc83bfaa79f6487dc67db0af3a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/dosbox/default.nix | 105 ------------------
 pkgs/by-name/do/dosbox/package.nix            | 105 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 105 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/applications/emulators/dosbox/default.nix
 create mode 100644 pkgs/by-name/do/dosbox/package.nix

diff --git a/pkgs/applications/emulators/dosbox/default.nix b/pkgs/applications/emulators/dosbox/default.nix
deleted file mode 100644
index 7057f08a8e9d..000000000000
--- a/pkgs/applications/emulators/dosbox/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  autoreconfHook,
-  SDL,
-  SDL_net,
-  SDL_sound,
-  copyDesktopItems,
-  graphicsmagick,
-  libGL,
-  libGLU,
-  libpng,
-  binutils,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dosbox";
-  version = "0.74-3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/dosbox/dosbox-${version}.tar.gz";
-    hash = "sha256-wNE91+0u02O2jeYVR1eB6JHNWC6BYrXDZpE3UCIiJgo=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/joncampbell123/dosbox-x/commit/006d5727d36d1ec598e387f2f1a3c521e3673dcb.patch";
-      includes = [ "src/gui/render_templates_sai.h" ];
-      hash = "sha256-HSO29/LgZRKQ3HQBA0QF5henG8pCSoe1R2joYNPcUcE=";
-    })
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    copyDesktopItems
-    graphicsmagick
-    SDL # for sdl-config during build time
-  ];
-
-  depsBuildBuild = [
-    binutils # build calls `ar`
-  ];
-
-  buildInputs = [
-    SDL
-    SDL_net
-    SDL_sound
-    libpng
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libGL
-    libGLU
-  ];
-
-  # Tests for SDL_net.h for modem & IPX support, not automatically picked up due to being in SDL subdirectory
-  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL_net}/include/SDL";
-
-  hardeningDisable = [ "format" ];
-
-  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "dosbox";
-      exec = "dosbox";
-      icon = "dosbox";
-      comment = "x86 dos emulator";
-      desktopName = "DOSBox";
-      genericName = "DOS emulator";
-      categories = [
-        "Emulator"
-        "Game"
-      ];
-    })
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/icons/hicolor/256x256/apps
-    gm convert src/dosbox.ico $out/share/icons/hicolor/256x256/apps/dosbox.png
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "http://www.dosbox.com/";
-    changelog = "https://www.dosbox.com/wiki/Releases";
-    description = "DOS emulator";
-    longDescription = ''
-      DOSBox is an emulator that recreates a MS-DOS compatible environment
-      (complete with Sound, Input, Graphics and even basic networking). This
-      environment is complete enough to run many classic MS-DOS games completely
-      unmodified. In order to utilize all of DOSBox's features you need to first
-      understand some basic concepts about the MS-DOS environment.
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ matthewbauer ];
-    platforms = platforms.unix;
-    mainProgram = "dosbox";
-  };
-}
diff --git a/pkgs/by-name/do/dosbox/package.nix b/pkgs/by-name/do/dosbox/package.nix
new file mode 100644
index 000000000000..b6a7cce40efd
--- /dev/null
+++ b/pkgs/by-name/do/dosbox/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  autoreconfHook,
+  SDL,
+  SDL_net,
+  SDL_sound,
+  copyDesktopItems,
+  graphicsmagick,
+  libGL,
+  libGLU,
+  libpng,
+  binutils,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dosbox";
+  version = "0.74-3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/dosbox/dosbox-${version}.tar.gz";
+    hash = "sha256-wNE91+0u02O2jeYVR1eB6JHNWC6BYrXDZpE3UCIiJgo=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/joncampbell123/dosbox-x/commit/006d5727d36d1ec598e387f2f1a3c521e3673dcb.patch";
+      includes = [ "src/gui/render_templates_sai.h" ];
+      hash = "sha256-HSO29/LgZRKQ3HQBA0QF5henG8pCSoe1R2joYNPcUcE=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    copyDesktopItems
+    graphicsmagick
+    SDL
+  ];
+
+  depsBuildBuild = [
+    binutils # build calls `ar`
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_net
+    SDL_sound
+    libpng
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libGL
+    libGLU
+  ];
+
+  # Tests for SDL_net.h for modem & IPX support, not automatically picked up due to being in SDL subdirectory
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL_net}/include/SDL";
+
+  hardeningDisable = [ "format" ];
+
+  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dosbox";
+      exec = "dosbox";
+      icon = "dosbox";
+      comment = "x86 dos emulator";
+      desktopName = "DOSBox";
+      genericName = "DOS emulator";
+      categories = [
+        "Emulator"
+        "Game"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    gm convert src/dosbox.ico $out/share/icons/hicolor/256x256/apps/dosbox.png
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "http://www.dosbox.com/";
+    changelog = "https://www.dosbox.com/wiki/Releases";
+    description = "DOS emulator";
+    longDescription = ''
+      DOSBox is an emulator that recreates a MS-DOS compatible environment
+      (complete with Sound, Input, Graphics and even basic networking). This
+      environment is complete enough to run many classic MS-DOS games completely
+      unmodified. In order to utilize all of DOSBox's features you need to first
+      understand some basic concepts about the MS-DOS environment.
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ matthewbauer ];
+    platforms = platforms.unix;
+    mainProgram = "dosbox";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8fd9d837a60..27a3db1de03a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1308,10 +1308,6 @@ with pkgs;
 
   cdemu-daemon = callPackage ../applications/emulators/cdemu/daemon.nix { };
 
-  dosbox = callPackage ../applications/emulators/dosbox {
-    SDL = if stdenv.hostPlatform.isDarwin then SDL else SDL_compat;
-  };
-
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
