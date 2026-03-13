From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rpi-imager: format package
Date: Fri, 13 Mar 2026 22:54:15 +0000
Message-ID: <499700.patch.0f7804aef4c7@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700/commits/0f7804aef4c727ba1fbb96ff5cb127632736cc48
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix | 295 +++++++++++++------------
 1 file changed, 149 insertions(+), 146 deletions(-)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 5f4b67c85b1a..99c58582e9d3 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -20,158 +20,161 @@
   enableUring ? stdenv.hostPlatform.isLinux,
 }:
 
-stdenv.mkDerivation (finalAttrs:
-{
-  pname = "rpi-imager";
-  version = "2.0.6";
-
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "rpi-imager";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YbPGxc6EWE3B+7MWgtwTDRdjin9FM7KpWfw38FqKXYA=";
-  };
+stdenv.mkDerivation (
+  finalAttrs:
+  {
+    pname = "rpi-imager";
+    version = "2.0.6";
+
+    src = fetchFromGitHub {
+      owner = "raspberrypi";
+      repo = "rpi-imager";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-YbPGxc6EWE3B+7MWgtwTDRdjin9FM7KpWfw38FqKXYA=";
+    };
 
-  patches = [ ./remove-vendoring.patch ];
+    patches = [ ./remove-vendoring.patch ];
+
+    postPatch = ''
+      substituteInPlace debian/com.raspberrypi.rpi-imager.desktop \
+        --replace-fail "/usr/bin/" ""
+
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
+
+      substituteInPlace src/mac/PlatformPackaging.cmake \
+        --replace-fail 'COMMAND "''${MACDEPLOYQT}" "''${APP_BUNDLE_PATH}" -qmldir="''${CMAKE_CURRENT_SOURCE_DIR}" -always-overwrite' \
+                       'COMMAND ''${CMAKE_COMMAND} -E echo "Skipping macdeployqt under Nix"'
+
+      sed -i "/name 'objects-\\*'/c\\    COMMAND /bin/sh -c \":\"" src/mac/PlatformPackaging.cmake
+    '';
+
+    preConfigure = ''
+      cd src
+    '';
+
+    nativeBuildInputs =
+      let
+        # Fool upstream's cmake lsblk check a bit
+        fake-lsblk = writeShellScriptBin "lsblk" ''
+          echo "our lsblk has --json support but it doesn't work in our sandbox"
+        '';
+
+        # Upstream uses `git describe` to define a `IMAGER_VERSION` CMake variable,
+        # and some CMake dependency probes also check `git --version`.
+        fake-git = writeShellScriptBin "git" ''
+          case "$1" in
+            describe)
+              echo "v${finalAttrs.version}"
+              ;;
+            --version)
+              echo "git version 2.49.0"
+              ;;
+            *)
+              echo "git version 2.49.0"
+              ;;
+          esac
+        '';
+      in
+      [
+        cmake
+        fake-git
+        fake-lsblk
+        pkg-config
+        qt6.wrapQtAppsHook
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+    buildInputs = [
+      curl
+      gnutls
+      libarchive
+      libtasn1
+      qt6.qtbase
+      qt6.qtdeclarative
+      qt6.qtsvg
+      qt6.qttools
+      xz
+      zstd
+    ]
+    ++ lib.optional enableUring liburing
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt6.qtwayland
+    ];
 
