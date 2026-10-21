From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dolphin-emu{,-primehack}: merge build logic
Date: Wed, 21 Oct 2026 15:35:50 +0000
Message-ID: <576892.patch.65c5fbca21d7@nixpkgs.nixlore.dev>
In-Reply-To: <576892@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892/commits/65c5fbca21d7f8f7703b3d02c35ab041a50fa3a1
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/dolphin-emu-primehack/package.nix      |  78 ----
 pkgs/by-name/do/dolphin-emu/package.nix       | 369 +++++++++++-------
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 225 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/by-name/do/dolphin-emu-primehack/package.nix

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
deleted file mode 100644
index 4437b58c5b26..000000000000
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  dolphin-emu,
-  fetchFromGitHub,
-  fmt_11,
-
-  # passthru
-  testers,
-  nix-update-script,
-}:
-
-# PrimeHack is based on an older Dolphin that fails to build with fmt >= 12.2
-(dolphin-emu.override { fmt = fmt_11; }).overrideAttrs (
-  finalAttrs: prevAttrs: {
-    pname = "dolphin-emu-primehack";
-    version = "1.0.9";
-
-    src = fetchFromGitHub {
-      owner = "shiiion";
-      repo = "dolphin";
-      tag = finalAttrs.version;
-      hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
-      fetchSubmodules = true;
-      leaveDotGit = true;
-      postFetch = ''
-        pushd $out
-        git rev-parse HEAD 2>/dev/null >$out/COMMIT
-        find $out -name .git -print0 | xargs -0 rm -rf
-        popd
-      '';
-    };
-
-    postInstall =
-      prevAttrs.postInstall
-      + lib.optionalString stdenv.hostPlatform.isLinux ''
-        # Rename everything that would collide with dolphin-emu
-        mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
-        mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
-        mv $out/bin/dolphin-tool $out/bin/dolphin-tool-primehack
-        mv $out/share/man/man6/dolphin-emu.6 $out/share/man/man6/dolphin-emu-primehack.6
-        mv $out/share/man/man6/dolphin-emu-nogui.6 $out/share/man/man6/dolphin-emu-primehack-nogui.6
-        mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
-        mv $out/share/icons/hicolor/scalable/apps/dolphin-emu.svg $out/share/icons/hicolor/scalable/apps/dolphin-emu-primehack.svg
-        mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
-        substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop \
-          --replace-fail 'dolphin-emu' 'dolphin-emu-primehack' \
-          --replace-fail 'Dolphin Emulator' 'PrimeHack'
-      '';
-
-    passthru = prevAttrs.passthru // {
-      tests = {
-        # Upstream hardcodes the version to PrimeHack
-        version = testers.testVersion {
-          package = finalAttrs.finalPackage;
-          command = "dolphin-emu-primehack-nogui --version";
-          version = "PrimeHack";
-        };
-      };
-      # Skip pre-release tags
-      updateScript = nix-update-script {
-        extraArgs = [
-          "--version-regex"
-          "^([0-9.]+)$"
-        ];
-      };
-    };
-
-    meta = prevAttrs.meta // {
-      homepage = "https://github.com/shiiion/dolphin";
-      changelog = "https://github.com/shiiion/dolphin/releases/tag/${finalAttrs.version}";
-      description = "Dolphin fork with Metroid Prime Trilogy mouse and keyboard controls";
-      mainProgram = if stdenv.hostPlatform.isDarwin then "Primehack" else "dolphin-emu-primehack";
-      maintainers = with lib.maintainers; [ mistyttm ];
-      teams = with lib.teams; [ gaming ];
-    };
-  }
-)
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 472be48a4495..bd29c0d0111c 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -18,6 +18,7 @@
   enet,
   ffmpeg,
   fmt,
+  fmt_11,
   glslang,
   gtest,
   hidapi,
@@ -52,161 +53,233 @@
   testers,
   nix-update-script,
   xvfb-run,
