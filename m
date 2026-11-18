From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] widelands{,-unwrapped}: split engine from data to build on Hydra
Date: Wed, 18 Nov 2026 23:24:37 +0000
Message-ID: <590150.patch.d8c61d5cf716@nixpkgs.nixlore.dev>
In-Reply-To: <590150@nixpkgs.nixlore.dev>
References: <590150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590150/commits/d8c61d5cf7169fbbc0ae722067c52331142b3b23
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`widelands` has set `hydraPlatforms = [ ]` since
https://github.com/NixOS/nixpkgs/pull/127759 due to the cache space used
by its ~600 MiB assets
(https://github.com/NixOS/nixpkgs/pull/492904#issuecomment-4889181286),
leaving it unbuilt and uncached on Linux and Darwin
(https://github.com/NixOS/nixpkgs/pull/335858).

Move the C++ build to `widelands-unwrapped` (~20 MiB NAR), skipping the
CMake data components so Hydra can build and cache the engine. Make
`widelands` a local wrapper (`hydraPlatforms = [ ]`) that copies `data/`
from `widelands-unwrapped.src` and passes `--datadir=$out/share/widelands`.
Copying `data/` rather than symlinking avoids a runtime reference to `src`
so the full source checkout can be garbage-collected.

Assisted-by: Google Antigravity (Gemini 4 Carbon)
---
 .../wi/widelands-unwrapped/package.nix        | 120 ++++++++++++++++
 pkgs/by-name/wi/widelands/package.nix         | 136 +++++-------------
 2 files changed, 158 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/wi/widelands-unwrapped/package.nix

diff --git a/pkgs/by-name/wi/widelands-unwrapped/package.nix b/pkgs/by-name/wi/widelands-unwrapped/package.nix
new file mode 100644
index 000000000000..8dc0e09f3ddf
--- /dev/null
+++ b/pkgs/by-name/wi/widelands-unwrapped/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config, # needed to find minizip
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_ttf,
+  cmake,
+  curl,
+  doxygen,
+  gettext,
+  glew,
+  graphviz,
+  icu,
+  installShellFiles,
+  libpng,
+  lua5_2_compat,
+  python3,
+  zlib,
+  minizip,
+  asio,
+  libsm,
+  libice,
+  libxext,
+  libx11,
+}:
+let
+  lua = lua5_2_compat;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "widelands-unwrapped";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "widelands";
+    repo = "widelands";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nNciOfE9fqd1CfljrELy2/I7+o1BLcpdngE3XGPQaSk=";
+  };
+
+  cmakeFlags = [
+    "-Wno-dev" # dev warnings are only needed for upstream development
+    "-DWL_INSTALL_BASEDIR=${placeholder "out"}/share/widelands" # for COPYING, Changelog, etc.
+    "-DWL_INSTALL_DATADIR=${placeholder "out"}/share/widelands" # for game data
+    "-DWL_INSTALL_BINDIR=${placeholder "out"}/bin"
+    "-DOPTION_BUILD_WEBSITE_TOOLS=OFF"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    gettext
+    graphviz
+    installShellFiles
+    pkg-config
+    python3
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    SDL2_ttf
+    curl
+    glew
+    icu
+    libpng
+    lua
+    zlib
+    minizip
+    asio
+    libsm # XXX: these should be propagated by SDL2?
+    libice
+    libx11
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux libxext;
+
+  # Skip data components (VersionFile, CoreDataFiles, MapFiles, MusicFiles).
+  installPhase = ''
+    runHook preInstall
+
+    for comp in CoreVersionFile CoreLicenseFiles ExecutableFiles Unspecified; do
+      cmake --install . --component "$comp"
+    done
+
+    runHook postInstall
+  '';
+
+  # xdg/CMakeLists.txt is only added on non-Apple Unix platforms.
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    installManPage ../xdg/widelands.6
+  '';
+
+  meta = {
+    description = "RTS with multiple-goods economy (unwrapped)";
+    homepage = "https://widelands.org/";
+    longDescription = ''
+      Widelands is a real time strategy game based on "The Settlers" and "The
+      Settlers II". It has a single player campaign mode, as well as a networked
+      multiplayer mode.
+    '';
+    changelog = "https://github.com/widelands/widelands/releases/tag/v${finalAttrs.version}";
+    mainProgram = "widelands";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      raskin
+      jcumming
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index bed5782dbf68..8e8456603e3b 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -1,115 +1,55 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config, # needed to find minizip
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  SDL2_net,
-  SDL2_ttf,
-  cmake,
-  curl,
-  doxygen,
-  gettext,
-  glew,
-  graphviz,
-  icu,
-  installShellFiles,
-  libpng,
-  lua5_2_compat,
-  python3,
-  zlib,
-  minizip,
-  asio,
-  libsm,
-  libice,
-  libxext,
-  libx11,
+  stdenvNoCC,
+  makeBinaryWrapper,
+  widelands-unwrapped,
 }:
-let
-  lua = lua5_2_compat;
-in
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "widelands";
-  version = "1.3.1";
+  inherit (widelands-unwrapped) version;
 
-  src = fetchFromGitHub {
-    owner = "widelands";
-    repo = "widelands";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-nNciOfE9fqd1CfljrELy2/I7+o1BLcpdngE3XGPQaSk=";
-  };
+  dontUnpack = true;
+  __structuredAttrs = true;
 
-  postPatch = ''
-    substituteInPlace xdg/org.widelands.Widelands.desktop \
-      --replace-fail 'Exec=widelands' "Exec=$out/bin/widelands"
-  '';
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
-  cmakeFlags = [
-    "-Wno-dev" # dev warnings are only needed for upstream development
-    "-DWL_INSTALL_BASEDIR=${placeholder "out"}/share/widelands" # for COPYING, Changelog, etc.
-    "-DWL_INSTALL_DATADIR=${placeholder "out"}/share/widelands" # for game data
-    "-DWL_INSTALL_BINDIR=${placeholder "out"}/bin"
-    "-DOPTION_BUILD_WEBSITE_TOOLS=OFF"
-  ];
+  # Copy ~600 MiB of data/ locally rather than caching on Hydra, without
+  # retaining a reference to src.
+  preferLocalBuild = true;
+  allowSubstitutes = false;
 
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    gettext
-    graphviz
-    installShellFiles
-    pkg-config
-    python3
-  ];
+  installPhase = ''
+    runHook preInstall
 
