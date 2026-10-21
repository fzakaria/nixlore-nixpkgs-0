From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dolphin-emu-primehack: 1.0.8 -> 1.0.9
Date: Wed, 21 Oct 2026 15:35:49 +0000
Message-ID: <576892.patch.39159907dc62@nixpkgs.nixlore.dev>
In-Reply-To: <576892@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892/commits/39159907dc629e2fa9eb7f3584828071d4c3ac8b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shiiion/dolphin/releases/tag/1.0.9

Rework the package as an override of dolphin-emu so it shares its dependencies and build logic instead of duplicating them. Pin fmt to fmt_11, since PrimeHack is based on an older Dolphin release that doesn't build with fmt >= 12.2

Also rename dolphin-tool, man pages and the scalable icon so the package no longer collides with dolphin-emu
---
 .../do/dolphin-emu-primehack/package.nix      | 233 +++++-------------
 1 file changed, 62 insertions(+), 171 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 365457af4e93..4437b58c5b26 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -1,187 +1,78 @@
 {
   lib,
   stdenv,
+  dolphin-emu,
   fetchFromGitHub,
-  fetchpatch2,
-  # nativeBuildInputs
-  pkg-config,
-  cmake,
-  qt6,
-
-  # buildInputs
-  curl,
-  enet,
-  ffmpeg,
-  fmt_9,
-  gettext,
-  libGL,
-  libGLU,
-  libsm,
-  libxdmcp,
-  libxext,
-  libxinerama,
-  libxrandr,
-  libxxf86vm,
-  libao,
-  libpthread-stubs,
-  libpulseaudio,
-  libusb1,
-  mbedtls,
-  miniupnpc,
-  openal,
-  portaudio,
-  readline,
-  SDL2,
-  sfml,
-  soundtouch,
-  xz,
-  # linux-only
-  alsa-lib,
-  bluez,
-  libevdev,
-  udev,
-  vulkan-loader,
-  # darwin-only
-  hidapi,
-  libpng,
+  fmt_11,
 
   # passthru
   testers,
   nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dolphin-emu-primehack";
-  version = "1.0.8";
-
-  src = fetchFromGitHub {
-    owner = "shiiion";
-    repo = "dolphin";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-/9AabEJ2ZOvHeSGXWRuOucmjleBMRcJfhX+VDeldbgo=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/dolphin-emu/dolphin/commit/8edef722ce1aae65d5a39faf58753044de48b6e0.patch?full_index=1";
-      hash = "sha256-QEG0p+AzrExWrOxL0qRPa+60GlL0DlLyVBrbG6pGuog=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    curl
-    enet
-    ffmpeg
-    fmt_9
-    gettext
-    libGL
-    libGLU
-    libsm
-    libxdmcp
-    libxext
-    libxinerama
-    libxrandr
-    libxxf86vm
-    libao
-    libpthread-stubs
-    libpulseaudio
-    libusb1
-    mbedtls
-    miniupnpc
-    openal
-    portaudio
-    qt6.qtbase
-    qt6.qtsvg
-    readline
-    SDL2
-    sfml
-    soundtouch
-    xz
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    bluez
-    libevdev
-    udev
-    vulkan-loader
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    hidapi
-    libpng
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_SHARED_ENET" true)
-    (lib.cmakeBool "ENABLE_LTO" true)
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeBool "OSX_USE_DEFAULT_SEARCH_PATH" true)
-  ];
+# PrimeHack is based on an older Dolphin that fails to build with fmt >= 12.2
+(dolphin-emu.override { fmt = fmt_11; }).overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "dolphin-emu-primehack";
+    version = "1.0.9";
 
-  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    "${vulkan-loader}/lib"
-    # https://bugs.dolphin-emu.org/issues/11807
-    # The .desktop file should already set this, but Dolphin may be launched in other ways
-    "--set"
-    "QT_QPA_PLATFORM"
-    "xcb"
-  ];
-
-  # - Allow Dolphin to use nix-provided libraries instead of building them
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'if(NOT APPLE)' 'if(true)' \
-      --replace-fail 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
-  '';
-
-  doInstallCheck = true;
+    src = fetchFromGitHub {
+      owner = "shiiion";
+      repo = "dolphin";
+      tag = finalAttrs.version;
+      hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
+      fetchSubmodules = true;
+      leaveDotGit = true;
+      postFetch = ''
+        pushd $out
+        git rev-parse HEAD 2>/dev/null >$out/COMMIT
+        find $out -name .git -print0 | xargs -0 rm -rf
+        popd
+      '';
+    };
 
-  postInstall = ''
-    mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
-    mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
-    mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
-    mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
-    substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop \
-      --replace-fail 'dolphin-emu' 'dolphin-emu-primehack' \
-      --replace-fail 'Dolphin Emulator' 'PrimeHack'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
-  '';
+    postInstall =
+      prevAttrs.postInstall
+      + lib.optionalString stdenv.hostPlatform.isLinux ''
+        # Rename everything that would collide with dolphin-emu
+        mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
+        mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
+        mv $out/bin/dolphin-tool $out/bin/dolphin-tool-primehack
+        mv $out/share/man/man6/dolphin-emu.6 $out/share/man/man6/dolphin-emu-primehack.6
+        mv $out/share/man/man6/dolphin-emu-nogui.6 $out/share/man/man6/dolphin-emu-primehack-nogui.6
+        mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
+        mv $out/share/icons/hicolor/scalable/apps/dolphin-emu.svg $out/share/icons/hicolor/scalable/apps/dolphin-emu-primehack.svg
+        mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
+        substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop \
+          --replace-fail 'dolphin-emu' 'dolphin-emu-primehack' \
+          --replace-fail 'Dolphin Emulator' 'PrimeHack'
+      '';
 
-  passthru = {
-    tests = {
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "dolphin-emu-primehack-nogui --version";
-        version = "v${finalAttrs.version}";
+    passthru = prevAttrs.passthru // {
+      tests = {
+        # Upstream hardcodes the version to PrimeHack
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          command = "dolphin-emu-primehack-nogui --version";
+          version = "PrimeHack";
+        };
+      };
+      # Skip pre-release tags
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "^([0-9.]+)$"
+        ];
       };
     };
-    updateScript = nix-update-script { };
-  };
 
-  meta = {
-    homepage = "https://github.com/shiiion/dolphin";
-    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
-    license = lib.licenses.gpl2Plus;
-    broken = stdenv.hostPlatform.isDarwin;
-    platforms = lib.platforms.unix;
-  };
-})
+    meta = prevAttrs.meta // {
+      homepage = "https://github.com/shiiion/dolphin";
+      changelog = "https://github.com/shiiion/dolphin/releases/tag/${finalAttrs.version}";
+      description = "Dolphin fork with Metroid Prime Trilogy mouse and keyboard controls";
+      mainProgram = if stdenv.hostPlatform.isDarwin then "Primehack" else "dolphin-emu-primehack";
+      maintainers = with lib.maintainers; [ mistyttm ];
+      teams = with lib.teams; [ gaming ];
+    };
+  }
+)
