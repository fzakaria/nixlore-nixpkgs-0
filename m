From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-bigscreen: init at unstable-2026-05-11
Date: Thu, 14 May 2026 03:39:17 +0000
Message-ID: <519994.patch.a810941c4724@nixpkgs.nixlore.dev>
In-Reply-To: <519994@nixpkgs.nixlore.dev>
References: <519994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519994/commits/a810941c47245b7cf539ceb18026b636544cdee6
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/dependencies.json         |  5 +-
 pkgs/kde/generated/licenses.json             | 13 ++++
 pkgs/kde/plasma/default.nix                  |  1 +
 pkgs/kde/plasma/plasma-bigscreen/default.nix | 81 ++++++++++++++++++++
 4 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/plasma/plasma-bigscreen/default.nix

diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 95c6cd1002fa..621640d8fa73 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -5315,9 +5315,12 @@
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
+      "kdbusaddons",
+      "kglobalaccel",
       "ki18n",
       "kiconthemes",
       "kio",
+      "kirigami",
       "kjobwidgets",
       "knotifications",
       "kpackage",
@@ -6611,4 +6614,4 @@
     ]
   },
   "version": "a9cc2f9b"
-}
\ No newline at end of file
+}
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index 12e03ba44697..9914bb152fff 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -2662,6 +2662,19 @@
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
+  "plasma-bigscreen": [
+    "CC-BY-SA-4.0",
+    "CC0-1.0",
+    "GPL-2.0-only",
+    "GPL-2.0-or-later",
+    "GPL-3.0-only",
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
+  ],
   "plasma-browser-integration": [
     "BSD-2-Clause",
     "CC0-1.0",
diff --git a/pkgs/kde/plasma/default.nix b/pkgs/kde/plasma/default.nix
index 18a9a67a9162..3eeb6f2b7d52 100644
--- a/pkgs/kde/plasma/default.nix
+++ b/pkgs/kde/plasma/default.nix
@@ -41,6 +41,7 @@
   oxygen-sounds = callPackage ./oxygen-sounds { };
   plasma-activities = callPackage ./plasma-activities { };
   plasma-activities-stats = callPackage ./plasma-activities-stats { };
+  plasma-bigscreen = callPackage ./plasma-bigscreen { };
   plasma-browser-integration = callPackage ./plasma-browser-integration { };
   plasma-desktop = callPackage ./plasma-desktop { };
   plasma-dialer = callPackage ./plasma-dialer { };
diff --git a/pkgs/kde/plasma/plasma-bigscreen/default.nix b/pkgs/kde/plasma/plasma-bigscreen/default.nix
new file mode 100644
index 000000000000..0c2f47502b06
--- /dev/null
+++ b/pkgs/kde/plasma/plasma-bigscreen/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchFromGitLab,
+  pkg-config,
+  kdeconnect-kde,
+  kdeclarative,
+  kscreen,
+  libcec,
+  milou,
+  plasma-nano,
+  plasma-nm,
+  plasma-workspace,
+  plasma-wayland-protocols,
+  qcoro,
+  qtmultimedia,
+  qtwayland,
+  qtwebengine,
+  sdl3,
+  wayland,
+}:
+
+mkKdeDerivation {
+  pname = "plasma-bigscreen";
+  version = "unstable-2026-05-11";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma";
+    repo = "plasma-bigscreen";
+    rev = "5602f65bcac23fc8f8a8a3f69c130da4fd00df19";
+    hash = "sha256-APdiGFNLLvDk4+5igVgw/GDJnrPIkq3gmGBSvs7v/8U=";
+  };
+
+  extraNativeBuildInputs = [
+    pkg-config
+  ];
+
+  extraBuildInputs = [
+    libcec
+    kdeconnect-kde
+    kdeclarative
+    kscreen
+    milou
+    plasma-nano
+    plasma-nm
+    plasma-wayland-protocols
+    qcoro
+    qtmultimedia
+    qtwayland
+    qtwebengine
+    sdl3
+    wayland
+  ];
+
+  dontQmlLint = true; # FIXME: qmllint fails to resolve Bigscreen's nested QML import paths.
+
+  extraCmakeFlags = [
+    # FIXME: work around Qt 6.10 cmake API changes
+    "-DQT_FIND_PRIVATE_MODULES=1"
+  ];
+
+  postPatch = ''
+    substituteInPlace bin/plasma-bigscreen-wayland.in \
+      --replace-fail @KDE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"
+
+    substituteInPlace bin/plasma-bigscreen-wayland.desktop.cmake \
+      --replace-fail @CMAKE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"
+
+    # Plasma version numbers are required to match, but we are building an
+    # unreleased package against a stable Plasma release.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(PROJECT_VERSION "6.5.80")' 'set(PROJECT_VERSION "${plasma-workspace.version}")'
+  '';
+
+  passthru.providedSessions = [ "plasma-bigscreen-wayland" ];
+
+  meta = {
+    platforms = lib.platforms.linux;
+  };
+}
