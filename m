From: "Canaan Epperson" <c_eps@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.plasmazones: init at 3.0.6
Date: Thu, 21 May 2026 00:53:49 +0000
Message-ID: <522436.patch.ca8ff084de9c@nixpkgs.nixlore.dev>
In-Reply-To: <522436@nixpkgs.nixlore.dev>
References: <522436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522436/commits/ca8ff084de9cfbf94d4ed3975cb2a03440b0e560
X-GitHub-Login: Disciple153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
---
 pkgs/kde/plasma/default.nix             |   1 +
 pkgs/kde/plasma/plasmazones/package.nix | 117 ++++++++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/kde/plasma/plasmazones/package.nix

diff --git a/pkgs/kde/plasma/default.nix b/pkgs/kde/plasma/default.nix
index 18a9a67a9162..684ac623348d 100644
--- a/pkgs/kde/plasma/default.nix
+++ b/pkgs/kde/plasma/default.nix
@@ -62,6 +62,7 @@
   plasma-workspace = callPackage ./plasma-workspace { };
   plasma-workspace-wallpapers = callPackage ./plasma-workspace-wallpapers { };
   plasma5support = callPackage ./plasma5support { };
+  plasmazones = callPackage ./plasmazones/package.nix { };
   plymouth-kcm = callPackage ./plymouth-kcm { };
   polkit-kde-agent-1 = callPackage ./polkit-kde-agent-1 { };
   powerdevil = callPackage ./powerdevil { };
diff --git a/pkgs/kde/plasma/plasmazones/package.nix b/pkgs/kde/plasma/plasmazones/package.nix
new file mode 100644
index 000000000000..58304ef1b0cf
--- /dev/null
+++ b/pkgs/kde/plasma/plasmazones/package.nix
@@ -0,0 +1,117 @@
+# PlasmaZones — FancyZones-style window tiling for KDE Plasma
+# SPDX-License-Identifier: GPL-3.0-or-later
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  wayland,
+  wayland-scanner,
+  vulkan-headers,
+  vulkan-loader,
+  qt6,
+  kdePackages,
+}:
+
+# PlasmaZones requires Qt 6.6+ and KWin 6.6+.
+assert
+  (lib.versionAtLeast (lib.getVersion qt6.qtbase) "6.6")
+  || throw ''
+    PlasmaZones requires Qt 6.6+ and KDE/Plasma 6.6+ (KWin 6.6+).
+    Your nixpkgs provides Qt ${lib.getVersion qt6.qtbase}.
+    Use nixos-unstable or a nixpkgs revision that includes the Plasma 6.6 stack.
+  '';
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasmazones";
+  version = "3.0.6";
+
+  src = fetchFromGitHub {
+    owner = "fuddlesworth";
+    repo = "PlasmaZones";
+    rev = "a4d254b564c776adb9be5cc631ca88f5fda4ac8e";
+    hash = "sha256-CR4B3N5xYKxAEbXVG72wsHbi1IZxpNXIOZ7U/A7PzZo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wayland-scanner # Generates C bindings from Wayland protocol XMLs at build time
+    qt6.wrapQtAppsHook # Wraps binaries so they find Qt plugins at runtime
+    kdePackages.extra-cmake-modules # KDEInstallDirs, KDECMakeSettings, KDECompilerSettings
+  ];
+
+  buildInputs = [
+    qt6.qtbase # Core, Gui, Widgets, DBus, Concurrent
+    qt6.qtdeclarative # Qml, Quick, QuickControls2
+    qt6.qtshadertools # ShaderTools, ShaderToolsPrivate (zone overlay shaders)
+    qt6.qtsvg # Svg (icon rendering)
+    qt6.qtwayland # WaylandClient, WaylandClientPrivate (layer-shell QPA)
+    wayland # libwayland-client (direct Wayland protocol access)
+    vulkan-headers # Vulkan headers for QVulkanInstance (build-time only)
+    vulkan-loader # libvulkan.so (Vulkan RHI backend)
+  ]
+  ++ (with kdePackages; [
+    kcmutils # KDE System Settings module support
+    kglobalaccel # System-wide keyboard shortcuts
+    kirigami # QML UI framework used by the settings app
+    kwin # KWin effect plugin API (IID must match the running KWin)
+    plasma-activities # Optional: per-activity zone layouts
+  ]);
+
+  # The KCM (.so plugin loaded by systemsettings) and other QML consumers need
+  # these available at runtime in the user environment.
+  propagatedBuildInputs = with kdePackages; [
+    kirigami # org.kde.kirigami QML module
+    qqc2-desktop-style # org.kde.desktop Qt Quick Controls 2 style
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DUSE_KDE_FRAMEWORKS=ON" # Full KDE build: KWin effect + KCM + shortcuts
+    "-DBUILD_KWIN_EFFECT=ON" # KWin C++ effect plugin (visual zone overlays)
+    "-DBUILD_TESTING=OFF" # Tests require a running Wayland compositor
+    "-DBUILD_TOOLS=OFF" # Developer tools not needed in packages
+    "-DBUILD_PHOSPHOR_SHELL=OFF" # WIP shell component, not ready for packaging
+  ];
+
+  # ECM's KDEInstallDirs may resolve KDE_INSTALL_SYSTEMDUSERUNITDIR to an
+  # absolute host path (e.g. /usr/lib/systemd/user) that falls outside $out
+  # in the Nix sandbox. Force the relative path so the unit lands in $out.
+  preConfigure = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'if(NOT DEFINED KDE_INSTALL_SYSTEMDUSERUNITDIR)' \
+        'if(TRUE)  # Nix: always force relative systemd unit path'
+  '';
+
+  meta = {
+    description = "FancyZones-style window tiling and autotiling for KDE Plasma";
+    longDescription = ''
+      PlasmaZones brings Windows PowerToys FancyZones-style zone management to
+      KDE Plasma. Define zones on your screen, drag windows into them to snap
+      and resize. Features include autotiling with 24 algorithms, a visual
+      layout editor, GLSL shader effects, per-monitor and per-virtual-desktop
+      layouts, and full KDE integration via a KWin effect plugin and System
+      Settings module.
+
+      After installing, enable the daemon:
+        systemctl --user enable --now plasmazones.service
+
+      Then refresh the KDE service cache so the System Settings entry appears:
+        kbuildsycoca6 --noincremental
+    '';
+    homepage = "https://github.com/fuddlesworth/PlasmaZones";
+    changelog = "https://github.com/fuddlesworth/PlasmaZones/blob/main/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus # PlasmaZones itself
+      lgpl21Plus # Bundled Phosphor component libraries
+    ];
+    maintainers = with lib.maintainers; [ disciple153 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "plasmazonesd";
+  };
+})
