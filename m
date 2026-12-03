From: "necrophcodr" <nc@scalehost.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Thu, 03 Dec 2026 19:04:14 +0000
Message-ID: <597170.patch.c505eaa71345@nixpkgs.nixlore.dev>
In-Reply-To: <597170@nixpkgs.nixlore.dev>
References: <597170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597170/commits/c505eaa71345482ca3e971ef0dcaf14fcba29f5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 739d35f7ca242558c76904a6f7d152e1732133b8)
---
 pkgs/by-name/ft/fteqw/fteqcc.nix          |  22 ---
 pkgs/by-name/ft/fteqw/fteqw-dedicated.nix |  30 ---
 pkgs/by-name/ft/fteqw/generic.nix         |  70 -------
 pkgs/by-name/ft/fteqw/package.nix         | 223 +++++++++++++++++-----
 pkgs/top-level/aliases.nix                |   2 +
 pkgs/top-level/all-packages.nix           |   4 -
 6 files changed, 173 insertions(+), 178 deletions(-)
 delete mode 100644 pkgs/by-name/ft/fteqw/fteqcc.nix
 delete mode 100644 pkgs/by-name/ft/fteqw/fteqw-dedicated.nix
 delete mode 100644 pkgs/by-name/ft/fteqw/generic.nix

diff --git a/pkgs/by-name/ft/fteqw/fteqcc.nix b/pkgs/by-name/ft/fteqw/fteqcc.nix
deleted file mode 100644
index 3362d22a975e..000000000000
--- a/pkgs/by-name/ft/fteqw/fteqcc.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libopus,
-  libxrandr,
-  zlib,
-}@attrs:
-import ./generic.nix (
-  {
-    pname = "fteqcc";
-
-    buildFlags = [ "qcc-rel" ];
-
-    buildInputs = [
-      zlib
-    ];
-
-    description = "User friendly QuakeC compiler";
-  }
-  // attrs
-)
diff --git a/pkgs/by-name/ft/fteqw/fteqw-dedicated.nix b/pkgs/by-name/ft/fteqw/fteqw-dedicated.nix
deleted file mode 100644
index 3436b69762e8..000000000000
--- a/pkgs/by-name/ft/fteqw/fteqw-dedicated.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libopus,
-  libxrandr,
-  gnutls,
-  zlib,
-}@attrs:
-import ./generic.nix (
-  rec {
-    pname = "fteqw-dedicated";
-    releaseFile = "fteqw-sv";
-
-    buildFlags = [ "sv-rel" ];
-
-    buildInputs = [
-      gnutls
-      zlib
-    ];
-
-    postFixup = ''
-      patchelf $out/bin/${pname} \
-        --add-needed ${gnutls}/lib/libgnutls.so
-    '';
-
-    description = "Dedicated server for FTEQW";
-  }
-  // attrs
-)
diff --git a/pkgs/by-name/ft/fteqw/generic.nix b/pkgs/by-name/ft/fteqw/generic.nix
deleted file mode 100644
index 3646c4871fa0..000000000000
--- a/pkgs/by-name/ft/fteqw/generic.nix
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
diff --git a/pkgs/by-name/ft/fteqw/package.nix b/pkgs/by-name/ft/fteqw/package.nix
index 9f7cfa4fb758..02044b0c2873 100644
--- a/pkgs/by-name/ft/fteqw/package.nix
+++ b/pkgs/by-name/ft/fteqw/package.nix
@@ -2,65 +2,184 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gzip,
-  libvorbis,
-  libmad,
-  SDL2,
-  SDL2_mixer,
-  libpng,
-  alsa-lib,
+  addDriverRunpath,
+  bullet,
+  bzip2,
+  cmake,
+  dbus,
+  ffmpeg,
+  fontconfig,
+  freetype,
+  gettext,
   gnutls,
+  libtasn1,
+  libidn2,
+  p11-kit,
+  libGL,
   libjpeg,