-  postPatch = ''
-    substituteInPlace debian/com.raspberrypi.rpi-imager.desktop \
-      --replace-fail "/usr/bin/" ""
+    cmakeFlags = [
+      # Isn't relevant for Nix
+      (lib.cmakeBool "ENABLE_CHECK_VERSION" false)
+      (lib.cmakeBool "ENABLE_TELEMETRY" enableTelemetry)
+      # Disable fetching external data files
+      (lib.cmakeBool "GENERATE_CAPITAL_CITIES" false)
+      (lib.cmakeBool "GENERATE_COUNTRIES_FROM_REGDB" false)
+      (lib.cmakeBool "GENERATE_TIMEZONES_FROM_IANA" false)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+      (lib.cmakeFeature "CMAKE_C_COMPILER_AR" "${stdenv.cc.bintools.bintools}/bin/ar")
+      (lib.cmakeFeature "CMAKE_C_COMPILER_RANLIB" "${stdenv.cc.bintools.bintools}/bin/ranlib")
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER_AR" "${stdenv.cc.bintools.bintools}/bin/ar")
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER_RANLIB" "${stdenv.cc.bintools.bintools}/bin/ranlib")
+      (lib.cmakeFeature "LIBLZMA_INCLUDE_DIR" "${lib.getDev xz}/include")
+      (lib.cmakeFeature "LIBLZMA_INCLUDE_DIRS" "${lib.getDev xz}/include")
+      (lib.cmakeFeature "LIBLZMA_LIBRARY" "${lib.getLib xz}/lib/liblzma${stdenv.hostPlatform.extensions.sharedLibrary}")
+      (lib.cmakeFeature "LIBLZMA_LIBRARIES" "${lib.getLib xz}/lib/liblzma${stdenv.hostPlatform.extensions.sharedLibrary}")
+      (lib.cmakeBool "LIBLZMA_HAS_AUTO_DECODER" true)
+      (lib.cmakeBool "LIBLZMA_HAS_EASY_ENCODER" true)
+      (lib.cmakeBool "LIBLZMA_HAS_LZMA_PRESET" true)
+    ];
 
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
+    qtWrapperArgs = [
+      "--unset QT_QPA_PLATFORMTHEME"
+      "--unset QT_STYLE_OVERRIDE"
+    ];
 
-    substituteInPlace src/mac/PlatformPackaging.cmake \
-      --replace-fail 'COMMAND "''${MACDEPLOYQT}" "''${APP_BUNDLE_PATH}" -qmldir="''${CMAKE_CURRENT_SOURCE_DIR}" -always-overwrite' \
-                     'COMMAND ''${CMAKE_COMMAND} -E echo "Skipping macdeployqt under Nix"'
+    dontWrapGApps = stdenv.hostPlatform.isLinux;
+    dontWrapQtApps = stdenv.hostPlatform.isDarwin;
 
-    sed -i "/name 'objects-\\*'/c\\    COMMAND /bin/sh -c \":\"" src/mac/PlatformPackaging.cmake
-  '';
+    preFixup =
+      lib.optionalString stdenv.hostPlatform.isLinux ''
+        qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        wrapQtApp "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager"
+        makeQtWrapper "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager" "$out/bin/rpi-imager"
+      '';
 
-  preConfigure = ''
-    cd src
-  '';
+    env.LANG = "C.UTF-8";
 
-  nativeBuildInputs =
-    let
-      # Fool upstream's cmake lsblk check a bit
-      fake-lsblk = writeShellScriptBin "lsblk" ''
-        echo "our lsblk has --json support but it doesn't work in our sandbox"
-      '';
+    passthru = {
+      tests.version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "QT_QPA_PLATFORM=offscreen rpi-imager --version";
+        version = "v${finalAttrs.version}";
+      };
+      updateScript = nix-update-script { };
+    };
 