-}:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dolphin-emu";
-  version = "2609b"; # Please backport to stable for netplay compat
-
-  src = fetchFromGitHub {
-    owner = "dolphin-emu";
-    repo = "dolphin";
-    tag = finalAttrs.version;
-    hash = "sha256-7e9wjc0+B25qDKzILz18z0cMMdUczRUDvsh8mKLAM2c=";
-    fetchSubmodules = true;
-    leaveDotGit = true;
-    postFetch = ''
-      pushd $out
-      git rev-parse HEAD 2>/dev/null >$out/COMMIT
-      find $out -name .git -print0 | xargs -0 rm -rf
-      popd
-    '';
-  };
-
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-    substituteInPlace CMake/DolphinInjectVersionInfo.cmake \
-      --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6.wrapQtAppsHook
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    re-plistbuddy # for plutil as well
-  ];
-
-  buildInputs = [
-    bzip2
-    cubeb
-    curl
-    enet
-    ffmpeg
-    fmt
-    glslang
-    gtest
-    hidapi
-    libxdmcp
-    libpulseaudio
-    libspng
-    libusb1
-    lz4
-    lzo
-    #mbedtls_2 # Use vendored, as using nixpkgs' would mark the package unsafe
-    miniupnpc
-    minizip-ng
-    openal
-    pugixml
-    qt6.qtbase
-    qt6.qtsvg
-    sdl3
-    sfml
-    xxhash
-    xz
-    zlib-ng
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    bluez
-    libGL
-    libxext
-    libxrandr
-    libevdev
-    # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
-    #mgba # Derivation doesn't support Darwin
-    udev
-    vulkan-loader
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    moltenvk
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "DISTRIBUTOR" "NixOS")
-    (lib.cmakeFeature "DOLPHIN_WC_DESCRIBE" finalAttrs.version)
-    (lib.cmakeFeature "DOLPHIN_WC_BRANCH" "master")
-    # CMake 4 dropped support of versions lower than 3.5,
-    # versions lower than 3.10 are deprecated.
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeBool "OSX_USE_DEFAULT_SEARCH_PATH" true)
-    (lib.cmakeBool "USE_BUNDLED_MOLTENVK" false)
-    (lib.cmakeBool "MACOS_CODE_SIGNING" false)
-    # Bundles the application folder into a standalone executable, so we cannot devendor libraries
-    (lib.cmakeBool "SKIP_POSTPROCESS_BUNDLE" true)
-    # Needs xcode so compilation fails with it enabled. We would want the version to be fixed anyways.
-    # Note: The updater isn't available on linux, so we don't need to disable it there.
-    (lib.cmakeBool "ENABLE_AUTOUPDATE" false)
-  ];
-  preConfigure = ''
-    appendToVar cmakeFlags "-DDOLPHIN_WC_REVISION=$(cat COMMIT)"
-    rm COMMIT
-  '';
-
-  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ vulkan-loader ])
-  ];
-
-  doInstallCheck = true;
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Only gets installed automatically if the standalone executable is used
-      mkdir -p $out/Applications
-      cp -r ./Binaries/Dolphin.app $out/Applications
-      ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
-    '';
+  dolphinVariant ? "normal",
+}:
 
