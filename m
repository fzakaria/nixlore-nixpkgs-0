From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kwi: init at 0.1.0-unstable-2026-10-30
Date: Fri, 30 Oct 2026 15:14:49 +0000
Message-ID: <581011.patch.ef7442da7c46@nixpkgs.nixlore.dev>
In-Reply-To: <581011@nixpkgs.nixlore.dev>
References: <581011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581011/commits/ef7442da7c4636868b93086b1c55d2df76466884
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode bigpickle
Assisted-by: gemini-cli gemini 3.5 pro
---
 pkgs/kde/default.nix          |   1 +
 pkgs/kde/misc/kwi/default.nix | 111 ++++++++++++++++++++++++++++++++++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/kde/misc/kwi/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2b7d55a76741..59d8516e4f8f 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -82,6 +82,7 @@ let
         kio-snapshot = self.callPackage ./misc/kio-snapshot { };
         klevernotes = self.callPackage ./misc/klevernotes { };
         ktextaddons = self.callPackage ./misc/ktextaddons { };
+        kwi = self.callPackage ./misc/kwi { };
         marknote = self.callPackage ./misc/marknote { };
         mpvqt = self.callPackage ./misc/mpvqt { };
         phonon = self.callPackage ./misc/phonon { };
diff --git a/pkgs/kde/misc/kwi/default.nix b/pkgs/kde/misc/kwi/default.nix
new file mode 100644
index 000000000000..0f9c25d921e9
--- /dev/null
+++ b/pkgs/kde/misc/kwi/default.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  ninja,
+  pkg-config,
+  extra-cmake-modules,
+  wrapQtAppsHook,
+  libghostty-vt,
+  testers,
+  qtbase,
+  qtdeclarative,
+  qtshadertools,
+  qtsvg,
+  kconfig,
+  kcoreaddons,
+  kdbusaddons,
+  kguiaddons,
+  ki18n,
+  kio,
+  kirigami,
+  kirigami-addons,
+  kirigami-app-components,
+  kitemmodels,
+  knotifications,
+  kparts,
+  kpty,
+  kwidgetsaddons,
+  kwindowsystem,
+  kxmlgui,
+  qqc2-desktop-style,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kwi";
+  version = "0.1.0-unstable-2026-10-30";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "utilities";
+    repo = "kwi";
+    rev = "e023240d202cd43004f52b2b0b8efcd979e62d80";
+    hash = "sha256-XtlAzjFKUYh0ha3c9kqq5LYbN7XzAI8shmkbd+2VmoA=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libghostty-vt
+
+    # Qt 6
+    qtbase
+    qtdeclarative
+    qtshadertools
+    qtsvg
+
+    # KDE Frameworks 6
+    kconfig
+    kcoreaddons
+    kdbusaddons
+    kguiaddons
+    ki18n
+    kio
+    kirigami
+    kirigami-addons
+    kirigami-app-components
+    kitemmodels
+    knotifications
+    kparts
+    kpty
+    kwidgetsaddons
+    kwindowsystem
+    kxmlgui
+    qqc2-desktop-style
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "QT_QPA_PLATFORM=offscreen kwi --version";
+      version = "0.1.0";
+    };
+  };
+
+  meta = {
+    description = "Modern and fast terminal for KDE Plasma and other desktops";
+    homepage = "https://invent.kde.org/utilities/kwi";
+    license = with lib.licenses; [
+      gpl2Only
+      gpl3Only
+      lgpl21Only
+      lgpl3Only
+      bsd2
+      cc0
+    ];
+    mainProgram = "kwi";
+    maintainers = [ ];
+    teams = [ lib.teams.qt-kde ];
+    platforms = lib.platforms.linux;
+  };
+})
