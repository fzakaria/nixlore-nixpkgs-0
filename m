From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _86box{,-with-roms}: rename from _86Box{,-with-roms}
Date: Sun, 08 Feb 2026 14:31:23 +0000
Message-ID: <488356.patch.9e8a3ab2f71b@nixpkgs.nixlore.dev>
In-Reply-To: <488356@nixpkgs.nixlore.dev>
References: <488356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488356/commits/9e8a3ab2f71b58b8e1d385f73f7a4cb19a36466e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/_8/_86Box/darwin.patch |  15 ---
 pkgs/by-name/_8/_86Box/package.nix  | 162 ----------------------------
 pkgs/by-name/_8/_86Box/update.sh    |  12 ---
 pkgs/by-name/_8/_86box/darwin.patch |  15 +++
 pkgs/by-name/_8/_86box/package.nix  | 162 ++++++++++++++++++++++++++++
 pkgs/by-name/_8/_86box/update.sh    |  12 +++
 pkgs/top-level/aliases.nix          |   2 +
 pkgs/top-level/all-packages.nix     |   2 +-
 8 files changed, 192 insertions(+), 190 deletions(-)
 delete mode 100644 pkgs/by-name/_8/_86Box/darwin.patch
 delete mode 100644 pkgs/by-name/_8/_86Box/package.nix
 delete mode 100755 pkgs/by-name/_8/_86Box/update.sh
 create mode 100644 pkgs/by-name/_8/_86box/darwin.patch
 create mode 100644 pkgs/by-name/_8/_86box/package.nix
 create mode 100755 pkgs/by-name/_8/_86box/update.sh

