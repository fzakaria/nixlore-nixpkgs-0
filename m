From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] isle-portable: Make the wrapped game the default package
Date: Wed, 04 Feb 2026 03:05:51 +0000
Message-ID: <486810.patch.3995b801daf6@nixpkgs.nixlore.dev>
In-Reply-To: <486810@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810/commits/3995b801daf643249d0d07ab0e424a3a7b79ec81
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix   | 200 ++++++++++----------
 pkgs/by-name/is/isle-portable/unwrapped.nix | 120 ++++++++++++
 pkgs/by-name/is/isle-portable/wrapper.nix   | 111 -----------
 3 files changed, 215 insertions(+), 216 deletions(-)
 create mode 100644 pkgs/by-name/is/isle-portable/unwrapped.nix
 delete mode 100644 pkgs/by-name/is/isle-portable/wrapper.nix

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index afdc884b6c20..28b6638c7553 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -1,120 +1,110 @@
 {
   lib,
-  fetchFromGitHub,
-  stdenv,
   callPackage,
-  unstableGitUpdater,
+  requireFile,
+  runCommand,
+  makeBinaryWrapper,
+  symlinkJoin,
+  isle-portable-unwrapped ? callPackage ./unwrapped.nix { },
+  _7zz,
+}:
+let
+  legoIslandIso = requireFile {
+    name = "LEGO_ISLANDI.ISO";
+    hash = "sha256-pefu/XcvGKcWYzaFldWeFEYdc7OUBgbmlgWyH2CnZec=";
+    message = "ISO file of Lego Island 1.1";
+  };
 
