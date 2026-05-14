From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-remotecontrollers: init at 0-unstable-2026-06-06
Date: Thu, 14 May 2026 04:18:46 +0000
Message-ID: <520003.patch.2af1a54d01d9@nixpkgs.nixlore.dev>
In-Reply-To: <520003@nixpkgs.nixlore.dev>
References: <520003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520003/commits/2af1a54d01d9e925a33cf48dab9bd28828056960
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declare the ECM, KDE Framework, ScreenSaverDBusInterface, Plasma TaskManager and project dependencies needed by the CMake configure phase.

This packages the standalone Plasma Remote Controllers KCM and controller bridge. Plasma Bigscreen has its own integrated inputhandler for CEC and game controllers; this is not required to describe the Bigscreen input path. The source also conditionally builds its Wiimote/Nunchuk path when libxwiimote is found, and the candidate build detected libxwiimote 2. Upstream documents that path but says Wiimote support is not currently recommended because the Wiimote is unmaintained.

A reviewer reports the project is end-of-life. The official repository is not archived, but its latest source-code change is from July 2025; later repository activity is not evidence of active maintenance. No physical controller integration was tested.

ordering: fixed

Co-authored-by: Abdelhakim Qbaich <abdelhakim@qbaich.com>

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/kde/default.nix                          |  1 +
 .../misc/plasma-remotecontrollers/default.nix | 93 +++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/kde/misc/plasma-remotecontrollers/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2b7d55a76741..1c8977374c7c 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -87,6 +87,7 @@ let
         phonon = self.callPackage ./misc/phonon { };
         phonon-vlc = self.callPackage ./misc/phonon-vlc { };
         plasma-pass = self.callPackage ./misc/plasma-pass { };
+        plasma-remotecontrollers = self.callPackage ./misc/plasma-remotecontrollers { };
         plasma-wayland-protocols = self.callPackage ./misc/plasma-wayland-protocols { };
         polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
diff --git a/pkgs/kde/misc/plasma-remotecontrollers/default.nix b/pkgs/kde/misc/plasma-remotecontrollers/default.nix
new file mode 100644
index 000000000000..e2d64b593749
--- /dev/null
+++ b/pkgs/kde/misc/plasma-remotecontrollers/default.nix
@@ -0,0 +1,93 @@
+{
+  mkKdeDerivation,
+  lib,
+  fetchFromGitLab,
+  pkg-config,
+  extra-cmake-modules,
+  libevdev,
+  libcec,
+  libcec_platform,
+  kscreenlocker,
+  kconfig,
+  knotifications,
+  ki18n,
+  solid,
+  kcoreaddons,
+  kdeclarative,
+  kdbusaddons,
+  kcmutils,
+  kpackage,
+  kwindowsystem,
+  kstatusnotifieritem,
+  plasma-workspace,
+  sdl3,
+  xwiimote,
+}:
+
+mkKdeDerivation {
+  pname = "plasma-remotecontrollers";
+  version = "0-unstable-2026-06-06";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma-bigscreen";
+    repo = "plasma-remotecontrollers";
+    rev = "3ee2a2a1c23759db74890e644f341a1969d4fe4f";
+    hash = "sha256-DgixSiQe4GGC4TMvtAOfEK+IJQp74f6GUu8gHPrX8wM=";
+  };
+
+  extraNativeBuildInputs = [
+    extra-cmake-modules
+    pkg-config
+  ];
+
+  extraCmakeFlags = [
+    "-DECM_DIR=${extra-cmake-modules}/share/ECM/cmake"
+  ];
+
+  extraBuildInputs = [
+    libevdev
+    libcec
+    libcec_platform
+    kscreenlocker
+    kconfig
+    knotifications
+    ki18n
+    solid
+    kcoreaddons
+    kdeclarative
+    kdbusaddons
+    kcmutils
+    kpackage
+    kwindowsystem
+    kstatusnotifieritem
+    plasma-workspace # provides LibTaskManagerConfig.cmake
+    sdl3
+    xwiimote
+  ];
+
+  postPatch = ''
+    # Plasma version numbers are required to match, but we are building an
+    # unreleased package against a stable Plasma release.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(PROJECT_VERSION "6.4.50")' 'set(PROJECT_VERSION "${plasma-workspace.version}")'
+  '';
+
+  meta = {
+    # Waiting on https://invent.kde.org/plasma-bigscreen/plasma-remotecontrollers/-/merge_requests/71
+    # To simplify/autofill
+    license = with lib.licenses; [
+      bsd2
+      cc0
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+      lgpl2Plus
+      lgpl21Only
+      lgpl3Only
+      gpl3Plus # LicenseRef-KDE-Accepted-GPL
+      lgpl3Plus # LicenseRef-KDE-Accepted-LGPL
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
