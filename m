From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthingtray: migrate to by-name
Date: Tue, 19 Aug 2025 19:20:15 +0000
Message-ID: <435073.patch.bebfb35f6776@nixpkgs.nixlore.dev>
In-Reply-To: <435073@nixpkgs.nixlore.dev>
References: <435073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435073/commits/bebfb35f677685d6ffe7c95b38b46741821c4fee
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/syncthingtray/default.nix            | 124 ------------------
 pkgs/by-name/sy/syncthingtray/package.nix     | 113 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 113 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/applications/misc/syncthingtray/default.nix
 create mode 100644 pkgs/by-name/sy/syncthingtray/package.nix

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
deleted file mode 100644
index 9d902d07b895..000000000000
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  qtwebengine,
-  qtdeclarative,
-  extra-cmake-modules,
-  cpp-utilities,
-  qtutilities,
-  qtforkawesome,
-  boost,
-  wrapQtAppsHook,
-  cmake,
-  kio,
-  plasma-framework,
-  qttools,
-  iconv,
-  cppunit,
-  syncthing,
-  xdg-utils,
-  webviewSupport ? true,
-  jsSupport ? true,
-  kioPluginSupport ? stdenv.hostPlatform.isLinux,
-  plasmoidSupport ? stdenv.hostPlatform.isLinux,
-  systemdSupport ? stdenv.hostPlatform.isLinux,
-  /*
-    It is possible to set via this option an absolute exec path that will be
-    written to the `~/.config/autostart/syncthingtray.desktop` file generated
-    during runtime. Alternatively, one can edit the desktop file themselves after
-    it is generated See:
-    https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1310136382
-  */
-  autostartExecPath ? "syncthingtray",
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "2.0.7";
-  pname = "syncthingtray";
-
-  src = fetchFromGitHub {
-    owner = "Martchus";
-    repo = "syncthingtray";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-aY2uKYmTC/eDv/ioenI5JrS6/kaod5ntxgGHvoszNFU=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    cpp-utilities
-    qtutilities
-    boost
-    qtforkawesome
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ iconv ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ]
-  ++ lib.optionals webviewSupport [ qtwebengine ]
-  ++ lib.optionals jsSupport [ qtdeclarative ]
-  ++ lib.optionals kioPluginSupport [ kio ]
-  ++ lib.optionals plasmoidSupport [ plasma-framework ];
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    cmake
-    qttools
-    # Although these are test dependencies, we add them anyway so that we test
-    # whether the test units compile. On Darwin we don't run the tests but we
-    # still build them.
-    cppunit
-    syncthing
-  ]
-  ++ lib.optionals plasmoidSupport [ extra-cmake-modules ];
-
-  # syncthing server seems to hang on darwin, causing tests to fail.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  preCheck = ''
-    export QT_QPA_PLATFORM=offscreen
-    export QT_PLUGIN_PATH="${lib.getBin qtbase}/${qtbase.qtPluginPrefix}"
-  '';
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # put the app bundle into the proper place /Applications instead of /bin
-    mkdir -p $out/Applications
-    mv $out/bin/syncthingtray.app $out/Applications
-    # Make binary available in PATH like on other platforms
-    ln -s $out/Applications/syncthingtray.app/Contents/MacOS/syncthingtray $out/bin/syncthingtray
-  '';
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  cmakeFlags = [
-    "-DQT_PACKAGE_PREFIX=Qt${lib.versions.major qtbase.version}"
-    "-DKF_PACKAGE_PREFIX=KF${lib.versions.major qtbase.version}"
-    "-DBUILD_TESTING=ON"
-    # See https://github.com/Martchus/syncthingtray/issues/208
-    "-DEXCLUDE_TESTS_FROM_ALL=OFF"
-    "-DAUTOSTART_EXEC_PATH=${autostartExecPath}"
-    # See https://github.com/Martchus/syncthingtray/issues/42
-    "-DQT_PLUGIN_DIR:STRING=${placeholder "out"}/${qtbase.qtPluginPrefix}"
-    "-DBUILD_SHARED_LIBS=ON"
-  ]
-  ++ lib.optionals (!plasmoidSupport) [ "-DNO_PLASMOID=ON" ]
-  ++ lib.optionals (!kioPluginSupport) [ "-DNO_FILE_ITEM_ACTION_PLUGIN=ON" ]
-  ++ lib.optionals systemdSupport [ "-DSYSTEMD_SUPPORT=ON" ]
-  ++ lib.optionals (!webviewSupport) [ "-DWEBVIEW_PROVIDER:STRING=none" ];
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"
-  ];
-
-  meta = {
-    homepage = "https://github.com/Martchus/syncthingtray";
-    description = "Tray application and Dolphin/Plasma integration for Syncthing";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ doronbehar ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "syncthingtray";
-  };
-})
diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
new file mode 100644
index 000000000000..cfaa3d5723c3
--- /dev/null
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kdePackages,
+  cpp-utilities,
+  boost,
+  cmake,
+  iconv,
+  cppunit,
+  syncthing,
+  xdg-utils,
+  webviewSupport ? true,
+  jsSupport ? true,
+  kioPluginSupport ? stdenv.hostPlatform.isLinux,
+  plasmoidSupport ? stdenv.hostPlatform.isLinux,
+  systemdSupport ? stdenv.hostPlatform.isLinux,
+  /*
+    It is possible to set via this option an absolute exec path that will be
+    written to the `~/.config/autostart/syncthingtray.desktop` file generated
+    during runtime. Alternatively, one can edit the desktop file themselves after
+    it is generated See:
+    https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1310136382
+  */
+  autostartExecPath ? "syncthingtray",
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.0.7";
+  pname = "syncthingtray";
+
+  src = fetchFromGitHub {
+    owner = "Martchus";
+    repo = "syncthingtray";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aY2uKYmTC/eDv/ioenI5JrS6/kaod5ntxgGHvoszNFU=";
+  };
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    cpp-utilities
+    kdePackages.qtutilities
+    boost
+    kdePackages.qtforkawesome
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ iconv ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ kdePackages.qtwayland ]
+  ++ lib.optionals webviewSupport [ kdePackages.qtwebengine ]
+  ++ lib.optionals jsSupport [ kdePackages.qtdeclarative ]
+  ++ lib.optionals kioPluginSupport [ kdePackages.kio ]
+  ++ lib.optionals plasmoidSupport [ kdePackages.libplasma ];
+
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+    cmake
+    kdePackages.qttools
+    # Although these are test dependencies, we add them anyway so that we test
+    # whether the test units compile. On Darwin we don't run the tests but we
+    # still build them.
+    cppunit
+    syncthing
+  ]
+  ++ lib.optionals plasmoidSupport [ kdePackages.extra-cmake-modules ];
+
+  # syncthing server seems to hang on darwin, causing tests to fail.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  preCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+    export QT_PLUGIN_PATH="${lib.getBin kdePackages.qtbase}/${kdePackages.qtbase.qtPluginPrefix}"
+  '';
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # put the app bundle into the proper place /Applications instead of /bin
+    mkdir -p $out/Applications
+    mv $out/bin/syncthingtray.app $out/Applications
+    # Make binary available in PATH like on other platforms
+    ln -s $out/Applications/syncthingtray.app/Contents/MacOS/syncthingtray $out/bin/syncthingtray
+  '';
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  cmakeFlags = [
+    "-DQT_PACKAGE_PREFIX=Qt${lib.versions.major kdePackages.qtbase.version}"
+    "-DKF_PACKAGE_PREFIX=KF${lib.versions.major kdePackages.qtbase.version}"
+    "-DBUILD_TESTING=ON"
+    # See https://github.com/Martchus/syncthingtray/issues/208
+    "-DEXCLUDE_TESTS_FROM_ALL=OFF"
+    "-DAUTOSTART_EXEC_PATH=${autostartExecPath}"
+    # See https://github.com/Martchus/syncthingtray/issues/42
+    "-DQT_PLUGIN_DIR:STRING=${placeholder "out"}/${kdePackages.qtbase.qtPluginPrefix}"
+    "-DBUILD_SHARED_LIBS=ON"
+  ]
+  ++ lib.optionals (!plasmoidSupport) [ "-DNO_PLASMOID=ON" ]
+  ++ lib.optionals (!kioPluginSupport) [ "-DNO_FILE_ITEM_ACTION_PLUGIN=ON" ]
+  ++ lib.optionals systemdSupport [ "-DSYSTEMD_SUPPORT=ON" ]
+  ++ lib.optionals (!webviewSupport) [ "-DWEBVIEW_PROVIDER:STRING=none" ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"
+  ];
+
+  meta = {
+    homepage = "https://github.com/Martchus/syncthingtray";
+    description = "Tray application and Dolphin/Plasma integration for Syncthing";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "syncthingtray";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d3d4cf78014..335ab5c8452e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10984,11 +10984,6 @@ with pkgs;
     syncthing-relay
     ;
 
-  syncthingtray = kdePackages.callPackage ../applications/misc/syncthingtray {
-    # renamed in KF5 -> KF6
-    plasma-framework = kdePackages.libplasma;
-  };
-
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
   tabbed = callPackage ../applications/window-managers/tabbed {