-  # Native Build Inputs
-  cmake,
-  ninja,
-  python3,
-  pkg-config,
+  unpackedIso = runCommand "LEGO_ISLANDI-unpacked" { nativeBuildInputs = [ _7zz ]; } ''
+    mkdir "$out"
+    7zz x ${legoIslandIso} -o"$out"
+  '';
+in
+symlinkJoin (
+  finalAttrs:
+  let
+    # INI file with the LEGO Island Disk files in it
+    iniWithDisk = lib.recursiveUpdate finalAttrs.passthru.iniConfig {
+      isle = {
+        diskpath = "${unpackedIso}/DATA/disk";
+        cdpath = "${unpackedIso}";
+      };
+    };
 
-  # Build Inputs
-  libxrender,
-  libxrandr,
-  libxi,
-  libxinerama,
-  libxfixes,
-  libxext,
-  libxcursor,
-  libx11,
-  wayland,
-  libxkbcommon,
-  wayland-protocols,
-  glew,
-  qt6,
-  alsa-lib,
-  sdl3,
-  iniparser,
-  libweaver,
+    # Properly quoted INI file
+    quotedIni = lib.mapAttrsRecursiveCond (as: (!lib.isDerivation as)) (
+      _: value: ''"${toString value}"''
+    ) iniWithDisk;
 
-  # Options
-  imguiDebug ? false,
-  addrSan ? false,
-  emscriptenHost ? "",
-}:
-stdenv.mkDerivation (finalAttrs: {
-  strictDeps = true;
-  pname = "isle-portable";
-  version = "0-unstable-2026-01-31";
+    # Make a config ini file
+    iniFile =
+      runCommand "isle.ini"
+        {
+          passAsFile = [ "iniFile" ];
 
-  src = fetchFromGitHub {
-    owner = "isledecomp";
-    repo = "isle-portable";
-    rev = "03cb40190a1aedea23b857942d14359c86ad3857";
-    hash = "sha256-YGj+2FzotNmHrYBHmlMt6xuSXgXWa6j3rmukjUyGegA=";
-    fetchSubmodules = true;
-  };
+          # Set the ISO path.
+          iniFile = lib.generators.toINI { } quotedIni;
+        }
+        ''
+          cp "$iniFilePath" "$out"
+        '';
+  in
+  {
+    inherit (isle-portable-unwrapped) version;
+    pname = "isle-portable-wrapped";
 
-  postPatch = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace packaging/macos/CMakeLists.txt \
-      --replace-fail "fixup_bundle" "#fixup_bundle"
-  '';
+    paths = [
+      isle-portable-unwrapped
+    ];
 
-  outputs = [
-    "out"
-    "lib"
-  ];
+    nativeBuildInputs = [
+      makeBinaryWrapper
+    ];
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-    qt6.wrapQtAppsHook
-    python3
-    pkg-config
-  ];
+    postBuild = ''
+      wrapProgram "$out/bin/isle" \
+        --add-flags "--ini ${iniFile}"
+    '';
 
-  buildInputs = [
-    qt6.qtbase
-    sdl3
-    iniparser
-    libweaver
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libx11
-    libxext
-    libxrandr
-    libxrender
-    libxfixes
-    libxi
-    libxinerama
-    libxcursor
-    wayland
-    libxkbcommon
-    wayland-protocols
-    glew
-    alsa-lib
-  ];
+    passthru.unwrapped = isle-portable-unwrapped;
 
-  cmakeFlags = [
-    (lib.cmakeBool "DOWNLOAD_DEPENDENCIES" false)
-    (lib.cmakeBool "ISLE_DEBUG" imguiDebug)
-    (lib.cmakeFeature "ISLE_EMSCRIPTEN_HOST" emscriptenHost)
-  ];
+    passthru.iniConfig = {
+      isle = {
+        diskpath = null;
+        cdpath = null;
+        mediapath = isle-portable-unwrapped;
+        savepath = "~/.local/share/isledecomp/isle";
+        "flip surfaces" = "false";
+        "full screen" = "true";
+        "exclusive full screen" = "true";
+        "wide view angle" = "true";
+        "3dsound" = "true";
+        "music" = "true";
+        "cursor sensitivity" = "4.000000";
+        "back buffers in video ram" = "-1";
+        "island quality" = "2";
+        "island texture" = "1";
+        "max lod" = "3.600000";
+        "max allowed extras" = "20";
+        "transition type" = "3";
+        "touch scheme" = "2";
+        "haptic" = "true";
+        "horizontal resolution" = "640";
+        "vertical resolution" = "480";
+        "exclusive x resolution" = "640";
+        "exclusive y resolution" = "480";
+        "exclusive framerate" = "60";
+        "frame delta" = "10";
+        "msaa" = "0";
+        "anisotropic" = "";
+      };
 
-  passthru = {
-    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-    wrapped = callPackage ./wrapper.nix {
-      isle-portable-unwrapped = finalAttrs.finalPackage;
+      extensions = {
+        "texture loader" = "false";
+        "si loader" = "false";
+      };
     };
-  };
 
-  meta = {
-    description = "Portable decompilation of Lego Island";
-    homepage = "https://github.com/isledecomp/isle-portable";
-    license = with lib.licenses; [
-      # The original code for the portable project
-      lgpl3Plus
-      # The decompilation code
-      mit
-      unfree
-    ];
-    platforms = with lib.platforms; windows ++ linux ++ darwin;
-    mainProgram = "isle";
-    maintainers = with lib.maintainers; [
-      RossSmyth
-    ];
-  };
-})
+    meta = removeAttrs isle-portable-unwrapped.meta [ "position" ];
+  }
+)
diff --git a/pkgs/by-name/is/isle-portable/unwrapped.nix b/pkgs/by-name/is/isle-portable/unwrapped.nix
new file mode 100644
index 000000000000..d8846fcc8a54
--- /dev/null
+++ b/pkgs/by-name/is/isle-portable/unwrapped.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  callPackage,
+  unstableGitUpdater,
+
+  # Native Build Inputs
+  cmake,
+  ninja,
+  python3,
+  pkg-config,
+
+  # Build Inputs
+  libxrender,
+  libxrandr,
+  libxi,
+  libxinerama,
+  libxfixes,
+  libxext,
+  libxcursor,
+  libx11,
+  wayland,
+  libxkbcommon,
+  wayland-protocols,
+  glew,
+  qt6,
+  alsa-lib,
+  sdl3,
+  iniparser,
+  libweaver,
+
+  # Options
+  imguiDebug ? false,
+  addrSan ? false,
+  emscriptenHost ? "",
+}:
+stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  pname = "isle-portable";
+  version = "0-unstable-2026-01-31";
+
+  src = fetchFromGitHub {
+    owner = "isledecomp";
+    repo = "isle-portable";
+    rev = "03cb40190a1aedea23b857942d14359c86ad3857";
+    hash = "sha256-YGj+2FzotNmHrYBHmlMt6xuSXgXWa6j3rmukjUyGegA=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace packaging/macos/CMakeLists.txt \
+      --replace-fail "fixup_bundle" "#fixup_bundle"
+  '';
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6.wrapQtAppsHook
+    python3
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    sdl3
+    iniparser
+    libweaver
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxext
+    libxrandr
+    libxrender
+    libxfixes
+    libxi
+    libxinerama
+    libxcursor
+    wayland
+    libxkbcommon
+    wayland-protocols
+    glew
+    alsa-lib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DOWNLOAD_DEPENDENCIES" false)
+    (lib.cmakeBool "ISLE_DEBUG" imguiDebug)
+    (lib.cmakeFeature "ISLE_EMSCRIPTEN_HOST" emscriptenHost)
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+    wrapped = callPackage ./package.nix {
+      isle-portable-unwrapped = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Portable decompilation of Lego Island";
+    homepage = "https://github.com/isledecomp/isle-portable";
+    license = with lib.licenses; [
+      # The original code for the portable project
+      lgpl3Plus
+      # The decompilation code
+      mit
+      unfree
+    ];
+    platforms = with lib.platforms; windows ++ linux ++ darwin;
+    mainProgram = "isle";
+    maintainers = with lib.maintainers; [
+      RossSmyth
+    ];
+  };
+})
diff --git a/pkgs/by-name/is/isle-portable/wrapper.nix b/pkgs/by-name/is/isle-portable/wrapper.nix
deleted file mode 100644
index cf08953c969b..000000000000
--- a/pkgs/by-name/is/isle-portable/wrapper.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  callPackage,
-  requireFile,
-  runCommand,
-  makeBinaryWrapper,
-  symlinkJoin,
-  isle-portable-unwrapped ? callPackage ./package.nix { },
-  _7zz,
-}:
-let
-  legoIslandIso = requireFile {
-    name = "LEGO_ISLANDI.ISO";
-    hash = "sha256-pefu/XcvGKcWYzaFldWeFEYdc7OUBgbmlgWyH2CnZec=";
-    message = "ISO file of Lego Island 1.1";
-  };
-
-  unpackedIso = runCommand "LEGO_ISLANDI-unpacked" { nativeBuildInputs = [ _7zz ]; } ''
-    mkdir "$out"
-    7zz x ${legoIslandIso} -o"$out"
-  '';
-
-in
-symlinkJoin (
-  finalAttrs:
-  let
-    # INI file with the LEGO Island Disk files in it
-    iniWithDisk = lib.recursiveUpdate finalAttrs.passthru.iniConfig {
-      isle = {
-        diskpath = "${unpackedIso}/DATA/disk";
-        cdpath = "${unpackedIso}";
-      };
-    };
-
-    # Properly quoted INI file
-    quotedIni = lib.mapAttrsRecursiveCond (as: (!lib.isDerivation as)) (
-      _: value: ''"${toString value}"''
-    ) iniWithDisk;
-
-    # Make a config ini file
-    iniFile =
-      runCommand "isle.ini"
-        {
-          passAsFile = [ "iniFile" ];
-
-          # Set the ISO path.
-          iniFile = lib.generators.toINI { } quotedIni;
-        }
-        ''
-          cp "$iniFilePath" "$out"
-        '';
-  in
-  {
-    inherit (isle-portable-unwrapped) version;
-    pname = "isle-portable-wrapped";
-
-    paths = [
-      isle-portable-unwrapped
-    ];
-
-    nativeBuildInputs = [
-      makeBinaryWrapper
-    ];
-
-    postBuild = ''
-      wrapProgram "$out/bin/isle" \
-        --add-flags "--ini ${iniFile}"
-    '';
-
-    passthru.unwrapped = isle-portable-unwrapped;
-
-    passthru.iniConfig = {
-      isle = {
-        diskpath = null;
-        cdpath = null;
-        mediapath = isle-portable-unwrapped;
-        savepath = "~/.local/share/isledecomp/isle";
-        "flip surfaces" = "false";
-        "full screen" = "true";
-        "exclusive full screen" = "true";
-        "wide view angle" = "true";
-        "3dsound" = "true";
-        "music" = "true";
-        "cursor sensitivity" = "4.000000";
-        "back buffers in video ram" = "-1";
-        "island quality" = "2";
-        "island texture" = "1";
-        "max lod" = "3.600000";
-        "max allowed extras" = "20";
-        "transition type" = "3";
-        "touch scheme" = "2";
-        "haptic" = "true";
-        "horizontal resolution" = "640";
-        "vertical resolution" = "480";
-        "exclusive x resolution" = "640";
-        "exclusive y resolution" = "480";
-        "exclusive framerate" = "60";
-        "frame delta" = "10";
-        "msaa" = "0";
-        "anisotropic" = "";
-      };
-
-      extensions = {
-        "texture loader" = "false";
-        "si loader" = "false";
-      };
-    };
-
-    meta = removeAttrs isle-portable-unwrapped.meta [ "position" ];
-  }
-)
