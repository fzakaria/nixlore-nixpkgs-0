From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire: unify plugins with main wayfire by-name entry
Date: Sun, 06 Dec 2026 21:58:35 +0000
Message-ID: <598481.patch.0737c0ec84bf@nixpkgs.nixlore.dev>
In-Reply-To: <598481@nixpkgs.nixlore.dev>
References: <598481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598481/commits/0737c0ec84bf039eaf57f4225287cf27482b08a4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/plugins.nix       | 24 ------
 .../wayfire/wayfire-plugins-extra.nix         | 75 -------------------
 .../window-managers/wayfire/wcm.nix           | 63 ----------------
 .../window-managers/wayfire/wf-shell.nix      | 61 ---------------
 .../window-managers/wayfire/wrapper.nix       | 41 ----------
 pkgs/by-name/wa/wayfire/plugins.nix           | 24 ++++++
 .../wa/wayfire/wayfire-plugins-extra.nix      | 75 +++++++++++++++++++
 pkgs/by-name/wa/wayfire/wcm.nix               | 63 ++++++++++++++++
 pkgs/by-name/wa/wayfire/wf-shell.nix          | 61 +++++++++++++++
 pkgs/by-name/wa/wayfire/wrapper.nix           | 41 ++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 11 files changed, 266 insertions(+), 268 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/wayfire/plugins.nix
 delete mode 100644 pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
 delete mode 100644 pkgs/applications/window-managers/wayfire/wcm.nix
 delete mode 100644 pkgs/applications/window-managers/wayfire/wf-shell.nix
 delete mode 100644 pkgs/applications/window-managers/wayfire/wrapper.nix
 create mode 100644 pkgs/by-name/wa/wayfire/plugins.nix
 create mode 100644 pkgs/by-name/wa/wayfire/wayfire-plugins-extra.nix
 create mode 100644 pkgs/by-name/wa/wayfire/wcm.nix
 create mode 100644 pkgs/by-name/wa/wayfire/wf-shell.nix
 create mode 100644 pkgs/by-name/wa/wayfire/wrapper.nix

diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
deleted file mode 100644
index 0ea3bf7cd866..000000000000
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-}:
-
-lib.makeScope pkgs.newScope (
-  self:
-  let
-    inherit (self) callPackage;
-  in
-  {
-    wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
-    wcm = callPackage ./wcm.nix { };
-    wf-shell = callPackage ./wf-shell.nix { };
-  }
-)
-// lib.optionalAttrs config.allowAliases {
-  firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
-  focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra"; # Added 2025-11-09
-  wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra"; # Added 2025-11-09
-  windecor = throw "wayfirePlugins.windecor has been removed as it is unmaintained"; # Added 2025-11-09
-  wwp-switcher = throw "wayfirePlugins.wwp-switcher has been removed as it is unmaintained"; # Added 2025-11-09
-}
diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
deleted file mode 100644
index 6c3177fdae96..000000000000
--- a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  wayfire,
-  wayland-scanner,
-  wf-config,
-  boost,
-  libdrm,
-  libevdev,
-  libinput,
-  libxkbcommon,
-  vulkan-headers,
-  libxcb-wm,
-  gtkmm3,
-  withFiltersPlugin ? true,
-  withFocusRequestPlugin ? true,
-  withPixdecorPlugin ? true,
-  withWayfireShadowsPlugin ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wayfire-plugins-extra";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "WayfireWM";
-    repo = "wayfire-plugins-extra";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-C5dgs81R4XuPjIm7sj1Mtu4IMIRBEYU6izg2olymeVI=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    wayfire
-    wf-config
-    boost
-    libdrm
-    libevdev
-    libinput
-    libxkbcommon
-    vulkan-headers
-    libxcb-wm
-    gtkmm3
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "enable_filters" withFiltersPlugin)
-    (lib.mesonBool "enable_focus_request" withFocusRequestPlugin)
-    (lib.mesonBool "enable_pixdecor" withPixdecorPlugin)
-    (lib.mesonBool "enable_wayfire_shadows" withWayfireShadowsPlugin)
-  ];
-
-  env = {
-    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
-  };
-
-  meta = {
-    homepage = "https://github.com/WayfireWM/wayfire-plugins-extra";
-    description = "Additional plugins for Wayfire";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wineee ];
-    inherit (wayfire.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
deleted file mode 100644
index cc9902acc0dc..000000000000
--- a/pkgs/applications/window-managers/wayfire/wcm.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  wayfire,
-  wf-shell,
-  wayland-scanner,
-  wayland-protocols,
-  gtk3,
-  gtkmm3,
-  libevdev,
-  libxml2,
-  libxkbcommon,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wcm";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "WayfireWM";
-    repo = "wcm";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-O4BYwb+GOMZIn3I2B/WMJ5tUZlaegvwBuyNK9l/gxvQ=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    wayfire
-    wf-shell
-    wayland-protocols
-    gtk3
-    gtkmm3
-    libevdev
-    libxml2
-    libxkbcommon
-  ];
-
-  meta = {
-    homepage = "https://github.com/WayfireWM/wcm";
-    description = "Wayfire Config Manager";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      teatwig
-      wucke13
-      wineee
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "wcm";
-  };
-})
diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
deleted file mode 100644
index 0ad7e8efea7e..000000000000
--- a/pkgs/applications/window-managers/wayfire/wf-shell.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  wayfire,
-  alsa-lib,
-  gtkmm3,
-  gtk-layer-shell,
-  pulseaudio,
-  libdbusmenu-gtk3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wf-shell";
-  version = "0.10.0";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "WayfireWM";
-    repo = "wf-shell";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-PLTeFGecxVwU2LdwnDwiWB1OcbaZjJemMpT0pcCFf/w=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    wayfire
-    alsa-lib
-    gtkmm3
-    gtk-layer-shell
-    pulseaudio
-    libdbusmenu-gtk3
-  ];
-
-  mesonFlags = [ "--sysconfdir /etc" ];
-
-  meta = {
-    homepage = "https://github.com/WayfireWM/wf-shell";
-    description = "GTK3-based panel for Wayfire";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      wucke13
-      wineee
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/applications/window-managers/wayfire/wrapper.nix b/pkgs/applications/window-managers/wayfire/wrapper.nix
deleted file mode 100644
index 8806cad869df..000000000000
--- a/pkgs/applications/window-managers/wayfire/wrapper.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  symlinkJoin,
-  lib,
-  makeWrapper,
-  wayfire,
-  plugins ? [ ],
-}:
-
-symlinkJoin {
-  pname = "wayfire-wrapped";
-  inherit (wayfire) version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  paths = [
-    wayfire
-  ]
-  ++ plugins;
-
-  postBuild = ''
-    for binary in $out/bin/*; do
-      wrapProgram $binary \
-        --prefix WAYFIRE_PLUGIN_PATH : $out/lib/wayfire \
-        --prefix WAYFIRE_PLUGIN_XML_PATH : $out/share/wayfire/metadata
-    done
-  '';
-
-  preferLocalBuild = true;
-
-  passthru = wayfire.passthru // {
-    unwrapped = wayfire;
-  };
-
-  meta = wayfire.meta // {
-    outputsToInstall = [ "out" ];
-    # To prevent builds on hydra
-    hydraPlatforms = [ ];
-    # prefer wrapper over the package
-    priority = (wayfire.meta.priority or lib.meta.defaultPriority) - 1;
-  };
-}
diff --git a/pkgs/by-name/wa/wayfire/plugins.nix b/pkgs/by-name/wa/wayfire/plugins.nix
new file mode 100644
index 000000000000..0ea3bf7cd866
--- /dev/null
+++ b/pkgs/by-name/wa/wayfire/plugins.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+}:
+
+lib.makeScope pkgs.newScope (
+  self:
+  let
+    inherit (self) callPackage;
+  in
+  {
+    wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
+    wcm = callPackage ./wcm.nix { };
+    wf-shell = callPackage ./wf-shell.nix { };
+  }
+)
+// lib.optionalAttrs config.allowAliases {
+  firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
+  focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra"; # Added 2025-11-09
+  wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra"; # Added 2025-11-09
+  windecor = throw "wayfirePlugins.windecor has been removed as it is unmaintained"; # Added 2025-11-09
+  wwp-switcher = throw "wayfirePlugins.wwp-switcher has been removed as it is unmaintained"; # Added 2025-11-09
+}
diff --git a/pkgs/by-name/wa/wayfire/wayfire-plugins-extra.nix b/pkgs/by-name/wa/wayfire/wayfire-plugins-extra.nix
new file mode 100644
index 000000000000..6c3177fdae96
--- /dev/null
+++ b/pkgs/by-name/wa/wayfire/wayfire-plugins-extra.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayfire,
+  wayland-scanner,
+  wf-config,
+  boost,
+  libdrm,
+  libevdev,
+  libinput,
+  libxkbcommon,
+  vulkan-headers,
+  libxcb-wm,
+  gtkmm3,
+  withFiltersPlugin ? true,
+  withFocusRequestPlugin ? true,
+  withPixdecorPlugin ? true,
+  withWayfireShadowsPlugin ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wayfire-plugins-extra";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = "wayfire-plugins-extra";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-C5dgs81R4XuPjIm7sj1Mtu4IMIRBEYU6izg2olymeVI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayfire
+    wf-config
+    boost
+    libdrm
+    libevdev
+    libinput
+    libxkbcommon
+    vulkan-headers
+    libxcb-wm
+    gtkmm3
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "enable_filters" withFiltersPlugin)
+    (lib.mesonBool "enable_focus_request" withFocusRequestPlugin)
+    (lib.mesonBool "enable_pixdecor" withPixdecorPlugin)
+    (lib.mesonBool "enable_wayfire_shadows" withWayfireShadowsPlugin)
+  ];
+
+  env = {
+    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
+  };
+
+  meta = {
+    homepage = "https://github.com/WayfireWM/wayfire-plugins-extra";
+    description = "Additional plugins for Wayfire";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wineee ];
+    inherit (wayfire.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/wa/wayfire/wcm.nix b/pkgs/by-name/wa/wayfire/wcm.nix
new file mode 100644
index 000000000000..cc9902acc0dc
--- /dev/null
+++ b/pkgs/by-name/wa/wayfire/wcm.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  wayfire,
+  wf-shell,
+  wayland-scanner,
+  wayland-protocols,
+  gtk3,
+  gtkmm3,
+  libevdev,
+  libxml2,
+  libxkbcommon,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wcm";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = "wcm";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-O4BYwb+GOMZIn3I2B/WMJ5tUZlaegvwBuyNK9l/gxvQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    wayfire
+    wf-shell
+    wayland-protocols
+    gtk3
+    gtkmm3
+    libevdev
+    libxml2
+    libxkbcommon
+  ];
+
+  meta = {
+    homepage = "https://github.com/WayfireWM/wcm";
+    description = "Wayfire Config Manager";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      teatwig
+      wucke13
+      wineee
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wcm";
+  };
+})
diff --git a/pkgs/by-name/wa/wayfire/wf-shell.nix b/pkgs/by-name/wa/wayfire/wf-shell.nix
new file mode 100644
index 000000000000..0ad7e8efea7e
--- /dev/null
+++ b/pkgs/by-name/wa/wayfire/wf-shell.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wayfire,
+  alsa-lib,
+  gtkmm3,
+  gtk-layer-shell,
+  pulseaudio,
+  libdbusmenu-gtk3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wf-shell";
+  version = "0.10.0";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = "wf-shell";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-PLTeFGecxVwU2LdwnDwiWB1OcbaZjJemMpT0pcCFf/w=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayfire
+    alsa-lib
+    gtkmm3
+    gtk-layer-shell
+    pulseaudio
+    libdbusmenu-gtk3
+  ];
+
+  mesonFlags = [ "--sysconfdir /etc" ];
+
+  meta = {
+    homepage = "https://github.com/WayfireWM/wf-shell";
+    description = "GTK3-based panel for Wayfire";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      wucke13
+      wineee
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/wa/wayfire/wrapper.nix b/pkgs/by-name/wa/wayfire/wrapper.nix
new file mode 100644
index 000000000000..8806cad869df
--- /dev/null
+++ b/pkgs/by-name/wa/wayfire/wrapper.nix
@@ -0,0 +1,41 @@
+{
+  symlinkJoin,
+  lib,
+  makeWrapper,
+  wayfire,
+  plugins ? [ ],
+}:
+
+symlinkJoin {
+  pname = "wayfire-wrapped";
+  inherit (wayfire) version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  paths = [
+    wayfire
+  ]
+  ++ plugins;
+
+  postBuild = ''
+    for binary in $out/bin/*; do
+      wrapProgram $binary \
+        --prefix WAYFIRE_PLUGIN_PATH : $out/lib/wayfire \
+        --prefix WAYFIRE_PLUGIN_XML_PATH : $out/share/wayfire/metadata
+    done
+  '';
+
+  preferLocalBuild = true;
+
+  passthru = wayfire.passthru // {
+    unwrapped = wayfire;
+  };
+
+  meta = wayfire.meta // {
+    outputsToInstall = [ "out" ];
+    # To prevent builds on hydra
+    hydraPlatforms = [ ];
+    # prefer wrapper over the package
+    priority = (wayfire.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15a349229925..34745e3d8b04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8680,10 +8680,8 @@ with pkgs;
     imlib2 = imlib2-nox;
   };
 
-  wayfirePlugins = recurseIntoAttrs (
-    callPackage ../applications/window-managers/wayfire/plugins.nix { }
-  );
-  wayfire-with-plugins = callPackage ../applications/window-managers/wayfire/wrapper.nix {
+  wayfirePlugins = recurseIntoAttrs (callPackage ../by-name/wa/wayfire/plugins.nix { });
+  wayfire-with-plugins = callPackage ../by-name/wa/wayfire/wrapper.nix {
     plugins = with wayfirePlugins; [
       wcm
       wf-shell
