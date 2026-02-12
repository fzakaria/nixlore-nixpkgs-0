From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertux{,kart}: rename from superTux{,Kart}
Date: Thu, 12 Feb 2026 04:17:43 +0000
Message-ID: <489652.patch.b6568bd9aca8@nixpkgs.nixlore.dev>
In-Reply-To: <489652@nixpkgs.nixlore.dev>
References: <489652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489652/commits/b6568bd9aca8aff4560a54fe7ecf87d5985254d9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrnames to pnames
---
 pkgs/by-name/su/superTux/package.nix     |  98 -------------
 pkgs/by-name/su/superTuxKart/package.nix | 166 -----------------------
 pkgs/by-name/su/supertux/package.nix     |  98 +++++++++++++
 pkgs/by-name/su/supertuxkart/package.nix | 166 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |   2 +
 5 files changed, 266 insertions(+), 264 deletions(-)
 delete mode 100644 pkgs/by-name/su/superTux/package.nix
 delete mode 100644 pkgs/by-name/su/superTuxKart/package.nix
 create mode 100644 pkgs/by-name/su/supertux/package.nix
 create mode 100644 pkgs/by-name/su/supertuxkart/package.nix

diff --git a/pkgs/by-name/su/superTux/package.nix b/pkgs/by-name/su/superTux/package.nix
deleted file mode 100644
index ad73a29dfeca..000000000000
--- a/pkgs/by-name/su/superTux/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  boost,
-  curl,
-  SDL2,
-  SDL2_image,
-  libsm,
-  libxext,
-  libpng,
-  freetype,
-  libGLU,
-  libGL,
-  glew,
-  glm,
-  openal,
-  libogg,
-  libvorbis,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "supertux";
-  version = "0.6.3";
-
-  src = fetchurl {
-    url = "https://github.com/SuperTux/supertux/releases/download/v${finalAttrs.version}/SuperTux-v${finalAttrs.version}-Source.tar.gz";
-    sha256 = "1xkr3ka2sxp5s0spp84iv294i29s1vxqzazb6kmjc0n415h0x57p";
-  };
-
-  postPatch = ''
-    sed '1i#include <memory>' -i external/partio_zip/zip_manager.hpp # gcc12
-    # Fix build with cmake 4. Remove for version >= 0.6.4.
-    # See <https://github.com/SuperTux/supertux/pull/3093>
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.1)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/physfs/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.8.12)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/sexp-cpp/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.0)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/squirrel/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.8)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/tinygettext/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.4)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/SDL_ttf/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.0)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/discord-sdk/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required (VERSION 3.2.0)' \
-      'cmake_minimum_required (VERSION 4.0)'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ];
-
-  buildInputs = [
-    boost
-    curl
-    SDL2
-    SDL2_image
-    libsm
-    libxext
-    libpng
-    freetype
-    libGL
-    libGLU
-    glew
-    glm
-    openal
-    libogg
-    libvorbis
-  ];
-
-  cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
-
-  postInstall = ''
-    mkdir $out/bin
-    ln -s $out/games/supertux2 $out/bin
-  '';
-
-  meta = {
-    description = "Classic 2D jump'n run sidescroller game";
-    homepage = "https://supertux.github.io/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ pSub ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "supertux2";
-  };
-})
diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
deleted file mode 100644
index b6fae7be863e..000000000000
--- a/pkgs/by-name/su/superTuxKart/package.nix
+++ /dev/null
@@ -1,166 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchsvn,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  SDL2,
-  glew,
-  openal,
-  libvorbis,
-  libogg,
-  curl,
-  freetype,
-  libjpeg,
-  libpng,
-  libx11,
-  harfbuzz,
-  mcpp,
-  wiiuse,
-  angelscript,
-  libopenglrecorder,
-  sqlite,
-  libsamplerate,
-  shaderc,
-}:
-let
-  assets = fetchsvn {
-    url = "https://svn.code.sf.net/p/supertuxkart/code/stk-assets";
-    rev = "18621";
-    sha256 = "sha256-iqQSezGu0tecA53qhrtYA77SLj28WUUCcL4ZCJbK5C8=";
-    name = "stk-assets";
-  };
-
-  # List of bundled libraries in stk-code/lib to keep
-  # Those are the libraries that cannot be replaced
-  # with system packages.
-  bundledLibraries = [
-    # Bullet 2.87 is incompatible (bullet 2.79 needed whereas 2.87 is packaged)
-    # The api changed in a lot of classes, too much work to adapt
-    "bullet"
-    # Upstream Libenet doesn't yet support IPv6,
-    # So we will use the bundled libenet which
-    # has been fixed to support it.
-    "enet"
-    # Internal library of STK, nothing to do about it
-    "graphics_engine"
-    # Internal library of STK, nothing to do about it
-    "graphics_utils"
-    # Internal library.
-    "simd_wrapper"
-    # This irrlicht is bundled with cmake
-    # whereas upstream irrlicht still uses
-    # archaic Makefiles, too complicated to switch to.
-    "irrlicht"
-    # Not packaged to this date
-    "libsquish"
-    # Not packaged to this date
-    "sheenbidi"
-    # Not packaged to this date
-    "tinygettext"
-    # Not packaged to this date (needed on Darwin)
-    "mojoal"
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-
-  pname = "supertuxkart";
-  version = "1.5";
-
-  src = fetchFromGitHub {
-    owner = "supertuxkart";
-    repo = "stk-code";
-    tag = finalAttrs.version;
-    hash = "sha256-/fp5iqTHVrVcxRqbTy/3r+dp19oUj9MI2JauvtPWTWA=";
-  };
-
-  postPatch = ''
-    # Deletes all bundled libs in stk-code/lib except those
-    # That couldn't be replaced with system packages
-    find lib -maxdepth 1 -type d | egrep -v "^lib$|${(lib.concatStringsSep "|" bundledLibraries)}" | xargs -n1 -L1 -r -I{} rm -rf {}
-
-    # Allow building with system-installed wiiuse on Darwin
-    substituteInPlace CMakeLists.txt \
-      --replace 'NOT (APPLE OR HAIKU)) AND USE_SYSTEM_WIIUSE' 'NOT (HAIKU)) AND USE_SYSTEM_WIIUSE'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    shaderc
-    SDL2
-    glew
-    libvorbis
-    libogg
-    freetype
-    curl
-    libjpeg
-    libpng
-    libx11
-    harfbuzz
-    mcpp
-    wiiuse
-    angelscript
-    sqlite
-  ]
-  ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
-  ++ lib.optional stdenv.hostPlatform.isLinux openal
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libsamplerate
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_RECORDER=${
-      if (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) then "ON" else "OFF"
-    }"
-    "-DUSE_SYSTEM_ANGELSCRIPT=ON"
-    "-DCHECK_ASSETS=OFF"
-    "-DUSE_SYSTEM_WIIUSE=ON"
-    "-DOpenGL_GL_PREFERENCE=GLVND"
-  ];
-
-  env.CXXFLAGS = toString [
-    # GCC 13: error: 'snprintf' was not declared in this scope
-    "-include cstdio"
-    # GCC 13: error: 'runtime_error' is not a member of 'std'
-    "-include stdexcept"
-  ];
-
-  # Extract binary from built app bundle
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/bin
-    mv $out/{supertuxkart.app/Contents/MacOS,bin}/supertuxkart
-    rm -rf $out/supertuxkart.app
-  '';
-
-  # Obtain the assets directly from the fetched store path, to avoid duplicating assets across multiple engine builds
-  preFixup = ''
-    wrapProgram $out/bin/supertuxkart \
-      --set-default SUPERTUXKART_ASSETS_DIR "${assets}" \
-      --set-default SUPERTUXKART_DATADIR "$out/share/supertuxkart" \
-  '';
-
-  meta = {
-    description = "3D open-source arcade racer";
-    mainProgram = "supertuxkart";
-    longDescription = ''
-      Karts. Nitro. Action! SuperTuxKart is a 3D open-source arcade racer
-      with a variety of characters, tracks, and modes to play.
-      It aims to be more fun than realistic, and provides an enjoyable experience for all ages.
-    '';
-    homepage = "https://supertuxkart.net/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      peterhoeg
-      SchweGELBin
-    ];
-    platforms = with lib.platforms; unix;
-    changelog = "https://github.com/supertuxkart/stk-code/blob/${finalAttrs.version}/CHANGELOG.md";
-  };
-})
diff --git a/pkgs/by-name/su/supertux/package.nix b/pkgs/by-name/su/supertux/package.nix
new file mode 100644
index 000000000000..ad73a29dfeca
--- /dev/null
+++ b/pkgs/by-name/su/supertux/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  boost,
+  curl,
+  SDL2,
+  SDL2_image,
+  libsm,
+  libxext,
+  libpng,
+  freetype,
+  libGLU,
+  libGL,
+  glew,
+  glm,
+  openal,
+  libogg,
+  libvorbis,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "supertux";
+  version = "0.6.3";
+
+  src = fetchurl {
+    url = "https://github.com/SuperTux/supertux/releases/download/v${finalAttrs.version}/SuperTux-v${finalAttrs.version}-Source.tar.gz";
+    sha256 = "1xkr3ka2sxp5s0spp84iv294i29s1vxqzazb6kmjc0n415h0x57p";
+  };
+
+  postPatch = ''
+    sed '1i#include <memory>' -i external/partio_zip/zip_manager.hpp # gcc12
+    # Fix build with cmake 4. Remove for version >= 0.6.4.
+    # See <https://github.com/SuperTux/supertux/pull/3093>
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.1)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace external/physfs/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.8.12)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace external/sexp-cpp/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.0)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace external/squirrel/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.8)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace external/tinygettext/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.4)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace external/SDL_ttf/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.0)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace external/discord-sdk/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required (VERSION 3.2.0)' \
+      'cmake_minimum_required (VERSION 4.0)'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    SDL2
+    SDL2_image
+    libsm
+    libxext
+    libpng
+    freetype
+    libGL
+    libGLU
+    glew
+    glm
+    openal
+    libogg
+    libvorbis
+  ];
+
+  cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
+
+  postInstall = ''
+    mkdir $out/bin
+    ln -s $out/games/supertux2 $out/bin
+  '';
+
+  meta = {
+    description = "Classic 2D jump'n run sidescroller game";
+    homepage = "https://supertux.github.io/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = with lib.platforms; linux;
+    mainProgram = "supertux2";
+  };
+})
diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
new file mode 100644
index 000000000000..b6fae7be863e
--- /dev/null
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -0,0 +1,166 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchsvn,
+  cmake,
+  pkg-config,
+  makeWrapper,
+  SDL2,
+  glew,
+  openal,
+  libvorbis,
+  libogg,
+  curl,
+  freetype,
+  libjpeg,
+  libpng,
+  libx11,
+  harfbuzz,
+  mcpp,
+  wiiuse,
+  angelscript,
+  libopenglrecorder,
+  sqlite,
+  libsamplerate,
+  shaderc,
+}:
+let
+  assets = fetchsvn {
+    url = "https://svn.code.sf.net/p/supertuxkart/code/stk-assets";
+    rev = "18621";
+    sha256 = "sha256-iqQSezGu0tecA53qhrtYA77SLj28WUUCcL4ZCJbK5C8=";
+    name = "stk-assets";
+  };
+
+  # List of bundled libraries in stk-code/lib to keep
+  # Those are the libraries that cannot be replaced
+  # with system packages.
+  bundledLibraries = [
+    # Bullet 2.87 is incompatible (bullet 2.79 needed whereas 2.87 is packaged)
+    # The api changed in a lot of classes, too much work to adapt
+    "bullet"
+    # Upstream Libenet doesn't yet support IPv6,
+    # So we will use the bundled libenet which
+    # has been fixed to support it.
+    "enet"
+    # Internal library of STK, nothing to do about it
+    "graphics_engine"
+    # Internal library of STK, nothing to do about it
+    "graphics_utils"
+    # Internal library.
+    "simd_wrapper"
+    # This irrlicht is bundled with cmake
+    # whereas upstream irrlicht still uses
+    # archaic Makefiles, too complicated to switch to.
+    "irrlicht"
+    # Not packaged to this date
+    "libsquish"
+    # Not packaged to this date
+    "sheenbidi"
+    # Not packaged to this date
+    "tinygettext"
+    # Not packaged to this date (needed on Darwin)
+    "mojoal"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "supertuxkart";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "supertuxkart";
+    repo = "stk-code";
+    tag = finalAttrs.version;
+    hash = "sha256-/fp5iqTHVrVcxRqbTy/3r+dp19oUj9MI2JauvtPWTWA=";
+  };
+
+  postPatch = ''
+    # Deletes all bundled libs in stk-code/lib except those
+    # That couldn't be replaced with system packages
+    find lib -maxdepth 1 -type d | egrep -v "^lib$|${(lib.concatStringsSep "|" bundledLibraries)}" | xargs -n1 -L1 -r -I{} rm -rf {}
+
+    # Allow building with system-installed wiiuse on Darwin
+    substituteInPlace CMakeLists.txt \
+      --replace 'NOT (APPLE OR HAIKU)) AND USE_SYSTEM_WIIUSE' 'NOT (HAIKU)) AND USE_SYSTEM_WIIUSE'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    shaderc
+    SDL2
+    glew
+    libvorbis
+    libogg
+    freetype
+    curl
+    libjpeg
+    libpng
+    libx11
+    harfbuzz
+    mcpp
+    wiiuse
+    angelscript
+    sqlite
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
+  ++ lib.optional stdenv.hostPlatform.isLinux openal
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libsamplerate
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_RECORDER=${
+      if (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) then "ON" else "OFF"
+    }"
+    "-DUSE_SYSTEM_ANGELSCRIPT=ON"
+    "-DCHECK_ASSETS=OFF"
+    "-DUSE_SYSTEM_WIIUSE=ON"
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+  ];
+
+  env.CXXFLAGS = toString [
+    # GCC 13: error: 'snprintf' was not declared in this scope
+    "-include cstdio"
+    # GCC 13: error: 'runtime_error' is not a member of 'std'
+    "-include stdexcept"
+  ];
+
+  # Extract binary from built app bundle
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/bin
+    mv $out/{supertuxkart.app/Contents/MacOS,bin}/supertuxkart
+    rm -rf $out/supertuxkart.app
+  '';
+
+  # Obtain the assets directly from the fetched store path, to avoid duplicating assets across multiple engine builds
+  preFixup = ''
+    wrapProgram $out/bin/supertuxkart \
+      --set-default SUPERTUXKART_ASSETS_DIR "${assets}" \
+      --set-default SUPERTUXKART_DATADIR "$out/share/supertuxkart" \
+  '';
+
+  meta = {
+    description = "3D open-source arcade racer";
+    mainProgram = "supertuxkart";
+    longDescription = ''
+      Karts. Nitro. Action! SuperTuxKart is a 3D open-source arcade racer
+      with a variety of characters, tracks, and modes to play.
+      It aims to be more fun than realistic, and provides an enjoyable experience for all ages.
+    '';
+    homepage = "https://supertuxkart.net/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      SchweGELBin
+    ];
+    platforms = with lib.platforms; unix;
+    changelog = "https://github.com/supertuxkart/stk-code/blob/${finalAttrs.version}/CHANGELOG.md";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a90d6aafe0a0..5ae356fc3355 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1836,6 +1836,8 @@ mapAliases {
   sumalibs = throw "'sumalibs' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumatra = throw "'sumatra' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumneko-lua-language-server = throw "'sumneko-lua-language-server' has been renamed to/replaced by 'lua-language-server'"; # Converted to throw 2025-10-27
+  superTux = warnAlias "'superTux' has been renamed to 'supertux'" supertux; # Added 2026-02-12
+  superTuxKart = warnAlias "'superTuxKart' has been renamed to 'supertuxkart'" supertuxkart; # Added 2026-02-12
   surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
   svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