-  vulkan-loader,
-  vulkan-headers,
-  speex,
   libopus,
-  libxscrnsaver,
-  libxcb,
-  libxrandr,
-  libxcursor,
-  libGL,
-}@attrs:
-import ./generic.nix (
-  rec {
-    pname = "fteqw";
+  libpng,
+  libsForQt5,
+  libvorbis,
+  makeWrapper,
+  ninja,
+  nix-update-script,
+  openal,
+  openxr-loader,
+  pkg-config,
+  sdl2-compat,
+  sdl3,
+  speex,
+  speexdsp,
+  sqlite,
+  vulkan-headers,
+  vulkan-loader,
+  zip,
+  zlib,
+  withQccGui ? true,
+}:
 
-    buildFlags = [ "m-rel" ];
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fteqw";
+  version = "2025-09-27";
 
-    nativeBuildInputs = [
-      vulkan-headers
-    ];
+  src = fetchFromGitHub {
+    owner = "fte-team";
+    repo = "fteqw";
+    tag = finalAttrs.version;
+    hash = "sha256-C6v7lxuqsqX/Wo6oKi5yeD8QNYTg5wFxWo03qGszkQ8=";
+  };
 
-    buildInputs = [
-      gzip
-      libvorbis
-      libmad
-      SDL2
-      SDL2_mixer
-      libGL
-      libpng
-      alsa-lib
-      gnutls
-      libjpeg
-      vulkan-loader
-      speex
-      libopus
-      libxcb
-      libxrandr
-      libxcursor
-      libxscrnsaver
-    ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/bin/echo" "echo" \
+      --replace-fail 'EMBED_PLUGIN_META(irc "MPQ' 'EMBED_PLUGIN_META(mpq "MPQ'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    zip
+    gettext
+    makeWrapper
+  ]
+  ++ lib.optional withQccGui libsForQt5.wrapQtAppsHook;
+
+  buildInputs = [
+    zlib
+    bzip2
+    libpng
+    libjpeg
+    freetype
+    fontconfig
+    libvorbis
+    sdl3
+    sdl2-compat
+    vulkan-headers
+    openxr-loader
+    bullet
+    ffmpeg
+    gnutls
+    libtasn1
+    p11-kit
+    libidn2
+    dbus
+  ]
+  ++ lib.optionals withQccGui [
+    libsForQt5.qtbase
+    libsForQt5.qscintilla
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_C_STANDARD" "11")
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "11")
+    (lib.cmakeFeature "FTE_INSTALL_BINDIR" "bin")
+    (lib.cmakeBool "FTE_DEP_SDL3" true)
+    (lib.cmakeBool "FTE_TOOL_IQM" true)
+    (lib.cmakeBool "FTE_TOOL_IMAGE" true)
+    (lib.cmakeBool "FTE_TOOL_QTV" true)
+    (lib.cmakeBool "FTE_TOOL_MASTER" true)
+    (lib.cmakeBool "FTE_TOOL_QCVM" true)
+    (lib.cmakeBool "FTE_TOOL_QCC" true)
+    (lib.cmakeBool "FTE_TOOL_QCCGUI" withQccGui)
+    (lib.cmakeBool "FTE_TOOL_HTTPSV" true)
+    (lib.cmakeBool "FTE_MENU_SYS" true)
+    (lib.cmakeBool "FTE_CSADDON" true)
+    (lib.cmakeBool "FTE_PLUG_COD" true)
+    (lib.cmakeBool "FTE_PLUG_BULLET" true)
+    (lib.cmakeBool "FTE_PLUG_EZHUD" true)
+    (lib.cmakeBool "FTE_PLUG_FFMPEG" true)
+    (lib.cmakeBool "FTE_PLUG_IRC" true)
+    (lib.cmakeBool "FTE_PLUG_HL2" true)
+    (lib.cmakeBool "FTE_PLUG_MPQ" true)
+    (lib.cmakeBool "FTE_PLUG_OPENXR" true)
+    (lib.cmakeBool "FTE_PLUG_QI" true)
+    (lib.cmakeBool "FTE_PLUG_QUAKE3" true)
+    (lib.cmakeBool "FTE_PLUG_XMPP" true)
+    (lib.cmakeBool "FTE_PLUG_CEF" false)
+    (lib.cmakeBool "FTE_PLUG_ODE" false)
+    (lib.cmakeBool "FTE_PLUG_NAMEMAKER" false)
+    (lib.cmakeBool "FTE_PLUG_TERRAINGEN" false)
+    (lib.cmakeBool "FTE_PLUG_X11SV" false)
+  ];
+
+  # https://github.com/fte-team/fteqw/issues/472
+  hardeningDisable = [ "fortify" ];
 
-    postFixup = ''
-      patchelf $out/bin/${pname} \
-        --add-needed ${SDL2}/lib/libSDL2.so \
-        --add-needed ${libGL}/lib/libGLX.so \
-        --add-needed ${libGL}/lib/libGL.so \
-        --add-needed ${lib.getLib gnutls}/lib/libgnutls.so \
-        --add-needed ${vulkan-loader}/lib/libvulkan.so
+  # strip drops the zip metadata appended to plugins
+  stripExclude = [ "fteplug_*.so" ];
+
+  dontWrapQtApps = true;
+
+  postFixup =
+    let
+      svLibs = [
+        gnutls
+        sqlite
+      ];
+      clLibs = svLibs ++ [
+        libGL
+        vulkan-loader
+        libvorbis
+        openal
+        speex
+        speexdsp
+        libopus
+      ];
+    in
+    # client dlopens through SDL_LoadObject, so its own rpath is never searched
+    ''
+      wrapProgram $out/bin/fteqw \
+        --prefix LD_LIBRARY_PATH : "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath clLibs}"
+      patchelf --add-rpath "${lib.makeLibraryPath svLibs}" $out/bin/fteqw-sv
+    ''
+    + lib.optionalString withQccGui ''
+      wrapQtApp $out/bin/fteqccgui
     '';
 
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Hybrid and versatile game engine";
-  }
-  // attrs
-)
+    longDescription = ''
+      FTE is a game engine based on QuakeWorld able to
+      play games such as Quake 1, 2, 3, and Hexen 2.
+      It includes various features such as extended map
+      limits, vulkan and OpenGL renderers, a dedicated
+      server, and fteqcc, for easier QuakeC development
+    '';
+
+    homepage = "https://fteqw.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      necrophcodr
+      keenanweaver
+    ];
+    mainProgram = "fteqw";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e95a7bcbc7db..9e5061cf3771 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1013,6 +1013,8 @@ mapAliases {
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
   fscrypt-experimental = warnAlias "'fscrypt-experimental' has been renamed to/replaced by 'fscrypt'" fscrypt; # Added 2026-01-19
+  fteqcc = warnAlias "'fteqcc' has been merged into 'fteqw'" fteqw; # Added 2026-11-08
+  fteqw-dedicated = warnAlias "'fteqw-dedicated' has been merged into 'fteqw'; the server binary is now 'fteqw-sv'" fteqw; # Added 2026-11-08
   fuse2 = throw "'fuse2' has been removed because it has reached end of life."; # Added 2026-10-25
   fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
   fuse-ext2 = throw "'fuse-ext2' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-08-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acdbc7fd4333..0191d4a9eb87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8892,10 +8892,6 @@ with pkgs;
 
   ### GAMES
 
-  fteqw-dedicated = callPackage ../by-name/ft/fteqw/fteqw-dedicated.nix { };
-
-  fteqcc = callPackage ../by-name/ft/fteqw/fteqcc.nix { };
-
   pmars-x11 = pmars.override { enableXwinGraphics = true; };
 
   vanillara = vanillatd.override { appName = "vanillara"; };
