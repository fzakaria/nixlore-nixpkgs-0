From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] xfce4-sensors-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:23 +0000
Message-ID: <472595.patch.cb03cee58fbd@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/cb03cee58fbd8dc1de7519b31bad2703aa227005
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-sensors-plugin/package.nix       | 73 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  7 +-
 .../xfce4-sensors-plugin/default.nix          | 73 -------------------
 3 files changed, 74 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
new file mode 100644
index 000000000000..7a9a7e5689e1
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libX11,
+  libXext,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  libnotify,
+  lm_sensors,
+  linuxPackages,
+  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform linuxPackages.nvidia_x11.settings.libXNVCtrl,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-sensors-plugin";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-sensors-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-sensors-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-hARCuH/d3NhZW9n4Pqi4H3cf4pa7nSq/Dhl54ghyeuk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libX11
+    libXext
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    libnotify
+    lm_sensors
+  ]
+  ++ lib.optionals nvidiaSupport [ linuxPackages.nvidia_x11.settings.libXNVCtrl ];
+
+  mesonFlags = [
+    (lib.mesonEnable "xnvctrl" nvidiaSupport)
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-sensors-plugin";
+    rev-prefix = "xfce4-sensors-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-sensors-plugin";
+    description = "Panel plug-in for different sensors using acpi, lm_sensors and hddtemp";
+    mainProgram = "xfce4-sensors";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 865b450b02bd..0db4340eed19 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -87,12 +87,6 @@ makeScopeWithSplicing' {
 
       xfwm4-themes = callPackage ./art/xfwm4-themes { };
 
-      #### PANEL PLUGINS
-
-      xfce4-sensors-plugin = callPackage ./panel-plugins/xfce4-sensors-plugin {
-        libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
-      };
-
     }
     // lib.optionalAttrs config.allowAliases {
       #### ALIASES
@@ -147,5 +141,6 @@ makeScopeWithSplicing' {
   xfce4-whiskermenu-plugin = lib.warnOnInstantiate "‘xfce.xfce4-whiskermenu-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-whiskermenu-plugin’ directly" pkgs.xfce4-whiskermenu-plugin; # Added on 2025-12-19
   xfce4-windowck-plugin = lib.warnOnInstantiate "‘xfce.xfce4-windowck-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-windowck-plugin’ directly" pkgs.xfce4-windowck-plugin; # Added on 2025-12-19
   xfce4-pulseaudio-plugin = lib.warnOnInstantiate "‘xfce.xfce4-pulseaudio-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-pulseaudio-plugin’ directly" pkgs.xfce4-pulseaudio-plugin; # Added on 2025-12-19
+  xfce4-sensors-plugin = lib.warnOnInstantiate "‘xfce.xfce4-sensors-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-sensors-plugin’ directly" pkgs.xfce4-sensors-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix
deleted file mode 100644
index a0d57d814510..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libX11,
-  libXext,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  libnotify,
-  lm_sensors,
-  libXNVCtrl,
-  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform libXNVCtrl,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-sensors-plugin";
-  version = "1.5.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-sensors-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-sensors-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hARCuH/d3NhZW9n4Pqi4H3cf4pa7nSq/Dhl54ghyeuk=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libX11
-    libXext
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    libnotify
-    lm_sensors
-  ]
-  ++ lib.optionals nvidiaSupport [ libXNVCtrl ];
-
-  mesonFlags = [
-    (lib.mesonEnable "xnvctrl" nvidiaSupport)
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-sensors-plugin";
-    rev-prefix = "xfce4-sensors-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-sensors-plugin";
-    description = "Panel plug-in for different sensors using acpi, lm_sensors and hddtemp";
-    mainProgram = "xfce4-sensors";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.xfce ];
-  };
-})