-  dontWrapGApps = true;
+let
+  variantTable = {
+    "normal" = finalAttrs: {
+      pname = "dolphin-emu";
+      version = "2609b"; # Please backport to stable for netplay compat
 
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
+      src = fetchFromGitHub {
+        owner = "dolphin-emu";
+        repo = "dolphin";
+        tag = finalAttrs.version;
+        hash = "sha256-7e9wjc0+B25qDKzILz18z0cMMdUczRUDvsh8mKLAM2c=";
+        fetchSubmodules = true;
+        leaveDotGit = true;
+        postFetch = ''
+          pushd $out
+          git rev-parse HEAD 2>/dev/null >$out/COMMIT
+          find $out -name .git -print0 | xargs -0 rm -rf
+          popd
+        '';
+      };
 
-  passthru = {
-    tests = {
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
+      versionTestAttrs = {
         command = "${lib.getExe xvfb-run} dolphin-emu --version";
-        inherit (finalAttrs) version;
+        version = finalAttrs.version;
+      };
+
+      meta = {
+        homepage = "https://dolphin-emu.org";
+        description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
+        mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu";
+        branch = "master";
+        license = lib.licenses.gpl2Plus;
+        platforms = lib.platforms.unix;
+        maintainers = with lib.maintainers; [ pbsds ];
       };
     };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "([0-9]+[a-z]*)"
-      ];
+
+    "primehack" = finalAttrs: {
+      pname = "dolphin-emu-primehack";
+      version = "1.0.9";
+
+      src = fetchFromGitHub {
+        owner = "shiiion";
+        repo = "dolphin";
+        tag = finalAttrs.version;
+        hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
+        fetchSubmodules = true;
+        leaveDotGit = true;
+        postFetch = ''
+          pushd $out
+          git rev-parse HEAD 2>/dev/null >$out/COMMIT
+          find $out -name .git -print0 | xargs -0 rm -rf
+          popd
+        '';
+      };
+
+      versionTestAttrs = {
+        command = "dolphin-emu-primehack-nogui --version";
+        version = "PrimeHack";
+      };
+
+      meta = {
+        homepage = "https://github.com/shiiion/dolphin";
+        changelog = "https://github.com/shiiion/dolphin/releases/tag/${finalAttrs.version}";
+        description = "Dolphin fork with Metroid Prime Trilogy mouse and keyboard controls";
+        mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu-primehack";
+        maintainers = with lib.maintainers; [ mistyttm ];
+        teams = with lib.teams; [ gaming ];
+      };
     };
   };
 
-  meta = {
-    homepage = "https://dolphin-emu.org";
-    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
-    mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu";
-    branch = "master";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-})
+  isPrimehack = dolphinVariant == "primehack";
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    variantInfo = variantTable.${dolphinVariant} finalAttrs;
+  in
+  {
+    inherit (variantInfo)
+      pname
+      version
+      src
+      meta
+      ;
+
+    postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+      substituteInPlace CMake/DolphinInjectVersionInfo.cmake \
+        --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
+    '';
+
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      qt6.wrapQtAppsHook
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      re-plistbuddy # for plutil as well
+    ];
+
+    buildInputs = [
+      bzip2
+      cubeb
+      curl
+      enet
+      ffmpeg
+      (if isPrimehack then fmt_11 else fmt)
+      glslang
+      gtest
+      hidapi
+      libxdmcp
+      libpulseaudio
+      libspng
+      libusb1
+      lz4
+      lzo
+      #mbedtls_2 # Use vendored, as using nixpkgs' would mark the package unsafe
+      miniupnpc
+      minizip-ng
+      openal
+      pugixml
+      qt6.qtbase
+      qt6.qtsvg
+      sdl3
+      sfml
+      xxhash
+      xz
+      zlib-ng
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      bluez
+      libGL
+      libxext
+      libxrandr
+      libevdev
+      # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
+      #mgba # Derivation doesn't support Darwin
+      udev
+      vulkan-loader
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      moltenvk
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeFeature "DISTRIBUTOR" "NixOS")
+      (lib.cmakeFeature "DOLPHIN_WC_DESCRIBE" finalAttrs.version)
+      (lib.cmakeFeature "DOLPHIN_WC_BRANCH" "master")
+      # CMake 4 dropped support of versions lower than 3.5,
+      # versions lower than 3.10 are deprecated.
+      (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.cmakeBool "OSX_USE_DEFAULT_SEARCH_PATH" true)
+      (lib.cmakeBool "USE_BUNDLED_MOLTENVK" false)
+      (lib.cmakeBool "MACOS_CODE_SIGNING" false)
+      # Bundles the application folder into a standalone executable, so we cannot devendor libraries
+      (lib.cmakeBool "SKIP_POSTPROCESS_BUNDLE" true)
+      # Needs xcode so compilation fails with it enabled. We would want the version to be fixed anyways.
+      # Note: The updater isn't available on linux, so we don't need to disable it there.
+      (lib.cmakeBool "ENABLE_AUTOUPDATE" false)
+    ];
+    preConfigure = ''
+      appendToVar cmakeFlags "-DDOLPHIN_WC_REVISION=$(cat COMMIT)"
+      rm COMMIT
+    '';
+
+    doInstallCheck = true;
+
+    postInstall =
+      lib.optionalString stdenv.hostPlatform.isLinux ''
+        install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
+      ''
+      + lib.optionalString (isPrimehack && stdenv.hostPlatform.isLinux) ''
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
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        # Only gets installed automatically if the standalone executable is used
+        mkdir -p $out/Applications
+        cp -r ./Binaries/Dolphin.app $out/Applications
+        ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
+      '';
+
+    dontWrapGApps = true;
+
+    qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
+    ];
+
+    preFixup = ''
+      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    '';
+
+    passthru = {
+      tests = {
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          inherit (variantInfo.versionTestAttrs) command version;
+        };
+
+      };
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "([0-9]+[a-z]*)"
+        ];
+      };
+    };
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20ae6e81f098..d4c0a7e3e65d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1149,6 +1149,10 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
+  dolphin-emu-primehack = callPackage ../by-name/do/dolphin-emu/package.nix {
+    dolphinVariant = "primehack";
+  };
+
   libretro = recurseIntoAttrs (callPackage ../by-name/li/libretroPackages/packages.nix { });
 
   retroarch = wrapRetroArch { };
