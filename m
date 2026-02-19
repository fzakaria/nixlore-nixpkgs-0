From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] jellyfin-desktop: migrate to by-name and switch to kdePackages Qt stack
Date: Thu, 19 Feb 2026 17:08:20 +0000
Message-ID: <492178.patch.1d49c3218e82@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/1d49c3218e82e32b959edad6df872d4531c7ec93
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move package to pkgs/by-name/je/jellyfin-desktop
- Replace direct Qt inputs with kdePackages.* equivalents
  (qtbase, qtdeclarative, qtwebchannel, qtwebengine, wrapQtAppsHook, mpvqt)
- Convert derivation to stdenv.mkDerivation (finalAttrs: { … }) style
- Use tag = "v${finalAttrs.version}" instead of rev
- Remove top-level jellyfin-desktop attribute; by-name exposes it automatically
- Preserve existing patch and build logic
---
 .../video/jellyfin-desktop/default.nix        | 100 ------------------
 .../non-fatal-unique-app.patch                |  19 ----
 .../non-fatal-unique-app.patch                |  19 ++++
 pkgs/by-name/je/jellyfin-desktop/package.nix  |  95 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 114 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/applications/video/jellyfin-desktop/default.nix
 delete mode 100644 pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch
 create mode 100644 pkgs/by-name/je/jellyfin-desktop/non-fatal-unique-app.patch
 create mode 100644 pkgs/by-name/je/jellyfin-desktop/package.nix

diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
deleted file mode 100644
index 12ac1682972f..000000000000
--- a/pkgs/applications/video/jellyfin-desktop/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  ninja,
-  python3,
-  wrapQtAppsHook,
-  qtbase,
-  qtdeclarative,
-  qtwebchannel,
-  qtwebengine,
-  mpv-unwrapped,
-  mpvqt,
-  libcec,
-  SDL2,
-  libxrandr,
-  cacert,
-  nix-update-script,
-}:
-stdenv.mkDerivation rec {
-  pname = "jellyfin-desktop";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "jellyfin";
-    repo = "jellyfin-desktop";
-    rev = "v${version}";
-    hash = "sha256-ITlYOrMS6COx9kDRSBi4wM6mzL/Q2G5X9GbABwDIOe4=";
-    fetchSubmodules = true;
-  };
-  patches = [
-    ./non-fatal-unique-app.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    wrapQtAppsHook
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin python3;
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-    qtwebchannel
-    qtwebengine
-    mpv-unwrapped
-
-    # input sources
-    libcec
-    SDL2
-
-    # frame rate switching
-    libxrandr
-    cacert
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) mpvqt;
-
-  cmakeFlags = [
-    "-DCHECK_FOR_UPDATES=OFF"
-    # workaround for Qt cmake weirdness
-    "-DQT_DISABLE_NO_DEFAULT_PATH_IN_QT_PACKAGES=ON"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DUSE_STATIC_MPVQT=ON"
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "-DUSE_STATIC_MPVQT=OFF";
-
-  qtWrapperArgs = [
-    "--set QT_STYLE_OVERRIDE Fusion"
-    "--set NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin $out/Applications
-    mv "$out/Jellyfin Desktop.app" $out/Applications
-    ln -s "$out/Applications/Jellyfin Desktop.app/Contents/MacOS/Jellyfin Desktop" $out/bin/jellyfindesktop
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/jellyfin/jellyfin-desktop";
-    description = "Jellyfin Desktop Client";
-    license = with lib.licenses; [
-      gpl2Only
-      mit
-    ];
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
-    maintainers = with lib.maintainers; [
-      jojosch
-      paumr
-    ];
-    mainProgram = "jellyfin-desktop";
-  };
-}
diff --git a/pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch b/pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch
deleted file mode 100644
index de50edd43f96..000000000000
--- a/pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/src/shared/UniqueApplication.h
-+++ b/src/shared/UniqueApplication.h
-@@ -6,6 +6,7 @@
- #define KONVERGO_UNIQUEAPPLICATION_H
- 
- #include <QObject>
-+#include <QDebug>
- #include "Paths.h"
- #include "LocalJsonServer.h"
- #include "LocalJsonClient.h"
-@@ -35,7 +36,7 @@
-     });
- 
-     if (!m_server->listen())
--      throw FatalException("Failed to listen to uniqueApp socket: " + m_server->errorString());
-+      qWarning() << "Failed to listen to uniqueApp socket: " << m_server->errorString();
-   }
- 
-   bool ensureUnique()
diff --git a/pkgs/by-name/je/jellyfin-desktop/non-fatal-unique-app.patch b/pkgs/by-name/je/jellyfin-desktop/non-fatal-unique-app.patch
new file mode 100644
index 000000000000..de50edd43f96
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-desktop/non-fatal-unique-app.patch
@@ -0,0 +1,19 @@
+--- a/src/shared/UniqueApplication.h
++++ b/src/shared/UniqueApplication.h
+@@ -6,6 +6,7 @@
+ #define KONVERGO_UNIQUEAPPLICATION_H
+ 
+ #include <QObject>
++#include <QDebug>
+ #include "Paths.h"
+ #include "LocalJsonServer.h"
+ #include "LocalJsonClient.h"
+@@ -35,7 +36,7 @@
+     });
+ 
+     if (!m_server->listen())
+-      throw FatalException("Failed to listen to uniqueApp socket: " + m_server->errorString());
++      qWarning() << "Failed to listen to uniqueApp socket: " << m_server->errorString();
+   }
+ 
+   bool ensureUnique()
diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
new file mode 100644
index 000000000000..0c62dc24ed2d
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  ninja,
+  python3,
+  kdePackages,
+  mpv-unwrapped,
+  libcec,
+  SDL2,
+  libxrandr,
+  cacert,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jellyfin-desktop";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jellyfin";
+    repo = "jellyfin-desktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ITlYOrMS6COx9kDRSBi4wM6mzL/Q2G5X9GbABwDIOe4=";
+    fetchSubmodules = true;
+  };
+  patches = [
+    ./non-fatal-unique-app.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.wrapQtAppsHook
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin python3;
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtdeclarative
+    kdePackages.qtwebchannel
+    kdePackages.qtwebengine
+    mpv-unwrapped
+
+    # input sources
+    libcec
+    SDL2
+
+    # frame rate switching
+    libxrandr
+    cacert
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) kdePackages.mpvqt;
+
+  cmakeFlags = [
+    "-DCHECK_FOR_UPDATES=OFF"
+    # workaround for Qt cmake weirdness
+    "-DQT_DISABLE_NO_DEFAULT_PATH_IN_QT_PACKAGES=ON"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DUSE_STATIC_MPVQT=ON"
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "-DUSE_STATIC_MPVQT=OFF";
+
+  qtWrapperArgs = [
+    "--set QT_STYLE_OVERRIDE Fusion"
+    "--set NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin $out/Applications
+    mv "$out/Jellyfin Desktop.app" $out/Applications
+    ln -s "$out/Applications/Jellyfin Desktop.app/Contents/MacOS/Jellyfin Desktop" $out/bin/jellyfindesktop
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/jellyfin/jellyfin-desktop";
+    description = "Jellyfin Desktop Client";
+    license = with lib.licenses; [
+      gpl2Only
+      mit
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      jojosch
+      paumr
+    ];
+    mainProgram = "jellyfin-desktop";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a786b2e13f0..d957c5d64fbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1804,8 +1804,6 @@ with pkgs;
 
   intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
 
-  jellyfin-desktop = kdePackages.callPackage ../applications/video/jellyfin-desktop { };
-
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
   klaus = with python3Packages; toPythonApplication klaus;
