From: "Vikingnope" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] jellyfin-media-player: rename to jellyfin-desktop
Date: Mon, 29 Dec 2025 15:53:47 +0000
Message-ID: <475079.patch.11f28b1d9038@nixpkgs.nixlore.dev>
In-Reply-To: <475079@nixpkgs.nixlore.dev>
References: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079/commits/11f28b1d9038b075c912bd7cfea737d029509eeb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 108c36953a75771675e0056bb94f2467784353cf)
---
 .../video/jellyfin-desktop/default.nix        | 101 ++++++++++++++++++
 .../non-fatal-unique-app.patch                |  19 ++++
 .../video/jellyfin-media-player/default.nix   |  83 --------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 122 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/applications/video/jellyfin-desktop/default.nix
 create mode 100644 pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch
 delete mode 100644 pkgs/applications/video/jellyfin-media-player/default.nix

diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
new file mode 100644
index 000000000000..2e3cbdbec819
--- /dev/null
+++ b/pkgs/applications/video/jellyfin-desktop/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  ninja,
+  python3,
+  wrapQtAppsHook,
+  qtbase,
+  qtdeclarative,
+  qtwebchannel,
+  qtwebengine,
+  mpv-unwrapped,
+  mpvqt,
+  libcec,
+  SDL2,
+  libXrandr,
+  cacert,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "jellyfin-desktop";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jellyfin";
+    repo = "jellyfin-desktop";
+    rev = "v${version}";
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
+    wrapQtAppsHook
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin python3;
+
+  buildInputs = [
+    qtbase
+    qtdeclarative
+    qtwebchannel
+    qtwebengine
+    mpv-unwrapped
+
+    # input sources
+    libcec
+    SDL2
+
+    # frame rate switching
+    libXrandr
+    cacert
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) mpvqt;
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
+      kranzes
+      paumr
+    ];
+    mainProgram = "jellyfin-desktop";
+  };
+}
diff --git a/pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch b/pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch
new file mode 100644
index 000000000000..de50edd43f96
--- /dev/null
+++ b/pkgs/applications/video/jellyfin-desktop/non-fatal-unique-app.patch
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
diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
deleted file mode 100644
index 4927d2c563f0..000000000000
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  ninja,
-  wrapQtAppsHook,
-  qtbase,
-  qtdeclarative,
-  qtwebchannel,
-  qtwebengine,
-  mpvqt,
-  libcec,
-  SDL2,
-  libXrandr,
-}:
-stdenv.mkDerivation rec {
-  pname = "jellyfin-media-player";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "jellyfin";
-    repo = "jellyfin-media-player";
-    rev = "v${version}";
-    hash = "sha256-tdjmOeuC3LFEIDSH8X9LG/myvE1FoxwR1zpDQRyaTkQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-    qtwebchannel
-    qtwebengine
-
-    mpvqt
-
-    # input sources
-    libcec
-    SDL2
-
-    # frame rate switching
-    libXrandr
-  ];
-
-  cmakeFlags = [
-    "-DCHECK_FOR_UPDATES=OFF"
-    "-DUSE_STATIC_MPVQT=OFF"
-    # workaround for Qt cmake weirdness
-    "-DQT_DISABLE_NO_DEFAULT_PATH_IN_QT_PACKAGES=ON"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin $out/Applications
-    mv "$out/Jellyfin Media Player.app" $out/Applications
-    ln -s "$out/Applications/Jellyfin Media Player.app/Contents/MacOS/Jellyfin Media Player" $out/bin/jellyfinmediaplayer
-  '';
-
-  meta = {
-    homepage = "https://github.com/jellyfin/jellyfin-media-player";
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
-      kranzes
-      paumr
-    ];
-    mainProgram = "jellyfinmediaplayer";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b920753c98f8..4a19be91e117 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -751,6 +751,7 @@ mapAliases {
   jdk23_headless = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
   jdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
   jdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
+  jellyfin-media-player = jellyfin-desktop; # Added 2025-12-14
   jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintenance upstream."; # Added 2025-11-20
   jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   jing = jing-trang; # Added 2025-09-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a22b0da0825..f05e893653bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2081,7 +2081,7 @@ with pkgs;
 
   intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
 
-  jellyfin-media-player = kdePackages.callPackage ../applications/video/jellyfin-media-player { };
+  jellyfin-desktop = kdePackages.callPackage ../applications/video/jellyfin-desktop { };
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