-      # Upstream uses `git describe` to define a `IMAGER_VERSION` CMake variable,
-      # and some CMake dependency probes also check `git --version`.
-      fake-git = writeShellScriptBin "git" ''
-        case "$1" in
-          describe)
-            echo "v${finalAttrs.version}"
-            ;;
-          --version)
-            echo "git version 2.49.0"
-            ;;
-          *)
-            echo "git version 2.49.0"
-            ;;
-        esac
-      '';
-    in
-    [
-      cmake
-      fake-git
-      fake-lsblk
-      pkg-config
-      qt6.wrapQtAppsHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
-
-  buildInputs = [
-    curl
-    gnutls
-    libarchive
-    libtasn1
-    qt6.qtbase
-    qt6.qtdeclarative
-    qt6.qtsvg
-    qt6.qttools
-    xz
-    zstd
-  ]
-  ++ lib.optional enableUring liburing
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qt6.qtwayland
-  ];
-
-  cmakeFlags = [
-    # Isn't relevant for Nix
-    (lib.cmakeBool "ENABLE_CHECK_VERSION" false)
-    (lib.cmakeBool "ENABLE_TELEMETRY" enableTelemetry)
-    # Disable fetching external data files
-    (lib.cmakeBool "GENERATE_CAPITAL_CITIES" false)
-    (lib.cmakeBool "GENERATE_COUNTRIES_FROM_REGDB" false)
-    (lib.cmakeBool "GENERATE_TIMEZONES_FROM_IANA" false)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
-    (lib.cmakeFeature "CMAKE_C_COMPILER_AR" "${stdenv.cc.bintools.bintools}/bin/ar")
-    (lib.cmakeFeature "CMAKE_C_COMPILER_RANLIB" "${stdenv.cc.bintools.bintools}/bin/ranlib")
-    (lib.cmakeFeature "CMAKE_CXX_COMPILER_AR" "${stdenv.cc.bintools.bintools}/bin/ar")
-    (lib.cmakeFeature "CMAKE_CXX_COMPILER_RANLIB" "${stdenv.cc.bintools.bintools}/bin/ranlib")
-    (lib.cmakeFeature "LIBLZMA_INCLUDE_DIR" "${lib.getDev xz}/include")
-    (lib.cmakeFeature "LIBLZMA_INCLUDE_DIRS" "${lib.getDev xz}/include")
-    (lib.cmakeFeature "LIBLZMA_LIBRARY" "${lib.getLib xz}/lib/liblzma${stdenv.hostPlatform.extensions.sharedLibrary}")
-    (lib.cmakeFeature "LIBLZMA_LIBRARIES" "${lib.getLib xz}/lib/liblzma${stdenv.hostPlatform.extensions.sharedLibrary}")
-    (lib.cmakeBool "LIBLZMA_HAS_AUTO_DECODER" true)
-    (lib.cmakeBool "LIBLZMA_HAS_EASY_ENCODER" true)
-    (lib.cmakeBool "LIBLZMA_HAS_LZMA_PRESET" true)
-  ];
-
-  qtWrapperArgs = [
-    "--unset QT_QPA_PLATFORMTHEME"
-    "--unset QT_STYLE_OVERRIDE"
-  ];
-
-  dontWrapGApps = stdenv.hostPlatform.isLinux;
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    wrapQtApp "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager"
-    makeQtWrapper "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager" "$out/bin/rpi-imager"
-  '';
-
-  env.LANG = "C.UTF-8";
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "QT_QPA_PLATFORM=offscreen rpi-imager --version";
-      version = "v${finalAttrs.version}";
+    meta = {
+      description = "Raspberry Pi Imaging Utility";
+      homepage = "https://github.com/raspberrypi/rpi-imager/";
+      changelog = "https://github.com/raspberrypi/rpi-imager/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.asl20;
+      mainProgram = "rpi-imager";
+      maintainers = with lib.maintainers; [
+        ymarkus
+        anthonyroussel
+      ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Raspberry Pi Imaging Utility";
-    homepage = "https://github.com/raspberrypi/rpi-imager/";
-    changelog = "https://github.com/raspberrypi/rpi-imager/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    mainProgram = "rpi-imager";
-    maintainers = with lib.maintainers; [
-      ymarkus
-      anthonyroussel
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
-// lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{Applications,bin}
-    cp -r rpi-imager.app $out/Applications/
-
-    runHook postInstall
-  '';
-})
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+      cp -r rpi-imager.app $out/Applications/
+
+      runHook postInstall
+    '';
+  }
+)
