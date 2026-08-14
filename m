From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caelestia-shell, caelestia-cli: init at 2.3.0
Date: Fri, 14 Aug 2026 11:25:42 +0000
Message-ID: <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
In-Reply-To: <552624@nixpkgs.nixlore.dev>
References: <552624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552624/commits/3ae3aa0d37d0e216c3f1847296693fbdb22c9271
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.1)
---
 pkgs/by-name/ca/caelestia-cli/package.nix   |  93 +++++++++
 pkgs/by-name/ca/caelestia-shell/package.nix | 215 ++++++++++++++++++++
 2 files changed, 308 insertions(+)
 create mode 100644 pkgs/by-name/ca/caelestia-cli/package.nix
 create mode 100644 pkgs/by-name/ca/caelestia-shell/package.nix

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
new file mode 100644
index 000000000000..ee8c68158b89
--- /dev/null
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  installShellFiles,
+  swappy,
+  libnotify,
+  slurp,
+  wl-clipboard,
+  cliphist,
+  xdg-utils,
+  dart-sass,
+  grim,
+  fuzzel,
+  gpu-screen-recorder,
+  dconf,
+  killall,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "caelestia-cli";
+  __structuredAttrs = true;
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "caelestia-dots";
+    repo = "cli";
+    tag = "v${version}";
+    hash = "sha256-cCP6RAEh6JliKFmvtgi97uIG1dH0lIIuDNAdrdX+1U0=";
+  };
+
+  pyproject = true;
+
+  build-system = with python3.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    materialyoucolor
+    pillow
+  ];
+
+  pythonImportsCheck = [ "caelestia" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  runtimeDeps = [
+    swappy
+    libnotify
+    slurp
+    wl-clipboard
+    cliphist
+    xdg-utils
+    dart-sass
+    grim
+    fuzzel
+    gpu-screen-recorder
+    dconf
+    killall
+  ];
+
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath runtimeDeps}"
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  postPatch = ''
+    substituteInPlace src/caelestia/subcommands/{shell.py,screenshot.py} \
+        --replace-fail '"qs", "-c", "caelestia"' '"caelestia-shell"'
+
+    substituteInPlace src/caelestia/subcommands/toggle.py \
+        --replace-fail 'discord' 'discord' \
+        --replace-fail '["todoist"]' '["todoist.desktop"]'
+  '';
+
+  postInstall = ''
+    installShellCompletion completions/caelestia.fish
+  '';
+
+  meta = {
+    description = "The main control script for the Caelestia dotfiles";
+    homepage = "https://github.com/caelestia-dots/cli";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "caelestia";
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ca/caelestia-shell/package.nix b/pkgs/by-name/ca/caelestia-shell/package.nix
new file mode 100644
index 000000000000..36c90297b327
--- /dev/null
+++ b/pkgs/by-name/ca/caelestia-shell/package.nix
@@ -0,0 +1,215 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  makeWrapper,
+  makeFontsConf,
+  fish,
+  ddcutil,
+  brightnessctl,
+  networkmanager,
+  lm_sensors,
+  swappy,
+  wl-clipboard,
+  libqalculate,
+  bash,
+  hyprland,
+  material-symbols,
+  rubik,
+  nerd-fonts,
+  qt6,
+  quickshell,
+  aubio,
+  libcava,
+  fftw,
+  pipewire,
+  xkeyboard-config,
+  cmake,
+  ninja,
+  pkg-config,
+  caelestia-cli,
+  debug ? false,
+  withCli ? true,
+}:
+let
+  version = "2.3.0";
+  rev = "94d5eb9e6fe9c6b1f69e663d9ed410a441e2d67f";
+
+  m3shapes_src = fetchFromGitHub {
+    owner = "soramanew";
+    repo = "m3shapes";
+    rev = "bdc327b29f95394a732baf3c9b19658ba23755b6";
+    hash = "sha256-kfHyzZaPHgqZML48OA+5JwBOsLdQJ2ci/aGPShvUB4Y=";
+  };
+
+  runtimeDeps = [
+    fish
+    ddcutil
+    brightnessctl
+    networkmanager
+    lm_sensors
+    swappy
+    wl-clipboard
+    libqalculate
+    bash
+    hyprland
+  ]
+  ++ lib.optional withCli caelestia-cli;
+
+  fontconfig = makeFontsConf {
+    fontDirectories = [
+      material-symbols
+      rubik
+      nerd-fonts.caskaydia-cove
+    ];
+  };
+
+  cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
+
+  cmakeVersionFlags = [
+    (lib.cmakeFeature "VERSION" version)
+    (lib.cmakeFeature "GIT_REVISION" rev)
+    (lib.cmakeFeature "DISTRIBUTOR" "nixpkgs")
+  ];
+
+  m3shapesFlag = lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_M3SHAPES_EXTERNAL" "${m3shapes_src}";
+
+  shellSrc = fetchurl {
+    url = "https://github.com/caelestia-dots/shell/releases/download/v${version}/caelestia-shell-v${version}.tar.gz";
+    hash = "sha256-EjPnMXxonYAewJW1/XKQUC5fbqIU7xSwI3XTW1VC544=";
+  };
+
+  extras = stdenv.mkDerivation {
+    inherit cmakeBuildType;
+    name = "caelestia-extras";
+    src = shellSrc;
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeFeature "ENABLE_MODULES" "extras")
+      (lib.cmakeFeature "INSTALL_LIBDIR" "${placeholder "out"}/lib")
+    ]
+    ++ cmakeVersionFlags;
+  };
+
+  plugin = stdenv.mkDerivation {
+    inherit cmakeBuildType;
+    name = "caelestia-qml-plugin";
+    src = shellSrc;
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+      pkg-config
+    ];
+    buildInputs = [
+      qt6.qtbase
+      qt6.qtdeclarative
+      qt6.qtshadertools
+      libqalculate
+      pipewire
+      aubio
+      libcava
+      fftw
+      lm_sensors
+    ];
+
+    dontWrapQtApps = true;
+    cmakeFlags = [
+      (lib.cmakeFeature "ENABLE_MODULES" "plugin")
+      (lib.cmakeFeature "INSTALL_QMLDIR" qt6.qtbase.qtQmlPrefix)
+    ]
+    ++ cmakeVersionFlags;
+  };
+
+  m3shapesModule = stdenv.mkDerivation {
+    inherit cmakeBuildType;
+    name = "caelestia-m3shapes";
+    src = shellSrc;
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    buildInputs = [
+      qt6.qtbase
+      qt6.qtdeclarative
+    ];
+
+    dontWrapQtApps = true;
+    cmakeFlags = [
+      (lib.cmakeFeature "ENABLE_MODULES" "m3shapes")
+      (lib.cmakeFeature "INSTALL_QMLDIR" qt6.qtbase.qtQmlPrefix)
+      m3shapesFlag
+    ]
+    ++ cmakeVersionFlags;
+  };
+
+in
+stdenv.mkDerivation {
+  inherit version cmakeBuildType;
+  pname = "caelestia-shell";
+  __structuredAttrs = true;
+  strictDeps = true;
+  src = shellSrc;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    makeWrapper
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    quickshell
+    extras
+    plugin
+    m3shapesModule
+    xkeyboard-config
+    qt6.qtbase
+    qt6.qtimageformats
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "ENABLE_MODULES" "shell")
+    (lib.cmakeFeature "INSTALL_QSCONFDIR" "${placeholder "out"}/share/caelestia-shell")
+  ]
+  ++ cmakeVersionFlags;
+
+  postPatch = ''
+    substituteInPlace assets/pam.d/fprint \
+      --replace-fail pam_fprintd.so /run/current-system/sw/lib/security/pam_fprintd.so
+    substituteInPlace assets/pam.d/howdy \
+      --replace-fail pam_howdy.so /run/current-system/sw/lib/security/pam_howdy.so
+  '';
+
+  postInstall = ''
+    makeWrapper ${quickshell}/bin/qs $out/bin/caelestia-shell \
+      --prefix PATH : "${lib.makeBinPath runtimeDeps}" \
+      --prefix QT_PLUGIN_PATH : "${lib.getLib qt6.qtimageformats}/${qt6.qtbase.qtPluginPrefix}" \
+      --set FONTCONFIG_FILE "${fontconfig}" \
+      --set CAELESTIA_LIB_DIR ${extras}/lib \
+      --set CAELESTIA_XKB_RULES_PATH ${xkeyboard-config}/share/xkeyboard-config-2/rules/base.lst \
+      --add-flags "-p $out/share/caelestia-shell"
+
+    mkdir -p $out/lib
+    ln -s ${extras}/lib/* $out/lib/
+  '';
+
+  passthru = {
+    inherit plugin extras m3shapesModule;
+  };
+
+  meta = {
+    description = "Fluid, morphing shell for your Linux desktop";
+    homepage = "https://github.com/caelestia-dots/shell";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "caelestia-shell";
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    platforms = lib.platforms.linux;
+  };
+}
