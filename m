From: "FelixLusseau" <94113911+FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdrive: init at 4.0.4
Date: Sun, 28 Jun 2026 11:10:54 +0000
Message-ID: <536261.patch.9fde74a5ba7f@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261/commits/9fde74a5ba7fa62775726892820a15cce207c364
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdrive/package.nix | 128 +++++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/kd/kdrive/package.nix

diff --git a/pkgs/by-name/kd/kdrive/package.nix b/pkgs/by-name/kd/kdrive/package.nix
new file mode 100644
index 000000000000..629686f4a1c3
--- /dev/null
+++ b/pkgs/by-name/kd/kdrive/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  cups,
+  desktop-file-utils,
+  libGL,
+  libgcrypt,
+  libgpg-error,
+  libsecret,
+  libsysprof-capture,
+  libzip,
+  log4cplus,
+  kdePackages,
+  openssl,
+  pkg-config,
+  poco,
+  qt6,
+  sentry-native,
+  shared-mime-info,
+  sqlite,
+  xdg-utils,
+  xxhash,
+  zlib,
+}:
+
+let
+  # This is required because kdrive needs the log4cplusConfig.cmake file, which is only generated when built with cmake.
+  # Since log4cplus is built with make in nixpkgs, we rebuild it with cmake.
+  log4cplus-cmake = log4cplus.overrideAttrs (old: {
+    pname = "log4cplus-cmake";
+
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ cmake ];
+
+    cmakeFlags = [
+      # kDrive uses the unicode version of log4cplus.
+      "-DUNICODE=ON"
+      # Disable decorated library name so that kDrive can find log4cplus::log4cplus. This avoid having to patch kDrive
+      # code to match the decorated name log4cplus::log4cplusU when unicode is enabled.
+      "-DLOG4CPLUS_ENABLE_DECORATED_LIBRARY_NAME=OFF"
+      # See https://github.com/NixOS/nixpkgs/issues/144170 for why this is needed.
+      "-DCMAKE_INSTALL_INCLUDEDIR=include"
+      "-DCMAKE_INSTALL_LIBDIR=lib"
+    ];
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kdrive";
+  version = "4.0.4";
+
+  src = fetchFromGitHub {
+    owner = "Infomaniak";
+    repo = "desktop-kDrive";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-5FqR1zIsBSH9uxFFli7beftdDffcC5eNGmzlt2VeO9A=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    libsysprof-capture
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    cups
+    desktop-file-utils
+    libGL
+    libgcrypt
+    libgpg-error
+    libsecret
+    libzip
+    log4cplus-cmake
+    openssl
+    poco
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtnetworkauth
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtwebchannel
+    qt6.qtwebengine
+    qt6.qtwebsockets
+    sentry-native
+    shared-mime-info
+    sqlite
+    xdg-utils
+    xxhash
+    zlib
+  ];
+
+  cmakeFlags = [
+    # Prevent dev warnings from ECM.
+    "-Wno-dev"
+    # Original options from upstream.
+    # NOTE: we explicitly don't set CMAKE_BUILD_TYPE nor CMAKE_INSTALL_PREFIX here since they are already added by
+    #       nixpkgs' cmake build environment.
+    "-DQT_FEATURE_neon=OFF"
+    "-DKDRIVE_THEME_DIR=${finalAttrs.src}/infomaniak"
+    # Disables unit tests because they rely on the network. This is not compatible with Nix sandboxing.
+    "-DBUILD_UNIT_TESTS=0"
+  ];
+
+  # Prevent compilation error of keychain submodule.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=uninitialized";
+
+  postInstall = ''
+    rm -rf $out/kDrive
+  '';
+
+  meta = {
+    mainProgram = "kdrive";
+    description = "Desktop syncing client for kDrive";
+    homepage = "https://github.com/Infomaniak/desktop-kDrive";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      nicolas-goudry
+      FelixLusseau
+    ];
+    platforms = lib.platforms.all;
+  };
+})