diff --git a/pkgs/by-name/_8/_86Box/darwin.patch b/pkgs/by-name/_8/_86Box/darwin.patch
deleted file mode 100644
index b63649c19d12..000000000000
--- a/pkgs/by-name/_8/_86Box/darwin.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/qt/qt_platform.cpp b/src/qt/qt_platform.cpp
-index 824f71023..1f38e4b5f 100644
---- a/src/qt/qt_platform.cpp
-+++ b/src/qt/qt_platform.cpp
-@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
-         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
- #endif
-     }
-+
-+    #ifdef __APPLE__
-+    rom_add_path("@out@/share/86Box/roms/");
-+    #endif
- }
- 
- void
diff --git a/pkgs/by-name/_8/_86Box/package.nix b/pkgs/by-name/_8/_86Box/package.nix
deleted file mode 100644
index 0edfd046ead7..000000000000
--- a/pkgs/by-name/_8/_86Box/package.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  makeWrapper,
-  freetype,
-  SDL2,
-  glib,
-  pcre2,
-  openal,
-  rtmidi,
-  fluidsynth,
-  jack2,
-  alsa-lib,
-  qt5,
-  libvncserver,
-  discord-gamesdk,
-  libpcap,
-  libslirp,
-  wayland,
-  wayland-scanner,
-  libsndfile,
-  flac,
-  libogg,
-  libvorbis,
-  libopus,
-  libmpg123,
-  libgcrypt,
-
-  enableDynarec ? with stdenv.hostPlatform; isx86 || isAarch,
-  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
-  enableVncRenderer ? false,
-  enableWayland ? stdenv.hostPlatform.isLinux,
-  unfreeEnableDiscord ? false,
-  unfreeEnableRoms ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "86Box";
-  version = "5.3";
-
-  src = fetchFromGitHub {
-    owner = "86Box";
-    repo = "86Box";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-n68Ghhsv15TzpOMH4dBTNxa6AYwqN5s2C5pyO9VVaco=";
-  };
-
-  patches = [
-    ./darwin.patch
-    # Fix build: Only make the fallthrough define available in C code
-    # https://github.com/86Box/86Box/issues/6607
-    (fetchpatch {
-      name = "fix-fallthrough-define-c-only.patch";
-      url = "https://github.com/86Box/86Box/commit/0092ce15de3efac108b961882f870a8c05e8c38f.patch";
-      hash = "sha256-DqjOtnyk6Zv9XHCLeuxD1wcLfvjGwGFvUWS0alXcchs=";
-    })
-  ];
-
-  postPatch = ''
-    substituteAllInPlace src/qt/qt_platform.cpp
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-    qt5.wrapQtAppsHook
-  ]
-  ++ lib.optionals enableWayland [
-    extra-cmake-modules
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    freetype
-    fluidsynth
-    SDL2
-    glib
-    openal
-    rtmidi
-    pcre2
-    jack2
-    libpcap
-    libslirp
-    qt5.qtbase
-    qt5.qttools
-    libsndfile
-    flac.dev
-    libogg.dev
-    libvorbis.dev
-    libopus.dev
-    libmpg123.dev
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
-  ++ lib.optional enableWayland wayland
-  ++ lib.optionals enableVncRenderer [
-    libvncserver
-    libgcrypt
-  ];
-
-  cmakeFlags =
-    lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_MACOSX_BUNDLE=OFF"
-    ++ lib.optional enableNewDynarec "-DNEW_DYNAREC=ON"
-    ++ lib.optional enableVncRenderer "-DVNC=ON"
-    ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"
-    ++ lib.optional (!unfreeEnableDiscord) "-DDISCORD=OFF";
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
-
-      for size in 48 64 72 96 128 192 256 512; do
-        install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
-          $src/src/unix/assets/"$size"x"$size"/net.86box.86Box.png
-      done;
-    ''
-    + lib.optionalString unfreeEnableRoms ''
-      mkdir -p $out/share/86Box
-      ln -s ${finalAttrs.passthru.roms} $out/share/86Box/roms
-    '';
-
-  passthru = {
-    roms = fetchFromGitHub {
-      owner = "86Box";
-      repo = "roms";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-7/xhhT29ijGNVlW7oJXdyJuhUwVs0b4dIUjc3lVtNEY=";
-    };
-    updateScript = ./update.sh;
-  };
-
-  # Some libraries are loaded dynamically, but QLibrary doesn't seem to search
-  # the runpath, so use a wrapper instead.
-  preFixup =
-    let
-      libPath = lib.makeLibraryPath ([ libpcap ] ++ lib.optional unfreeEnableDiscord discord-gamesdk);
-      libPathVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-    in
-    ''
-      makeWrapperArgs+=(--prefix ${libPathVar} : "${libPath}")
-    '';
-
-  meta = {
-    description = "Emulator of x86-based machines based on PCem";
-    mainProgram = "86Box";
-    homepage = "https://86box.net/";
-    changelog = "https://github.com/86Box/86Box/releases/tag/v${finalAttrs.version}";
-    license =
-      with lib.licenses;
-      [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
-    maintainers = with lib.maintainers; [
-      jchw
-      matteopacini
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/_8/_86Box/update.sh b/pkgs/by-name/_8/_86Box/update.sh
deleted file mode 100755
index 8af12478529f..000000000000
--- a/pkgs/by-name/_8/_86Box/update.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq nix-prefetch-github common-updater-scripts
-
-set -euo pipefail
-
-latest_release=$(curl --silent https://api.github.com/repos/86Box/86Box/releases/latest)
-version=$(jq -r '.tag_name' <<<"$latest_release" | cut -c2-)
-main_hash=$(nix-prefetch-github --json --rev "v$version" 86Box 86Box | jq -r '.hash')
-roms_hash=$(nix-prefetch-github --json --rev "v$version" 86Box roms | jq -r '.hash')
-
-update-source-version _86Box "_$version" "$main_hash"
-update-source-version _86Box "$version" "$roms_hash" --source-key=roms
diff --git a/pkgs/by-name/_8/_86box/darwin.patch b/pkgs/by-name/_8/_86box/darwin.patch
new file mode 100644
index 000000000000..b63649c19d12
--- /dev/null
+++ b/pkgs/by-name/_8/_86box/darwin.patch
@@ -0,0 +1,15 @@
+diff --git a/src/qt/qt_platform.cpp b/src/qt/qt_platform.cpp
+index 824f71023..1f38e4b5f 100644
+--- a/src/qt/qt_platform.cpp
++++ b/src/qt/qt_platform.cpp
+@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
+         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
+ #endif
+     }
++
++    #ifdef __APPLE__
++    rom_add_path("@out@/share/86Box/roms/");
++    #endif
+ }
+ 
+ void
diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
new file mode 100644
index 000000000000..0ab749273e29
--- /dev/null
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -0,0 +1,162 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  makeWrapper,
+  freetype,
+  SDL2,
+  glib,
+  pcre2,
+  openal,
+  rtmidi,
+  fluidsynth,
+  jack2,
+  alsa-lib,
+  qt5,
+  libvncserver,
+  discord-gamesdk,
+  libpcap,
+  libslirp,
+  wayland,
+  wayland-scanner,
+  libsndfile,
+  flac,
+  libogg,
+  libvorbis,
+  libopus,
+  libmpg123,
+  libgcrypt,
+
+  enableDynarec ? with stdenv.hostPlatform; isx86 || isAarch,
+  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
+  enableVncRenderer ? false,
+  enableWayland ? stdenv.hostPlatform.isLinux,
+  unfreeEnableDiscord ? false,
+  unfreeEnableRoms ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "86box";
+  version = "5.3";
+
+  src = fetchFromGitHub {
+    owner = "86Box";
+    repo = "86Box";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n68Ghhsv15TzpOMH4dBTNxa6AYwqN5s2C5pyO9VVaco=";
+  };
+
+  patches = [
+    ./darwin.patch
+    # Fix build: Only make the fallthrough define available in C code
+    # https://github.com/86Box/86Box/issues/6607
+    (fetchpatch {
+      name = "fix-fallthrough-define-c-only.patch";
+      url = "https://github.com/86Box/86Box/commit/0092ce15de3efac108b961882f870a8c05e8c38f.patch";
+      hash = "sha256-DqjOtnyk6Zv9XHCLeuxD1wcLfvjGwGFvUWS0alXcchs=";
+    })
+  ];
+
+  postPatch = ''
+    substituteAllInPlace src/qt/qt_platform.cpp
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+    qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals enableWayland [
+    extra-cmake-modules
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    freetype
+    fluidsynth
+    SDL2
+    glib
+    openal
+    rtmidi
+    pcre2
+    jack2
+    libpcap
+    libslirp
+    qt5.qtbase
+    qt5.qttools
+    libsndfile
+    flac.dev
+    libogg.dev
+    libvorbis.dev
+    libopus.dev
+    libmpg123.dev
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
+  ++ lib.optional enableWayland wayland
+  ++ lib.optionals enableVncRenderer [
+    libvncserver
+    libgcrypt
+  ];
+
+  cmakeFlags =
+    lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_MACOSX_BUNDLE=OFF"
+    ++ lib.optional enableNewDynarec "-DNEW_DYNAREC=ON"
+    ++ lib.optional enableVncRenderer "-DVNC=ON"
+    ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"
+    ++ lib.optional (!unfreeEnableDiscord) "-DDISCORD=OFF";
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
+
+      for size in 48 64 72 96 128 192 256 512; do
+        install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
+          $src/src/unix/assets/"$size"x"$size"/net.86box.86Box.png
+      done;
+    ''
+    + lib.optionalString unfreeEnableRoms ''
+      mkdir -p $out/share/86Box
+      ln -s ${finalAttrs.passthru.roms} $out/share/86Box/roms
+    '';
+
+  passthru = {
+    roms = fetchFromGitHub {
+      owner = "86Box";
+      repo = "roms";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-7/xhhT29ijGNVlW7oJXdyJuhUwVs0b4dIUjc3lVtNEY=";
+    };
+    updateScript = ./update.sh;
+  };
+
+  # Some libraries are loaded dynamically, but QLibrary doesn't seem to search
+  # the runpath, so use a wrapper instead.
+  preFixup =
+    let
+      libPath = lib.makeLibraryPath ([ libpcap ] ++ lib.optional unfreeEnableDiscord discord-gamesdk);
+      libPathVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+    in
+    ''
+      makeWrapperArgs+=(--prefix ${libPathVar} : "${libPath}")
+    '';
+
+  meta = {
+    description = "Emulator of x86-based machines based on PCem";
+    mainProgram = "86Box";
+    homepage = "https://86box.net/";
+    changelog = "https://github.com/86Box/86Box/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
+    maintainers = with lib.maintainers; [
+      jchw
+      matteopacini
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/_8/_86box/update.sh b/pkgs/by-name/_8/_86box/update.sh
new file mode 100755
index 000000000000..b9985e4ba62f
--- /dev/null
+++ b/pkgs/by-name/_8/_86box/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq nix-prefetch-github common-updater-scripts
+
+set -euo pipefail
+
+latest_release=$(curl --silent https://api.github.com/repos/86Box/86Box/releases/latest)
+version=$(jq -r '.tag_name' <<<"$latest_release" | cut -c2-)
+main_hash=$(nix-prefetch-github --json --rev "v$version" 86Box 86Box | jq -r '.hash')
+roms_hash=$(nix-prefetch-github --json --rev "v$version" 86Box roms | jq -r '.hash')
+
+update-source-version _86box "_$version" "$main_hash"
+update-source-version _86box "$version" "$roms_hash" --source-key=roms
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..cfa3640bd89b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -263,6 +263,8 @@ mapAliases {
 
   _0verkill = throw "'_0verkill' has been removed due to lack of maintenance"; # Added 2025-08-27
   _1password = throw "'_1password' has been renamed to/replaced by '_1password-cli'"; # Converted to throw 2025-10-27
+  _86Box = warnAlias "'_86Box' has been renamed to '_86box'" _86box; # Added 2026-02-08
+  _86Box-with-roms = warnAlias "'_86Box-with-roms' has been renamed to '_86box-with-roms'" _86box-with-roms; # Added 2026-02-08
   _2048-cli = throw "'_2048-cli' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
   _2048-cli-curses = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
   _2048-cli-terminal = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77e494af4b89..6184babfd8d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1168,7 +1168,7 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS
 
-  _86Box-with-roms = _86Box.override {
+  _86box-with-roms = _86box.override {
     unfreeEnableRoms = true;
     unfreeEnableDiscord = true;
   };
