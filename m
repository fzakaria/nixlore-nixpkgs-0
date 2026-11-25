From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telegram-desktop: migrate to by-name, use kdePackages scope
Date: Wed, 25 Nov 2026 22:36:38 +0000
Message-ID: <593325.patch.47d5a7bcbf95@nixpkgs.nixlore.dev>
In-Reply-To: <593325@nixpkgs.nixlore.dev>
References: <593325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593325/commits/47d5a7bcbf95d79046878021499f7cac359a6af0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/default.nix     |  77 ---------
 .../telegram/telegram-desktop/tg_owt.nix      | 104 ------------
 .../telegram/telegram-desktop/unwrapped.nix   | 157 ------------------
 pkgs/by-name/te/telegram-desktop/package.nix  |  72 ++++++++
 pkgs/by-name/te/telegram-desktop/tg_owt.nix   | 104 ++++++++++++
 .../by-name/te/telegram-desktop/unwrapped.nix | 153 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 329 insertions(+), 342 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
 create mode 100644 pkgs/by-name/te/telegram-desktop/package.nix
 create mode 100644 pkgs/by-name/te/telegram-desktop/tg_owt.nix
 create mode 100644 pkgs/by-name/te/telegram-desktop/unwrapped.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
deleted file mode 100644
index 67f074899154..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  callPackage,
-  lib,
-  stdenv,
-  pname ? "telegram-desktop",
-  unwrapped ? callPackage ./unwrapped.nix { inherit stdenv; },
-  qtbase,
-  qtimageformats,
-  qtsvg,
-  qtwayland,
-  kimageformats,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
-  geoclue2,
-  glib-networking,
-  webkitgtk_4_1,
-  withWebkit ? true,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname;
-  inherit (finalAttrs.unwrapped) version meta passthru;
-
-  inherit unwrapped;
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ]
-  ++ lib.optionals withWebkit [
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    qtbase
-    qtimageformats
-    qtsvg
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    kimageformats
-    qtwayland
-  ]
-  ++ lib.optionals withWebkit [
-    glib-networking
-  ];
-
-  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [
-      geoclue2
-      webkitgtk_4_1
-    ])
-  ];
-
-  dontUnpack = true;
-  dontWrapGApps = true;
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  installPhase = ''
-    runHook preInstall
-    cp -r "$unwrapped" "$out"
-    runHook postInstall
-  '';
-
-  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux && withWebkit) ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  postFixup =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace $out/share/dbus-1/services/* \
-        --replace-fail "$unwrapped" "$out"
-    '';
-})
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
deleted file mode 100644
index c1b7fb3d1a6c..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  ninja,
-  python3,
-  libjpeg,
-  openssl,
-  libopus,
-  ffmpeg,
-  openh264,
-  crc32c,
-  libvpx,
-  libx11,
-  libxtst,
-  libxcomposite,
-  libxdamage,
-  libxext,
-  libxrender,
-  libxrandr,
-  libxi,
-  glib,
-  abseil-cpp,
-  pipewire,
-  libgbm,
-  libdrm,
-  libGL,
-  apple-sdk_15,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "tg_owt";
-  version = "0-unstable-2026-11-11";
-
-  src = fetchFromGitHub {
-    owner = "desktop-app";
-    repo = "tg_owt";
-    rev = "c309069c2e70e2e149d600f72e86c37bb1f8b492";
-    hash = "sha256-uh0H9HVUuS8Lu1KQWgqSXEdcU2Rzs6beByJ14A7nOEg=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
-      --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
-      --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
-      --replace-fail '"libgbm.so.1"' '"${lib.getLib libgbm}/lib/libgbm.so.1"' \
-      --replace-fail '"libdrm.so.2"' '"${lib.getLib libdrm}/lib/libdrm.so.2"'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    ninja
-    python3
-  ];
-
-  propagatedBuildInputs = [
-    libjpeg
-    openssl
-    libopus
-    ffmpeg
-    openh264
-    crc32c
-    libvpx
-    abseil-cpp
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libx11
-    libxtst
-    libxcomposite
-    libxdamage
-    libxext
-    libxrender
-    libxrandr
-    libxi
-    glib
-    pipewire
-    libgbm
-    libdrm
-    libGL
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-  ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Fork of Google's webrtc library for telegram-desktop";
-    homepage = "https://github.com/desktop-app/tg_owt";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ oxalica ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
deleted file mode 100644
index 8040a301cf3e..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  callPackage,
-  pkg-config,
-  cmake,
-  ninja,
-  python3,
-  qtshadertools,
-  tdlib,
-  tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
-  qtbase,
-  qtsvg,
-  qtwayland,
-  kcoreaddons,
-  lz4,
-  xxhash,
-  ffmpeg,
-  protobuf,
-  openal-soft,
-  minizip-ng-compat,
-  range-v3,
-  tl-expected,
-  hunspell,
-  gobject-introspection,
-  rnnoise,
-  microsoft-gsl,
-  boost,
-  ada,
-  pango,
-  tlottie,
-  libfido2,
-  libavif,
-  libheif,
-  libjxl,
-  libicns,
-  wallet-engine,
-  apple-sdk_15,
-  swift,
-  nix-update-script,
-}:
-
-# Main reference:
-# - This package was originally based on the Arch package but all patches are now upstreamed:
-#   https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop
-# Other references that could be useful:
-# - https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD
-# - https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "telegram-desktop-unwrapped";
-  version = "7.4.4";
-
-  src = fetchFromGitHub {
-    owner = "telegramdesktop";
-    repo = "tdesktop";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-qZx3zNIc1sehz1zi4lnDHB/9rO8SJ3Ovjhog2aXTbgg=";
-  };
-
-  postPatch = ''
-    substituteInPlace Telegram/cmake/telegram_apple_swift_runtime.cmake \
-     --replace-warn 'COMMAND "''${swift_bin_dir}/swift-stdlib-tool"' 'COMMAND true' \
-     --replace-warn 'COMMAND xcrun swift-stdlib-tool'                'COMMAND true'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    ninja
-    python3
-    qtshadertools
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gobject-introspection
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    swift
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    lz4
-    xxhash
-    ffmpeg
-    openal-soft
-    minizip-ng-compat
-    range-v3
-    tl-expected
-    rnnoise
-    tg_owt
-    microsoft-gsl
-    boost
-    ada
-    libfido2
-    (tdlib.override { tde2eOnly = true; })
-    tlottie
-    wallet-engine
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    protobuf
-    qtwayland
-    kcoreaddons
-    hunspell
-    pango
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-    libicns
-    libavif
-    libheif
-    libjxl
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    # We're allowed to used the API ID of the Snap package:
-    (lib.cmakeFeature "TDESKTOP_API_ID" "611335")
-    (lib.cmakeFeature "TDESKTOP_API_HASH" "d524b414d21f4d37f08684c1df41ac9c")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "CMAKE_Swift_COMPILER_TARGET" stdenv.hostPlatform.swift.triple)
-  ];
-
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r ${finalAttrs.meta.mainProgram}.app $out/Applications
-    ln -sr $out/{Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS,bin}
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit tg_owt;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Telegram Desktop messaging app";
-    longDescription = ''
-      Desktop client for the Telegram messenger, based on the Telegram API and
-      the MTProto secure protocol.
-    '';
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    homepage = "https://desktop.telegram.org/";
-    changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ nickcao ];
-    mainProgram = "Telegram";
-  };
-})
diff --git a/pkgs/by-name/te/telegram-desktop/package.nix b/pkgs/by-name/te/telegram-desktop/package.nix
new file mode 100644
index 000000000000..719f2261cf2e
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/package.nix
@@ -0,0 +1,72 @@
+{
+  callPackage,
+  lib,
+  stdenv,
+  pname ? "telegram-desktop",
+  unwrapped ? callPackage ./unwrapped.nix { inherit stdenv; },
+  kdePackages,
+  wrapGAppsHook3,
+  geoclue2,
+  glib-networking,
+  webkitgtk_4_1,
+  withWebkit ? true,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit (finalAttrs.unwrapped) version meta passthru;
+
+  inherit unwrapped;
+
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+  ]
+  ++ lib.optionals withWebkit [
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtimageformats
+    kdePackages.qtsvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    kdePackages.kimageformats
+    kdePackages.qtwayland
+  ]
+  ++ lib.optionals withWebkit [
+    glib-networking
+  ];
+
+  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      geoclue2
+      webkitgtk_4_1
+    ])
+  ];
+
+  dontUnpack = true;
+  dontWrapGApps = true;
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  installPhase = ''
+    runHook preInstall
+    cp -r "$unwrapped" "$out"
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux && withWebkit) ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace $out/share/dbus-1/services/* \
+        --replace-fail "$unwrapped" "$out"
+    '';
+})
diff --git a/pkgs/by-name/te/telegram-desktop/tg_owt.nix b/pkgs/by-name/te/telegram-desktop/tg_owt.nix
new file mode 100644
index 000000000000..c1b7fb3d1a6c
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/tg_owt.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  libjpeg,
+  openssl,
+  libopus,
+  ffmpeg,
+  openh264,
+  crc32c,
+  libvpx,
+  libx11,
+  libxtst,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxrender,
+  libxrandr,
+  libxi,
+  glib,
+  abseil-cpp,
+  pipewire,
+  libgbm,
+  libdrm,
+  libGL,
+  apple-sdk_15,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "tg_owt";
+  version = "0-unstable-2026-11-11";
+
+  src = fetchFromGitHub {
+    owner = "desktop-app";
+    repo = "tg_owt";
+    rev = "c309069c2e70e2e149d600f72e86c37bb1f8b492";
+    hash = "sha256-uh0H9HVUuS8Lu1KQWgqSXEdcU2Rzs6beByJ14A7nOEg=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
+      --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
+      --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
+      --replace-fail '"libgbm.so.1"' '"${lib.getLib libgbm}/lib/libgbm.so.1"' \
+      --replace-fail '"libdrm.so.2"' '"${lib.getLib libdrm}/lib/libdrm.so.2"'
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+    python3
+  ];
+
+  propagatedBuildInputs = [
+    libjpeg
+    openssl
+    libopus
+    ffmpeg
+    openh264
+    crc32c
+    libvpx
+    abseil-cpp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxtst
+    libxcomposite
+    libxdamage
+    libxext
+    libxrender
+    libxrandr
+    libxi
+    glib
+    pipewire
+    libgbm
+    libdrm
+    libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fork of Google's webrtc library for telegram-desktop";
+    homepage = "https://github.com/desktop-app/tg_owt";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ oxalica ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/te/telegram-desktop/unwrapped.nix b/pkgs/by-name/te/telegram-desktop/unwrapped.nix
new file mode 100644
index 000000000000..a87b8cea35a3
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/unwrapped.nix
@@ -0,0 +1,153 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  tdlib,
+  tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
+  kdePackages,
+  lz4,
+  xxhash,
+  ffmpeg,
+  protobuf,
+  openal-soft,
+  minizip-ng-compat,
+  range-v3,
+  tl-expected,
+  hunspell,
+  gobject-introspection,
+  rnnoise,
+  microsoft-gsl,
+  boost,
+  ada,
+  pango,
+  tlottie,
+  libfido2,
+  libavif,
+  libheif,
+  libjxl,
+  libicns,
+  wallet-engine,
+  apple-sdk_15,
+  swift,
+  nix-update-script,
+}:
+
+# Main reference:
+# - This package was originally based on the Arch package but all patches are now upstreamed:
+#   https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop
+# Other references that could be useful:
+# - https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD
+# - https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "telegram-desktop-unwrapped";
+  version = "7.4.4";
+
+  src = fetchFromGitHub {
+    owner = "telegramdesktop";
+    repo = "tdesktop";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-qZx3zNIc1sehz1zi4lnDHB/9rO8SJ3Ovjhog2aXTbgg=";
+  };
+
+  postPatch = ''
+    substituteInPlace Telegram/cmake/telegram_apple_swift_runtime.cmake \
+     --replace-warn 'COMMAND "''${swift_bin_dir}/swift-stdlib-tool"' 'COMMAND true' \
+     --replace-warn 'COMMAND xcrun swift-stdlib-tool'                'COMMAND true'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+    python3
+    kdePackages.qtshadertools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gobject-introspection
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    swift
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    lz4
+    xxhash
+    ffmpeg
+    openal-soft
+    minizip-ng-compat
+    range-v3
+    tl-expected
+    rnnoise
+    tg_owt
+    microsoft-gsl
+    boost
+    ada
+    libfido2
+    (tdlib.override { tde2eOnly = true; })
+    tlottie
+    wallet-engine
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    protobuf
+    kdePackages.qtwayland
+    kdePackages.kcoreaddons
+    hunspell
+    pango
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+    libicns
+    libavif
+    libheif
+    libjxl
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # We're allowed to used the API ID of the Snap package:
+    (lib.cmakeFeature "TDESKTOP_API_ID" "611335")
+    (lib.cmakeFeature "TDESKTOP_API_HASH" "d524b414d21f4d37f08684c1df41ac9c")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_Swift_COMPILER_TARGET" stdenv.hostPlatform.swift.triple)
+  ];
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r ${finalAttrs.meta.mainProgram}.app $out/Applications
+    ln -sr $out/{Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS,bin}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit tg_owt;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Telegram Desktop messaging app";
+    longDescription = ''
+      Desktop client for the Telegram messenger, based on the Telegram API and
+      the MTProto secure protocol.
+    '';
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    homepage = "https://desktop.telegram.org/";
+    changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ nickcao ];
+    mainProgram = "Telegram";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11a4806282ad..a805b471cff2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8454,10 +8454,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages taffybar;
   };
 
-  telegram-desktop =
-    kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop
-      { };
-
   terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
 
   inherit
