From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mame: migrate to by-name
Date: Fri, 31 Oct 2025 14:40:31 +0000
Message-ID: <457262.patch.6f20da9b7040@nixpkgs.nixlore.dev>
In-Reply-To: <457262@nixpkgs.nixlore.dev>
References: <457262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457262/commits/6f20da9b704075cc974577bd78bc270ba7114a4a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mame/001-use-absolute-paths.diff          |  42 ---
 pkgs/applications/emulators/mame/default.nix  | 249 ------------------
 .../ma/mame/001-use-absolute-paths.diff       |  42 +++
 pkgs/by-name/ma/mame/package.nix              | 248 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 290 insertions(+), 293 deletions(-)
 delete mode 100644 pkgs/applications/emulators/mame/001-use-absolute-paths.diff
 delete mode 100644 pkgs/applications/emulators/mame/default.nix
 create mode 100644 pkgs/by-name/ma/mame/001-use-absolute-paths.diff
 create mode 100644 pkgs/by-name/ma/mame/package.nix

diff --git a/pkgs/applications/emulators/mame/001-use-absolute-paths.diff b/pkgs/applications/emulators/mame/001-use-absolute-paths.diff
deleted file mode 100644
index 2acd6b78e21f..000000000000
--- a/pkgs/applications/emulators/mame/001-use-absolute-paths.diff
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/src/emu/emuopts.cpp b/src/emu/emuopts.cpp
-index 834710c9eb0..6394ad8a7bc 100644
---- a/src/emu/emuopts.cpp
-+++ b/src/emu/emuopts.cpp
-@@ -42,16 +42,16 @@ const options_entry emu_options::s_option_entries[] =
- 	{ nullptr,                                           nullptr,     core_options::option_type::HEADER,     "CORE SEARCH PATH OPTIONS" },
- 	{ OPTION_PLUGINDATAPATH,                             ".",         core_options::option_type::PATH,       "path to base folder for plugin data (read/write)" },
- 	{ OPTION_MEDIAPATH ";rp;biospath;bp",                "roms",      core_options::option_type::MULTIPATH,  "path to ROM sets and hard disk images" },
--	{ OPTION_HASHPATH ";hash_directory;hash",            "hash",      core_options::option_type::MULTIPATH,  "path to software definition files" },
--	{ OPTION_SAMPLEPATH ";sp",                           "samples",   core_options::option_type::MULTIPATH,  "path to audio sample sets" },
--	{ OPTION_ARTPATH,                                    "artwork",   core_options::option_type::MULTIPATH,  "path to artwork files" },
--	{ OPTION_CTRLRPATH,                                  "ctrlr",     core_options::option_type::MULTIPATH,  "path to controller definitions" },
--	{ OPTION_INIPATH,                                    ".;ini;ini/presets",     core_options::option_type::MULTIPATH,     "path to ini files" },
--	{ OPTION_FONTPATH,                                   ".",         core_options::option_type::MULTIPATH,  "path to font files" },
-+	{ OPTION_HASHPATH ";hash_directory;hash",            "hash;@mamePath@/hash",      core_options::option_type::MULTIPATH,  "path to software definition files" },
-+	{ OPTION_SAMPLEPATH ";sp",                           "samples;@mamePath@/samples",   core_options::option_type::MULTIPATH,  "path to audio sample sets" },
-+	{ OPTION_ARTPATH,                                    "artwork;@mamePath@/artwork",   core_options::option_type::MULTIPATH,  "path to artwork files" },
-+	{ OPTION_CTRLRPATH,                                  "ctrlr;@mamePath@/ctrlr",     core_options::option_type::MULTIPATH,  "path to controller definitions" },
-+	{ OPTION_INIPATH,                                    ".;ini;ini/presets;@mamePath@/ini/presets",     core_options::option_type::MULTIPATH,     "path to ini files" },
-+	{ OPTION_FONTPATH,                                   ".;@mamePath@",         core_options::option_type::MULTIPATH,  "path to font files" },
- 	{ OPTION_CHEATPATH,                                  "cheat",     core_options::option_type::MULTIPATH,  "path to cheat files" },
- 	{ OPTION_CROSSHAIRPATH,                              "crosshair", core_options::option_type::MULTIPATH,  "path to crosshair files" },
--	{ OPTION_PLUGINSPATH,                                "plugins",   core_options::option_type::MULTIPATH,  "path to plugin files" },
--	{ OPTION_LANGUAGEPATH,                               "language",  core_options::option_type::MULTIPATH,  "path to UI translation files" },
-+	{ OPTION_PLUGINSPATH,                                "plugins;@mamePath@/plugins",   core_options::option_type::MULTIPATH,  "path to plugin files" },
-+	{ OPTION_LANGUAGEPATH,                               "language;@mamePath@/language",  core_options::option_type::MULTIPATH,  "path to UI translation files" },
- 	{ OPTION_SWPATH,                                     "software",  core_options::option_type::MULTIPATH,  "path to loose software" },
- 
- 	// output directory options
-diff --git a/src/osd/modules/lib/osdobj_common.cpp b/src/osd/modules/lib/osdobj_common.cpp
-index 82fabfdc0ba..eefdaba7fbe 100644
---- a/src/osd/modules/lib/osdobj_common.cpp
-+++ b/src/osd/modules/lib/osdobj_common.cpp
-@@ -158,7 +158,7 @@ const options_entry osd_options::s_option_entries[] =
- 	{ OSDOPTION_NETWORK_PROVIDER,                OSDOPTVAL_AUTO,   core_options::option_type::STRING,    "Emulated networking provider: " },
- 
- 	{ nullptr,                                   nullptr,           core_options::option_type::HEADER,   "BGFX POST-PROCESSING OPTIONS" },
--	{ OSDOPTION_BGFX_PATH,                       "bgfx",            core_options::option_type::PATH,     "path to BGFX-related files" },
-+	{ OSDOPTION_BGFX_PATH,                       "@mamePath@/bgfx",            core_options::option_type::PATH,     "path to BGFX-related files" },
- 	{ OSDOPTION_BGFX_BACKEND,                    "auto",            core_options::option_type::STRING,   "BGFX backend to use (d3d9, d3d11, d3d12, metal, opengl, gles, vulkan)" },
- 	{ OSDOPTION_BGFX_DEBUG,                      "0",               core_options::option_type::BOOLEAN,  "enable BGFX debugging statistics" },
- 	{ OSDOPTION_BGFX_SCREEN_CHAINS,              "",                core_options::option_type::STRING,   "comma-delimited list of screen chain JSON names, colon-delimited per-window" },
diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
deleted file mode 100644
index 9db7a75cc8f6..000000000000
--- a/pkgs/applications/emulators/mame/default.nix
+++ /dev/null
@@ -1,249 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  alsa-lib,
-  SDL2,
-  SDL2_ttf,
-  copyDesktopItems,
-  expat,
-  fetchurl,
-  flac,
-  fontconfig,
-  glm,
-  installShellFiles,
-  libxi,
-  libxinerama,
-  libjpeg,
-  libpcap,
-  libpulseaudio,
-  makeDesktopItem,
-  makeWrapper,
-  pkg-config,
-  portaudio,
-  portmidi,
-  pugixml,
-  python3,
-  qtbase,
-  rapidjson,
-  sqlite,
-  utf8proc,
-  versionCheckHook,
-  which,
-  wrapQtAppsHook,
-  writeScript,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mame";
-  version = "0.285";
-  srcVersion = builtins.replaceStrings [ "." ] [ "" ] version;
-
-  src = fetchFromGitHub {
-    owner = "mamedev";
-    repo = "mame";
-    rev = "mame${srcVersion}";
-    hash = "sha256-vuGQ1VOjIAEopV4X+qP1k+bgH7lJJLZ9RtYevUxgIQg=";
-  };
-
-  outputs = [
-    "out"
-    "tools"
-  ];
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "CXX=${stdenv.cc.targetPrefix}c++"
-    "TOOLS=1"
-    "USE_LIBSDL=1"
-    # "USE_SYSTEM_LIB_ASIO=1"
-    "USE_SYSTEM_LIB_EXPAT=1"
-    "USE_SYSTEM_LIB_FLAC=1"
-    "USE_SYSTEM_LIB_GLM=1"
-    "USE_SYSTEM_LIB_JPEG=1"
-    # https://www.mamedev.org/?p=523
-    # "USE_SYSTEM_LIB_LUA=1"
-    "USE_SYSTEM_LIB_PORTAUDIO=1"
-    "USE_SYSTEM_LIB_PORTMIDI=1"
-    "USE_SYSTEM_LIB_PUGIXML=1"
-    "USE_SYSTEM_LIB_RAPIDJSON=1"
-    "USE_SYSTEM_LIB_UTF8PROC=1"
-    "USE_SYSTEM_LIB_SQLITE3=1"
-    "USE_SYSTEM_LIB_ZLIB=1"
-  ];
-
-  # https://docs.mamedev.org/initialsetup/compilingmame.html
-  buildInputs = [
-    expat
-    zlib
-    flac
-    portmidi
-    portaudio
-    utf8proc
-    libjpeg
-    rapidjson
-    pugixml
-    glm
-    SDL2
-    SDL2_ttf
-    sqlite
-    qtbase
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    libpulseaudio
-    libxinerama
-    libxi
-    fontconfig
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libpcap
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    installShellFiles
-    makeWrapper
-    pkg-config
-    python3
-    which
-    wrapQtAppsHook
-  ];
-
-  patches = [
-    # by default MAME assumes that paths with stock resources are relative and
-    # that you run MAME changing to install directory, so we add absolute paths
-    # here
-    ./001-use-absolute-paths.diff
-  ];
-
-  # Since the bug described in https://github.com/NixOS/nixpkgs/issues/135438,
-  # it is not possible to use substituteAll
-  postPatch = ''
-    for file in src/emu/emuopts.cpp src/osd/modules/lib/osdobj_common.cpp; do
-      substituteInPlace "$file" \
-        --subst-var-by mamePath "$out/opt/mame"
-    done
-  ''
-  # MAME's build system uses `sw_vers` to test whether it needs to link with
-  # the Metal framework or not. However:
-  # a) that would return the build system's version, not the target's, and
-  # b) it can't actually find `sw_vers` in $PATH, so it thinks it's on macOS
-  #    version 0, and doesn't link with Metal - causing missing symbol errors
-  #    when it gets to the link step, because other parts of the build system
-  #    _do_ use the correct target version number.
-  # This replaces the `sw_vers` call with the macOS version actually being
-  # targeted, so everything gets linked correctly.
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for file in scripts/src/osd/{mac,sdl}.lua; do
-      substituteInPlace "$file" --replace-fail \
-        'backtick("sw_vers -productVersion")' \
-        "os.getenv('MACOSX_DEPLOYMENT_TARGET') or '$darwinMinVersion'"
-      done
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "MAME";
-      desktopName = "MAME";
-      exec = "mame";
-      icon = "mame";
-      type = "Application";
-      genericName = "MAME is a multi-purpose emulation framework";
-      comment = "Play vintage games using the MAME emulator";
-      categories = [
-        "Game"
-        "Emulator"
-      ];
-      keywords = [
-        "Game"
-        "Emulator"
-        "Arcade"
-      ];
-    })
-  ];
-
-  # TODO: copy shaders from src/osd/modules/opengl/shader/glsl*.*h
-  # to the final package after we figure out how they work
-  installPhase =
-    let
-      icon = fetchurl {
-        url = "https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-icon-theme/4256be4cf56870aa1fbd85c48cafeafa187160e0/Papirus/32x32/apps/mame.svg";
-        hash = "sha256-s44Xl9UGizmddd/ugwABovM8w35P0lW9ByB69MIpG+E=";
-      };
-    in
-    ''
-      runHook preInstall
-
-      # mame
-      mkdir -p $out/opt/mame
-
-      install -Dm755 mame -t $out/bin
-      install -Dm644 ${icon} $out/share/icons/hicolor/scalable/apps/mame.svg
-      installManPage docs/man/*.1 docs/man/*.6
-      cp -ar {artwork,bgfx,plugins,language,ctrlr,keymaps,hash} $out/opt/mame
-
-      # mame-tools
-      for _tool in castool chdman floptool imgtool jedutil ldresample ldverify \
-                   nltool nlwav pngcmp regrep romcmp split srcclean testkeys \
-                   unidasm; do
-         install -Dm755 $_tool -t $tools/bin
-      done
-      mv $tools/bin/{,mame-}split
-
-      runHook postInstall
-    '';
-
-  # man1 is the tools documentation, man6 is the emulator documentation
-  # Need to be done in postFixup otherwise multi-output hook will move it back to $out
-  postFixup = ''
-    moveToOutput share/man/man1 $tools
-  '';
-
-  enableParallelBuilding = true;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "-h";
-
-  passthru.updateScript = writeScript "mame-update-script" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts jq
-
-    set -eu -o pipefail
-
-    latest_version=$(curl -s https://api.github.com/repos/mamedev/mame/releases/latest | jq --raw-output .tag_name)
-    update-source-version mame "''${latest_version/mame0/0.}"
-  '';
-
-  meta = {
-    homepage = "https://www.mamedev.org/";
-    description = "Multi-purpose emulation framework";
-    longDescription = ''
-      MAME's purpose is to preserve decades of software history. As electronic
-      technology continues to rush forward, MAME prevents this important
-      "vintage" software from being lost and forgotten. This is achieved by
-      documenting the hardware and how it functions. The source code to MAME
-      serves as this documentation. The fact that the software is usable serves
-      primarily to validate the accuracy of the documentation (how else can you
-      prove that you have recreated the hardware faithfully?). Over time, MAME
-      (originally stood for Multiple Arcade Machine Emulator) absorbed the
-      sister-project MESS (Multi Emulator Super System), so MAME now documents a
-      wide variety of (mostly vintage) computers, video game consoles and
-      calculators, in addition to the arcade video games that were its initial
-      focus.
-    '';
-    changelog = "https://github.com/mamedev/mame/releases/download/mame${srcVersion}/whatsnew_${srcVersion}.txt";
-    license = with lib.licenses; [
-      bsd3
-      gpl2Plus
-    ];
-    maintainers = with lib.maintainers; [
-      thiagokokada
-      DimitarNestorov
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "mame";
-  };
-}
diff --git a/pkgs/by-name/ma/mame/001-use-absolute-paths.diff b/pkgs/by-name/ma/mame/001-use-absolute-paths.diff
new file mode 100644
index 000000000000..2acd6b78e21f
--- /dev/null
+++ b/pkgs/by-name/ma/mame/001-use-absolute-paths.diff
@@ -0,0 +1,42 @@
+diff --git a/src/emu/emuopts.cpp b/src/emu/emuopts.cpp
+index 834710c9eb0..6394ad8a7bc 100644
+--- a/src/emu/emuopts.cpp
++++ b/src/emu/emuopts.cpp
+@@ -42,16 +42,16 @@ const options_entry emu_options::s_option_entries[] =
+ 	{ nullptr,                                           nullptr,     core_options::option_type::HEADER,     "CORE SEARCH PATH OPTIONS" },
+ 	{ OPTION_PLUGINDATAPATH,                             ".",         core_options::option_type::PATH,       "path to base folder for plugin data (read/write)" },
+ 	{ OPTION_MEDIAPATH ";rp;biospath;bp",                "roms",      core_options::option_type::MULTIPATH,  "path to ROM sets and hard disk images" },
+-	{ OPTION_HASHPATH ";hash_directory;hash",            "hash",      core_options::option_type::MULTIPATH,  "path to software definition files" },
+-	{ OPTION_SAMPLEPATH ";sp",                           "samples",   core_options::option_type::MULTIPATH,  "path to audio sample sets" },
+-	{ OPTION_ARTPATH,                                    "artwork",   core_options::option_type::MULTIPATH,  "path to artwork files" },
+-	{ OPTION_CTRLRPATH,                                  "ctrlr",     core_options::option_type::MULTIPATH,  "path to controller definitions" },
+-	{ OPTION_INIPATH,                                    ".;ini;ini/presets",     core_options::option_type::MULTIPATH,     "path to ini files" },
+-	{ OPTION_FONTPATH,                                   ".",         core_options::option_type::MULTIPATH,  "path to font files" },
++	{ OPTION_HASHPATH ";hash_directory;hash",            "hash;@mamePath@/hash",      core_options::option_type::MULTIPATH,  "path to software definition files" },
++	{ OPTION_SAMPLEPATH ";sp",                           "samples;@mamePath@/samples",   core_options::option_type::MULTIPATH,  "path to audio sample sets" },
++	{ OPTION_ARTPATH,                                    "artwork;@mamePath@/artwork",   core_options::option_type::MULTIPATH,  "path to artwork files" },
++	{ OPTION_CTRLRPATH,                                  "ctrlr;@mamePath@/ctrlr",     core_options::option_type::MULTIPATH,  "path to controller definitions" },
++	{ OPTION_INIPATH,                                    ".;ini;ini/presets;@mamePath@/ini/presets",     core_options::option_type::MULTIPATH,     "path to ini files" },
++	{ OPTION_FONTPATH,                                   ".;@mamePath@",         core_options::option_type::MULTIPATH,  "path to font files" },
+ 	{ OPTION_CHEATPATH,                                  "cheat",     core_options::option_type::MULTIPATH,  "path to cheat files" },
+ 	{ OPTION_CROSSHAIRPATH,                              "crosshair", core_options::option_type::MULTIPATH,  "path to crosshair files" },
+-	{ OPTION_PLUGINSPATH,                                "plugins",   core_options::option_type::MULTIPATH,  "path to plugin files" },
+-	{ OPTION_LANGUAGEPATH,                               "language",  core_options::option_type::MULTIPATH,  "path to UI translation files" },
++	{ OPTION_PLUGINSPATH,                                "plugins;@mamePath@/plugins",   core_options::option_type::MULTIPATH,  "path to plugin files" },
++	{ OPTION_LANGUAGEPATH,                               "language;@mamePath@/language",  core_options::option_type::MULTIPATH,  "path to UI translation files" },
+ 	{ OPTION_SWPATH,                                     "software",  core_options::option_type::MULTIPATH,  "path to loose software" },
+ 
+ 	// output directory options
+diff --git a/src/osd/modules/lib/osdobj_common.cpp b/src/osd/modules/lib/osdobj_common.cpp
+index 82fabfdc0ba..eefdaba7fbe 100644
+--- a/src/osd/modules/lib/osdobj_common.cpp
++++ b/src/osd/modules/lib/osdobj_common.cpp
+@@ -158,7 +158,7 @@ const options_entry osd_options::s_option_entries[] =
+ 	{ OSDOPTION_NETWORK_PROVIDER,                OSDOPTVAL_AUTO,   core_options::option_type::STRING,    "Emulated networking provider: " },
+ 
+ 	{ nullptr,                                   nullptr,           core_options::option_type::HEADER,   "BGFX POST-PROCESSING OPTIONS" },
+-	{ OSDOPTION_BGFX_PATH,                       "bgfx",            core_options::option_type::PATH,     "path to BGFX-related files" },
++	{ OSDOPTION_BGFX_PATH,                       "@mamePath@/bgfx",            core_options::option_type::PATH,     "path to BGFX-related files" },
+ 	{ OSDOPTION_BGFX_BACKEND,                    "auto",            core_options::option_type::STRING,   "BGFX backend to use (d3d9, d3d11, d3d12, metal, opengl, gles, vulkan)" },
+ 	{ OSDOPTION_BGFX_DEBUG,                      "0",               core_options::option_type::BOOLEAN,  "enable BGFX debugging statistics" },
+ 	{ OSDOPTION_BGFX_SCREEN_CHAINS,              "",                core_options::option_type::STRING,   "comma-delimited list of screen chain JSON names, colon-delimited per-window" },
diff --git a/pkgs/by-name/ma/mame/package.nix b/pkgs/by-name/ma/mame/package.nix
new file mode 100644
index 000000000000..9aff002a0f9f
--- /dev/null
+++ b/pkgs/by-name/ma/mame/package.nix
@@ -0,0 +1,248 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  SDL2,
+  SDL2_ttf,
+  copyDesktopItems,
+  expat,
+  fetchurl,
+  flac,
+  fontconfig,
+  glm,
+  installShellFiles,
+  libxi,
+  libxinerama,
+  libjpeg,
+  libpcap,
+  libpulseaudio,
+  makeDesktopItem,
+  makeWrapper,
+  pkg-config,
+  portaudio,
+  portmidi,
+  pugixml,
+  python3,
+  libsForQt5,
+  rapidjson,
+  sqlite,
+  utf8proc,
+  versionCheckHook,
+  which,
+  writeScript,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mame";
+  version = "0.285";
+  srcVersion = builtins.replaceStrings [ "." ] [ "" ] version;
+
+  src = fetchFromGitHub {
+    owner = "mamedev";
+    repo = "mame";
+    rev = "mame${srcVersion}";
+    hash = "sha256-vuGQ1VOjIAEopV4X+qP1k+bgH7lJJLZ9RtYevUxgIQg=";
+  };
+
+  outputs = [
+    "out"
+    "tools"
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "TOOLS=1"
+    "USE_LIBSDL=1"
+    # "USE_SYSTEM_LIB_ASIO=1"
+    "USE_SYSTEM_LIB_EXPAT=1"
+    "USE_SYSTEM_LIB_FLAC=1"
+    "USE_SYSTEM_LIB_GLM=1"
+    "USE_SYSTEM_LIB_JPEG=1"
+    # https://www.mamedev.org/?p=523
+    # "USE_SYSTEM_LIB_LUA=1"
+    "USE_SYSTEM_LIB_PORTAUDIO=1"
+    "USE_SYSTEM_LIB_PORTMIDI=1"
+    "USE_SYSTEM_LIB_PUGIXML=1"
+    "USE_SYSTEM_LIB_RAPIDJSON=1"
+    "USE_SYSTEM_LIB_UTF8PROC=1"
+    "USE_SYSTEM_LIB_SQLITE3=1"
+    "USE_SYSTEM_LIB_ZLIB=1"
+  ];
+
+  # https://docs.mamedev.org/initialsetup/compilingmame.html
+  buildInputs = [
+    expat
+    zlib
+    flac
+    portmidi
+    portaudio
+    utf8proc
+    libjpeg
+    rapidjson
+    pugixml
+    glm
+    SDL2
+    SDL2_ttf
+    sqlite
+    libsForQt5.qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libpulseaudio
+    libxinerama
+    libxi
+    fontconfig
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libpcap
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    installShellFiles
+    makeWrapper
+    pkg-config
+    python3
+    which
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  patches = [
+    # by default MAME assumes that paths with stock resources are relative and
+    # that you run MAME changing to install directory, so we add absolute paths
+    # here
+    ./001-use-absolute-paths.diff
+  ];
+
+  # Since the bug described in https://github.com/NixOS/nixpkgs/issues/135438,
+  # it is not possible to use substituteAll
+  postPatch = ''
+    for file in src/emu/emuopts.cpp src/osd/modules/lib/osdobj_common.cpp; do
+      substituteInPlace "$file" \
+        --subst-var-by mamePath "$out/opt/mame"
+    done
+  ''
+  # MAME's build system uses `sw_vers` to test whether it needs to link with
+  # the Metal framework or not. However:
+  # a) that would return the build system's version, not the target's, and
+  # b) it can't actually find `sw_vers` in $PATH, so it thinks it's on macOS
+  #    version 0, and doesn't link with Metal - causing missing symbol errors
+  #    when it gets to the link step, because other parts of the build system
+  #    _do_ use the correct target version number.
+  # This replaces the `sw_vers` call with the macOS version actually being
+  # targeted, so everything gets linked correctly.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for file in scripts/src/osd/{mac,sdl}.lua; do
+      substituteInPlace "$file" --replace-fail \
+        'backtick("sw_vers -productVersion")' \
+        "os.getenv('MACOSX_DEPLOYMENT_TARGET') or '$darwinMinVersion'"
+      done
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "MAME";
+      desktopName = "MAME";
+      exec = "mame";
+      icon = "mame";
+      type = "Application";
+      genericName = "MAME is a multi-purpose emulation framework";
+      comment = "Play vintage games using the MAME emulator";
+      categories = [
+        "Game"
+        "Emulator"
+      ];
+      keywords = [
+        "Game"
+        "Emulator"
+        "Arcade"
+      ];
+    })
+  ];
+
+  # TODO: copy shaders from src/osd/modules/opengl/shader/glsl*.*h
+  # to the final package after we figure out how they work
+  installPhase =
+    let
+      icon = fetchurl {
+        url = "https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-icon-theme/4256be4cf56870aa1fbd85c48cafeafa187160e0/Papirus/32x32/apps/mame.svg";
+        hash = "sha256-s44Xl9UGizmddd/ugwABovM8w35P0lW9ByB69MIpG+E=";
+      };
+    in
+    ''
+      runHook preInstall
+
+      # mame
+      mkdir -p $out/opt/mame
+
+      install -Dm755 mame -t $out/bin
+      install -Dm644 ${icon} $out/share/icons/hicolor/scalable/apps/mame.svg
+      installManPage docs/man/*.1 docs/man/*.6
+      cp -ar {artwork,bgfx,plugins,language,ctrlr,keymaps,hash} $out/opt/mame
+
+      # mame-tools
+      for _tool in castool chdman floptool imgtool jedutil ldresample ldverify \
+                   nltool nlwav pngcmp regrep romcmp split srcclean testkeys \
+                   unidasm; do
+         install -Dm755 $_tool -t $tools/bin
+      done
+      mv $tools/bin/{,mame-}split
+
+      runHook postInstall
+    '';
+
+  # man1 is the tools documentation, man6 is the emulator documentation
+  # Need to be done in postFixup otherwise multi-output hook will move it back to $out
+  postFixup = ''
+    moveToOutput share/man/man1 $tools
+  '';
+
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-h";
+
+  passthru.updateScript = writeScript "mame-update-script" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts jq
+
+    set -eu -o pipefail
+
+    latest_version=$(curl -s https://api.github.com/repos/mamedev/mame/releases/latest | jq --raw-output .tag_name)
+    update-source-version mame "''${latest_version/mame0/0.}"
+  '';
+
+  meta = {
+    homepage = "https://www.mamedev.org/";
+    description = "Multi-purpose emulation framework";
+    longDescription = ''
+      MAME's purpose is to preserve decades of software history. As electronic
+      technology continues to rush forward, MAME prevents this important
+      "vintage" software from being lost and forgotten. This is achieved by
+      documenting the hardware and how it functions. The source code to MAME
+      serves as this documentation. The fact that the software is usable serves
+      primarily to validate the accuracy of the documentation (how else can you
+      prove that you have recreated the hardware faithfully?). Over time, MAME
+      (originally stood for Multiple Arcade Machine Emulator) absorbed the
+      sister-project MESS (Multi Emulator Super System), so MAME now documents a
+      wide variety of (mostly vintage) computers, video game consoles and
+      calculators, in addition to the arcade video games that were its initial
+      focus.
+    '';
+    changelog = "https://github.com/mamedev/mame/releases/download/mame${srcVersion}/whatsnew_${srcVersion}.txt";
+    license = with lib.licenses; [
+      bsd3
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [
+      thiagokokada
+      DimitarNestorov
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "mame";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e48ec77acdb..00b642e88507 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1215,8 +1215,6 @@ with pkgs;
 
   libmirage = callPackage ../applications/emulators/cdemu/libmirage.nix { };
 
-  mame = libsForQt5.callPackage ../applications/emulators/mame { };
-
   mame-tools = lib.addMetaAttrs {
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
