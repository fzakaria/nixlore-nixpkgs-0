From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] openttd{,-jgrpp,-grfcodec,nml}: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:47 +0000
Message-ID: <482587.patch.1b86376d8886@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/1b86376d8886fcfb9815abfb2ffd1a0a9689307e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/op/openttd-grfcodec/package.nix |  38 +++++
 pkgs/by-name/op/openttd-jgrpp/package.nix    |  27 ++++
 pkgs/by-name/op/openttd-nml/package.nix      |  30 ++++
 pkgs/by-name/op/openttd/package.nix          | 156 +++++++++++++++++++
 pkgs/games/openttd/default.nix               | 155 ------------------
 pkgs/games/openttd/grfcodec.nix              |  38 -----
 pkgs/games/openttd/jgrpp.nix                 |  28 ----
 pkgs/games/openttd/nml.nix                   |  30 ----
 pkgs/top-level/all-packages.nix              |  13 --
 9 files changed, 251 insertions(+), 264 deletions(-)
 create mode 100644 pkgs/by-name/op/openttd-grfcodec/package.nix
 create mode 100644 pkgs/by-name/op/openttd-jgrpp/package.nix
 create mode 100644 pkgs/by-name/op/openttd-nml/package.nix
 create mode 100644 pkgs/by-name/op/openttd/package.nix
 delete mode 100644 pkgs/games/openttd/default.nix
 delete mode 100644 pkgs/games/openttd/grfcodec.nix
 delete mode 100644 pkgs/games/openttd/jgrpp.nix
 delete mode 100644 pkgs/games/openttd/nml.nix

