From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia-shell, noctalia-qs: remove
Date: Wed, 21 Oct 2026 16:42:41 +0000
Message-ID: <576915.patch.dc63f78770de@nixpkgs.nixlore.dev>
In-Reply-To: <576915@nixpkgs.nixlore.dev>
References: <576915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576915/commits/dc63f78770def90c987dcc9e517da1aba22ff402
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noctalia-qs has been archived since Jul 15, 2026 and noctalia-shell is
no longer being maintained.
---
 pkgs/by-name/no/noctalia-qs/package.nix    |  89 ---------------
 pkgs/by-name/no/noctalia-shell/package.nix | 124 ---------------------
 pkgs/top-level/aliases.nix                 |   2 +
 3 files changed, 2 insertions(+), 213 deletions(-)
 delete mode 100644 pkgs/by-name/no/noctalia-qs/package.nix
 delete mode 100644 pkgs/by-name/no/noctalia-shell/package.nix

diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
deleted file mode 100644
index 9e0dd1ab1125..000000000000
--- a/pkgs/by-name/no/noctalia-qs/package.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-
-  pkg-config,
-  cmake,
-  ninja,
-  spirv-tools,
-  qt6,
-  breakpad,
-  jemalloc,
-  cli11,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  libxcb,
-  libdrm,
-  libgbm ? null,
-  vulkan-headers,
-  pipewire,
-  pam,
-  polkit,
-  glib,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "noctalia-qs";
-  version = "0.0.12";
-
-  src = fetchFromGitHub {
-    owner = "noctalia-dev";
-    repo = "noctalia-qs";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-79JP2QTdvp1jg7HGxAW+xzhzhLnlKUi8yGXq9nDCeH0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    spirv-tools
-    pkg-config
-    qt6.qtwayland
-    qt6.wrapQtAppsHook
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
-    qt6.qtwayland
-    qt6.qtsvg
-    cli11
-    wayland
-    wayland-protocols
-    libdrm
-    libgbm
-    vulkan-headers
-    breakpad
-    jemalloc
-    libxcb
-    pam
-    pipewire
-    polkit
-    glib
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "DISTRIBUTOR" "Nixpkgs")
-    (lib.cmakeBool "DISTRIBUTOR_DEBUGINFO_AVAILABLE" true)
-    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
-    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
-    (lib.cmakeBool "NIX_STORE_DIR_SKIP_WATCH" true)
-    (lib.cmakeFeature "NIX_STORE_DIR" builtins.storeDir)
-  ];
-
-  cmakeBuildType = "Release";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/noctalia-dev/noctalia-qs";
-    description = "Flexible QtQuick based desktop shell toolkit";
-    license = lib.licenses.lgpl3Only;
-    platforms = lib.platforms.linux;
-    mainProgram = "quickshell";
-    maintainers = with lib.maintainers; [ iynaix ];
-  };
-})
diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
deleted file mode 100644
index e037adcc9f08..000000000000
--- a/pkgs/by-name/no/noctalia-shell/package.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  stdenvNoCC,
-
-  # build
-  qt6,
-  noctalia-qs,
-
-  # runtime deps
-  bluez,
-  brightnessctl,
-  cliphist,
-  ddcutil,
-  wlsunset,
-  wl-clipboard,
-  wlr-randr,
-  imagemagick,
-  wget,
-  gpu-screen-recorder,
-  python3,
-  wayland-scanner,
-
-  # calendar support
-  evolution-data-server,
-  libical,
-  glib,
-  libsoup_3,
-  json-glib,
-  gobject-introspection,
-
-  bluetoothSupport ? true,
-  brightnessctlSupport ? true,
-  cliphistSupport ? true,
-  ddcutilSupport ? true,
-  wlsunsetSupport ? true,
-  wl-clipboardSupport ? true,
-  wlr-randrSupport ? true,
-  imagemagickSupport ? true,
-  calendarSupport ? false,
-  # gpu-screen-recorder support was moved to an optional plugin in v4.0.0
-  gpuScreenRecorderSupport ? false,
-}:
-let
-  runtimeDeps = [
-    wget
-    (python3.withPackages (pp: lib.optional calendarSupport pp.pygobject3))
-  ]
-  ++ lib.optional bluetoothSupport bluez
-  ++ lib.optional brightnessctlSupport brightnessctl
-  ++ lib.optional cliphistSupport cliphist
-  ++ lib.optional ddcutilSupport ddcutil
-  ++ lib.optional wlsunsetSupport wlsunset
-  ++ lib.optional wl-clipboardSupport wl-clipboard
-  ++ lib.optional wlr-randrSupport wlr-randr
-  ++ lib.optional imagemagickSupport imagemagick
-  ++ lib.optional gpuScreenRecorderSupport gpu-screen-recorder;
-
-  giTypelibPath = lib.makeSearchPath "lib/girepository-1.0" [
-    evolution-data-server
-    libical
-    glib.out
-    libsoup_3
-    json-glib
-    gobject-introspection
-  ];
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "noctalia-shell";
-  version = "4.7.7";
-
-  src = fetchFromGitHub {
-    owner = "noctalia-dev";
-    repo = "noctalia";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-QszLpoDPD7JEv8B/w1U2u1ksBw/CYBDmwUTLhJrekF0=";
-  };
-
-  nativeBuildInputs = [
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtmultimedia
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/noctalia-shell $out/bin
-    ln -s ${noctalia-qs}/bin/qs $out/bin/noctalia-shell
-
-    cp -R \
-      Assets Commons CREDITS.md Helpers Modules Services Shaders Scripts Widgets shell.qml \
-      $out/share/noctalia-shell
-
-    rm -R $out/share/noctalia-shell/Assets/Screenshots
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    qtWrapperArgs+=(
-      --prefix PATH : ${lib.makeBinPath runtimeDeps}
-      --prefix XDG_DATA_DIRS : ${wayland-scanner}/share
-      --add-flags "-p $out/share/noctalia-shell"
-      ${lib.optionalString calendarSupport "--prefix GI_TYPELIB_PATH : ${giTypelibPath}"}
-    )
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/noctalia-dev/noctalia/releases/tag/v${finalAttrs.version}";
-    description = "Sleek and minimal desktop shell thoughtfully crafted for Wayland, built with Quickshell";
-    homepage = "https://github.com/noctalia-dev/noctalia";
-    license = lib.licenses.mit;
-    mainProgram = "noctalia-shell";
-    maintainers = with lib.maintainers; [ spacedentist ];
-    platforms = noctalia-qs.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8c514c013fbc..d5b532da4d41 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1935,6 +1935,8 @@ mapAliases {
   nixStable = throw "'nixStable' has been renamed to/replaced by 'nixVersions.stable'"; # Converted to throw 2025-10-27
   nm-tray = throw "'nm-tray' has been removed, as it only works with Plasma 5"; # Added 2025-08-30
   nmapsi4 = throw "'nmapsi4' has been removed as it depended on qt5 webengine, which is EOL"; # Added 2026-04-25
+  noctalia-qs = throw "'noctalia-qs' has been removed because it is no longer maintained, consider using 'noctalia' (v5) instead"; # Added 2026-10-22
+  noctalia-shell = throw "'noctalia-shell' has been removed because it is no longer maintained, consider using 'noctalia' (v5) instead"; # Added 2026-10-22
   node2nix = throw "node2nix has been removed because it was only used to maintain the now-removed nodePackages set. Use the newer builders in nixpkgs instead, such as buildNpmPackage"; # Added 2026-03-03
   nodejs-slim_20 = nodejs_20;
   nodejs-slim_25 = nodejs_25;