-  strictDeps = true;
-  __structuredAttrs = true;
-  enableParallelBuilding = true;
+    mkdir -p "$out/bin" "$out/share/widelands"
 
-  buildInputs = [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    SDL2_net
-    SDL2_ttf
-    curl
-    glew
-    icu
-    libpng
-    lua
-    zlib
-    minizip
-    asio
-    libsm # XXX: these should be propagated by SDL2?
-    libice
-    libx11
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux libxext;
+    makeWrapper "${widelands-unwrapped}/bin/widelands" "$out/bin/widelands" \
+      --add-flags "--datadir=$out/share/widelands"
 
-  # xdg/CMakeLists.txt is only added on non-Apple Unix platforms.
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    installManPage ../xdg/widelands.6
+    ln -s "${widelands-unwrapped}"/share/widelands/* "$out/share/widelands/"
+    cp -r --no-preserve=mode "${widelands-unwrapped.src}"/data/* "$out/share/widelands/"
+    printf '%s\n' "${widelands-unwrapped.version}" > "$out/share/widelands/datadirversion"
+
+    ln -s "${widelands-unwrapped}/share/man" "$out/share/man"
+    ${lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+      ln -s "${widelands-unwrapped}/share/icons" "$out/share/icons"
+      ln -s "${widelands-unwrapped}/share/metainfo" "$out/share/metainfo"
+      mkdir -p "$out/share/applications"
+      substitute "${widelands-unwrapped}/share/applications/org.widelands.Widelands.desktop" \
+        "$out/share/applications/org.widelands.Widelands.desktop" \
+        --replace-fail "Exec=widelands" "Exec=$out/bin/widelands"
+    ''}
+
+    runHook postInstall
   '';
 
-  meta = {
+  passthru = {
+    unwrapped = widelands-unwrapped;
+  };
+
+  meta = widelands-unwrapped.meta // {
     description = "RTS with multiple-goods economy";
-    homepage = "https://widelands.org/";
-    longDescription = ''
-      Widelands is a real time strategy game based on "The Settlers" and "The
-      Settlers II". It has a single player campaign mode, as well as a networked
-      multiplayer mode.
-    '';
-    changelog = "https://github.com/widelands/widelands/releases/tag/v${finalAttrs.version}";
-    mainProgram = "widelands";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      jcumming
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     hydraPlatforms = [ ];
   };
-})
+}