diff --git a/pkgs/by-name/op/openttd-grfcodec/package.nix b/pkgs/by-name/op/openttd-grfcodec/package.nix
new file mode 100644
index 000000000000..292fa0de4a7f
--- /dev/null
+++ b/pkgs/by-name/op/openttd-grfcodec/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  git,
+}:
+
+stdenv.mkDerivation {
+  pname = "openttd-grfcodec";
+  version = "unstable-2021-03-10";
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "grfcodec";
+    rev = "045774dee7cab1a618a3e0d9b39bff78a12b6efa";
+    sha256 = "0b4xnnkqc01d3r834lhkq744ymar6c8iyxk51wc4c7hvz0vp9vmy";
+  };
+
+  buildInputs = [ boost ];
+  nativeBuildInputs = [
+    cmake
+    git
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a grfcodec grfid grfstrip nforenum $out/bin/
+  '';
+
+  meta = {
+    description = "Low-level (dis)assembler and linter for OpenTTD GRF files";
+    homepage = "http://openttd.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
new file mode 100644
index 000000000000..edb4f837ce72
--- /dev/null
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  openttd,
+  zstd,
+}:
+
+openttd.overrideAttrs (oldAttrs: rec {
+  pname = "openttd-jgrpp";
+  version = "0.67.1";
+
+  src = fetchFromGitHub {
+    owner = "JGRennison";
+    repo = "OpenTTD-patches";
+    rev = "jgrpp-${version}";
+    hash = "sha256-GMkcf3XBotPXjZC4TdtOXzutyyIiW4haE+jNIfgozbg=";
+  };
+  patches = [ ];
+
+  buildInputs = oldAttrs.buildInputs ++ [ zstd ];
+
+  meta = {
+    homepage = "https://github.com/JGRennison/OpenTTD-patches";
+    changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp-${version}/jgrpp-changelog.md";
+    mainProgram = "openttd";
+  };
+
+})
diff --git a/pkgs/by-name/op/openttd-nml/package.nix b/pkgs/by-name/op/openttd-nml/package.nix
new file mode 100644
index 000000000000..a0672b15e996
--- /dev/null
+++ b/pkgs/by-name/op/openttd-nml/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "openttd-nml";
+  version = "0.8.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "nml";
+    tag = version;
+    hash = "sha256-LZhkyYTtolB9/1ZvwYa+TJJRBIifyuqlMawK7vhPV0k=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pillow
+  ];
+
+  meta = {
+    homepage = "http://openttdcoop.org/";
+    description = "Compiler for OpenTTD NML files";
+    mainProgram = "nmlc";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
new file mode 100644
index 000000000000..14a83510f6b0
--- /dev/null
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  SDL2,
+  libpng,
+  zlib,
+  zlib' ? zlib.override { static = true; },
+  xz,
+  freetype,
+  fontconfig,
+  curl,
+  icu,
+  harfbuzz,
+  expat,
+  glib,
+  pcre2,
+  withOpenGFX ? true,
+  withOpenSFX ? true,
+  withOpenMSX ? true,
+  withFluidSynth ? true,
+  fluidsynth,
+  soundfont-fluid,
+  soundfont-name ? "FluidR3_GM2-2",
+  libsndfile,
+  flac,
+  libogg,
+  libvorbis,
+  libopus,
+  libmpg123,
+  pulseaudio,
+  alsa-lib,
+  libjack2,
+  makeWrapper,
+  buildPackages,
+}:
+
+let
+  opengfx = fetchzip {
+    url = "https://cdn.openttd.org/opengfx-releases/7.1/opengfx-7.1-all.zip";
+    hash = "sha256-daJ/Qwg/okpmLQkXcCjruIiP8GEwyyp02YWcGQepxzs=";
+  };
+
+  opensfx = fetchzip {
+    url = "https://cdn.openttd.org/opensfx-releases/1.0.3/opensfx-1.0.3-all.zip";
+    hash = "sha256-QmfXizrRTu/fUcVOY7tCndv4t4BVW+fb0yUi8LgSYzM=";
+  };
+
+  openmsx = fetchzip {
+    url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
+    hash = "sha256-ysNFIvo7iaLN8XoaeZuZQFLpBZlYUDLDg7rH6TabaHY=";
+  };
+
+  # OpenTTD builds and uses some of its own tools during the build and we need those to be available for cross-compilation.
+  # Build the tools for buildPlatform with minimal dependencies, using the "OPTION_TOOLS_ONLY" flag.
+  crossTools = buildPackages.openttd.overrideAttrs (oldAttrs: {
+    pname = "openttd-tools";
+    buildInputs = [ ];
+    cmakeFlags = oldAttrs.cmakeFlags or [ ] ++ [ (lib.cmakeBool "OPTION_TOOLS_ONLY" true) ];
+    installPhase = ''
+      install -Dm555 src/strgen/strgen -t $out/bin
+      install -Dm555 src/settingsgen/settingsgen -t $out/bin
+    '';
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openttd";
+  version = "15.0";
+
+  src = fetchzip {
+    url = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/openttd-${finalAttrs.version}-source.tar.xz";
+    hash = "sha256-J4M0n5dLM04Xtx3WMxWKVgDbo92QjuuJgPbESpwf1e8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    crossTools
+  ];
+
+  buildInputs = [
+    SDL2
+    libpng
+    xz
+    zlib'
+    freetype
+    fontconfig
+    curl
+    icu
+    harfbuzz
+    expat
+    glib
+    pcre2
+  ]
+  ++ lib.optionals withFluidSynth [
+    fluidsynth
+    soundfont-fluid
+    libsndfile
+    flac
+    libogg
+    libvorbis
+    libopus
+    libmpg123
+    pulseaudio
+    alsa-lib
+    libjack2
+  ];
+
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace src/music/fluidsynth.cpp \
+      --replace-fail "/usr/share/soundfonts/default.sf2" \
+                     "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
+  '';
+
+  postInstall =
+    lib.optionalString withOpenGFX ''
+      cp ${opengfx}/*.tar $out/share/games/openttd/baseset
+    ''
+    + lib.optionalString withOpenSFX ''
+      cp ${opensfx}/*.tar $out/share/games/openttd/baseset
+    ''
+    + lib.optionalString withOpenMSX ''
+      tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
+    '';
+
+  meta = {
+    description = ''Open source clone of the Microprose game "Transport Tycoon Deluxe"'';
+    mainProgram = "openttd";
+    longDescription = ''
+      OpenTTD is a transportation economics simulator. In single player mode,
+      players control a transportation business, and use rail, road, sea, and air
+      transport to move goods and people around the simulated world.
+
+      In multiplayer networked mode, players may:
+        - play competitively as different businesses
+        - play cooperatively controlling the same business
+        - observe as spectators
+    '';
+    homepage = "https://www.openttd.org/";
+    changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      jcumming
+      fpletz
+    ];
+  };
+})
diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
deleted file mode 100644
index 90a4948960e6..000000000000
--- a/pkgs/games/openttd/default.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  SDL2,
-  libpng,
-  zlib,
-  xz,
-  freetype,
-  fontconfig,
-  curl,
-  icu,
-  harfbuzz,
-  expat,
-  glib,
-  pcre2,
-  withOpenGFX ? true,
-  withOpenSFX ? true,
-  withOpenMSX ? true,
-  withFluidSynth ? true,
-  fluidsynth,
-  soundfont-fluid,
-  soundfont-name ? "FluidR3_GM2-2",
-  libsndfile,
-  flac,
-  libogg,
-  libvorbis,
-  libopus,
-  libmpg123,
-  pulseaudio,
-  alsa-lib,
-  libjack2,
-  makeWrapper,
-  buildPackages,
-}:
-
-let
-  opengfx = fetchzip {
-    url = "https://cdn.openttd.org/opengfx-releases/7.1/opengfx-7.1-all.zip";
-    hash = "sha256-daJ/Qwg/okpmLQkXcCjruIiP8GEwyyp02YWcGQepxzs=";
-  };
-
-  opensfx = fetchzip {
-    url = "https://cdn.openttd.org/opensfx-releases/1.0.3/opensfx-1.0.3-all.zip";
-    hash = "sha256-QmfXizrRTu/fUcVOY7tCndv4t4BVW+fb0yUi8LgSYzM=";
-  };
-
-  openmsx = fetchzip {
-    url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
-    hash = "sha256-ysNFIvo7iaLN8XoaeZuZQFLpBZlYUDLDg7rH6TabaHY=";
-  };
-
-  # OpenTTD builds and uses some of its own tools during the build and we need those to be available for cross-compilation.
-  # Build the tools for buildPlatform with minimal dependencies, using the "OPTION_TOOLS_ONLY" flag.
-  crossTools = buildPackages.openttd.overrideAttrs (oldAttrs: {
-    pname = "openttd-tools";
-    buildInputs = [ ];
-    cmakeFlags = oldAttrs.cmakeFlags or [ ] ++ [ (lib.cmakeBool "OPTION_TOOLS_ONLY" true) ];
-    installPhase = ''
-      install -Dm555 src/strgen/strgen -t $out/bin
-      install -Dm555 src/settingsgen/settingsgen -t $out/bin
-    '';
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openttd";
-  version = "15.0";
-
-  src = fetchzip {
-    url = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/openttd-${finalAttrs.version}-source.tar.xz";
-    hash = "sha256-J4M0n5dLM04Xtx3WMxWKVgDbo92QjuuJgPbESpwf1e8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    crossTools
-  ];
-
-  buildInputs = [
-    SDL2
-    libpng
-    xz
-    zlib
-    freetype
-    fontconfig
-    curl
-    icu
-    harfbuzz
-    expat
-    glib
-    pcre2
-  ]
-  ++ lib.optionals withFluidSynth [
-    fluidsynth
-    soundfont-fluid
-    libsndfile
-    flac
-    libogg
-    libvorbis
-    libopus
-    libmpg123
-    pulseaudio
-    alsa-lib
-    libjack2
-  ];
-
-  strictDeps = true;
-
-  postPatch = ''
-    substituteInPlace src/music/fluidsynth.cpp \
-      --replace-fail "/usr/share/soundfonts/default.sf2" \
-                     "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
-  '';
-
-  postInstall =
-    lib.optionalString withOpenGFX ''
-      cp ${opengfx}/*.tar $out/share/games/openttd/baseset
-    ''
-    + lib.optionalString withOpenSFX ''
-      cp ${opensfx}/*.tar $out/share/games/openttd/baseset
-    ''
-    + lib.optionalString withOpenMSX ''
-      tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
-    '';
-
-  meta = {
-    description = ''Open source clone of the Microprose game "Transport Tycoon Deluxe"'';
-    mainProgram = "openttd";
-    longDescription = ''
-      OpenTTD is a transportation economics simulator. In single player mode,
-      players control a transportation business, and use rail, road, sea, and air
-      transport to move goods and people around the simulated world.
-
-      In multiplayer networked mode, players may:
-        - play competitively as different businesses
-        - play cooperatively controlling the same business
-        - observe as spectators
-    '';
-    homepage = "https://www.openttd.org/";
-    changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      jcumming
-      fpletz
-    ];
-  };
-})
diff --git a/pkgs/games/openttd/grfcodec.nix b/pkgs/games/openttd/grfcodec.nix
deleted file mode 100644
index 292fa0de4a7f..000000000000
--- a/pkgs/games/openttd/grfcodec.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  boost,
-  cmake,
-  git,
-}:
-
-stdenv.mkDerivation {
-  pname = "openttd-grfcodec";
-  version = "unstable-2021-03-10";
-
-  src = fetchFromGitHub {
-    owner = "OpenTTD";
-    repo = "grfcodec";
-    rev = "045774dee7cab1a618a3e0d9b39bff78a12b6efa";
-    sha256 = "0b4xnnkqc01d3r834lhkq744ymar6c8iyxk51wc4c7hvz0vp9vmy";
-  };
-
-  buildInputs = [ boost ];
-  nativeBuildInputs = [
-    cmake
-    git
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a grfcodec grfid grfstrip nforenum $out/bin/
-  '';
-
-  meta = {
-    description = "Low-level (dis)assembler and linter for OpenTTD GRF files";
-    homepage = "http://openttd.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
deleted file mode 100644
index e875fcf8956b..000000000000
--- a/pkgs/games/openttd/jgrpp.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  fetchFromGitHub,
-  openttd,
-  zstd,
-  ...
-}:
-
-openttd.overrideAttrs (oldAttrs: rec {
-  pname = "openttd-jgrpp";
-  version = "0.67.1";
-
-  src = fetchFromGitHub {
-    owner = "JGRennison";
-    repo = "OpenTTD-patches";
-    rev = "jgrpp-${version}";
-    hash = "sha256-GMkcf3XBotPXjZC4TdtOXzutyyIiW4haE+jNIfgozbg=";
-  };
-  patches = [ ];
-
-  buildInputs = oldAttrs.buildInputs ++ [ zstd ];
-
-  meta = {
-    homepage = "https://github.com/JGRennison/OpenTTD-patches";
-    changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp-${version}/jgrpp-changelog.md";
-    mainProgram = "openttd";
-  };
-
-})
diff --git a/pkgs/games/openttd/nml.nix b/pkgs/games/openttd/nml.nix
deleted file mode 100644
index a0672b15e996..000000000000
--- a/pkgs/games/openttd/nml.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "openttd-nml";
-  version = "0.8.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "OpenTTD";
-    repo = "nml";
-    tag = version;
-    hash = "sha256-LZhkyYTtolB9/1ZvwYa+TJJRBIifyuqlMawK7vhPV0k=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pillow
-  ];
-
-  meta = {
-    homepage = "http://openttdcoop.org/";
-    description = "Compiler for OpenTTD NML files";
-    mainProgram = "nmlc";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1511cad7e5a..93df76c8b22c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12345,19 +12345,6 @@ with pkgs;
 
   openra = openraPackages.engines.release;
 
-  openttd = callPackage ../games/openttd {
-    zlib = zlib.override {
-      static = true;
-    };
-  };
-  openttd-jgrpp = callPackage ../games/openttd/jgrpp.nix {
-    zlib = zlib.override {
-      static = true;
-    };
-  };
-  openttd-grfcodec = callPackage ../games/openttd/grfcodec.nix { };
-  openttd-nml = callPackage ../games/openttd/nml.nix { };
-
   openxray = callPackage ../games/openxray {
     # Builds with Clang, but hits an assertion failure unless GCC is used
     # https://github.com/OpenXRay/xray-16/issues/1224
