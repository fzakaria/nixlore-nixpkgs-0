From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire: bump ecosystem to v0.11.0
Date: Fri, 20 Feb 2026 17:46:02 +0000
Message-ID: <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
In-Reply-To: <492535@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535/commits/c4412d5c82d19c01fe28bec717056ec54bcc92a4
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/wayland/wayland-session.nix      |  1 +
 .../window-managers/wayfire/default.nix       | 35 ++++++++----
 .../window-managers/wayfire/pixdecor.nix      | 54 +++++++++++++++++++
 .../window-managers/wayfire/plugins.nix       |  1 +
 .../wayfire/wayfire-plugins-extra.nix         | 13 +++--
 .../window-managers/wayfire/wcm.nix           |  9 ++--
 .../window-managers/wayfire/wf-config.nix     |  4 +-
 .../window-managers/wayfire/wf-shell.nix      | 51 ++++++++++++++----
 pkgs/top-level/all-packages.nix               |  1 +
 9 files changed, 140 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/applications/window-managers/wayfire/pixdecor.nix

diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index 096a98a402cb..d514dbb4676d 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -10,6 +10,7 @@
   security = {
     polkit.enable = true;
     pam.services.swaylock = { };
+    pam.services.wf-locker = { };
   };
 
   programs = {
diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index aa21a197caf5..0acc7d608d62 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -22,18 +22,20 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  wlroots_0_19,
+  wlroots_0_20,
   pango,
   libxcb-wm,
   yyjson,
+  libgbm,
+  fetchpatch,
 }:
 let
-  wlroots = wlroots_0_19;
+  wlroots = wlroots_0_20;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfire";
-  version = "0.10.1";
+  version = "0.11.0";
 
   outputs = [
     "out"
@@ -45,13 +47,22 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wayfire";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-yiqtnsXxvC7vk22ZQ5OFt5uX40FCRGWpfZrax9GItAg=";
+    hash = "sha256-G6GakEpnqw3xORXP7mr2YoyAEymozV0CYeof+a1Nh74=";
   };
 
-  postPatch = ''
-    substituteInPlace plugins/common/wayfire/plugins/common/cairo-util.hpp \
-      --replace "<drm_fourcc.h>" "<libdrm/drm_fourcc.h>"
-  '';
+  patches = [
+    (fetchpatch {
+      name = "wayfire_fix_hermiticity";
+      url = "https://github.com/WayfireWM/wayfire/commit/6cf51df330564d97d922cdaa84e0e130311d8337.patch";
+      hash = "sha256-Drs5wuyF4cfzm3Jdv0fv05FeWjqNhHfVzJK7ZLM04v0=";
+    })
+
+    (fetchpatch {
+      name = "wayfire_fix_squeezimize";
+      url = "https://github.com/WayfireWM/wayfire/commit/2bd9c6d175a788ba057add7eb762e8b0ca4ea7cd.patch";
+      hash = "sha256-pG6tnYiff9gj1AM6mNzhmU8JjoevSlMWeY0XREYq38Q=";
+    })
+  ];
 
   nativeBuildInputs = [
     meson
@@ -67,12 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     libevdev
     libinput
     libjpeg
-    libxkbcommon
     libxml2
     vulkan-headers
-    wayland-protocols
     libxcb-wm
-    yyjson
   ];
 
   propagatedBuildInputs = [
@@ -81,6 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     cairo
     pango
+
+    yyjson
+    wayland-protocols
+    libxkbcommon
+    libgbm
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/applications/window-managers/wayfire/pixdecor.nix b/pkgs/applications/window-managers/wayfire/pixdecor.nix
new file mode 100644
index 000000000000..6e9c2ff7e081
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/pixdecor.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayfire,
+  wf-config,
+  libdrm,
+  vulkan-headers,
+  libxcb-wm,
+  gtkmm3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pixdecor";
+  version = "0.1.0-unstable-2026-07-13";
+
+  src = fetchFromGitHub {
+    owner = "soreau";
+    repo = "pixdecor";
+    rev = "76a0e8996b41f0df87f0d9c65c816693f1c3fefc";
+    hash = "sha256-qYDqPOJBgM/byaJXI851NswtqLcMpGmeekEca5hI1hE=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayfire
+    wf-config
+    libdrm
+    libxcb-wm
+    vulkan-headers
+    gtkmm3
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
diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index 0ea3bf7cd866..efe54be464fb 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -11,6 +11,7 @@ lib.makeScope pkgs.newScope (
   in
   {
     wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
+    pixdecor = callPackage ./pixdecor.nix { };
     wcm = callPackage ./wcm.nix { };
     wf-shell = callPackage ./wf-shell.nix { };
   }
diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
index 6c3177fdae96..0c8fe17945b9 100644
--- a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
+++ b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
@@ -18,19 +18,20 @@
   gtkmm3,
   withFiltersPlugin ? true,
   withFocusRequestPlugin ? true,
-  withPixdecorPlugin ? true,
+  # Pixdecor is broken here. Use pixdecor.
+  withPixdecorPlugin ? false,
   withWayfireShadowsPlugin ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfire-plugins-extra";
-  version = "0.10.0";
+  version = "0.11.0-unstable-2026-07-17";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wayfire-plugins-extra";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-C5dgs81R4XuPjIm7sj1Mtu4IMIRBEYU6izg2olymeVI=";
+    rev = "4290ddf13bfadb344d45cb25c47f7825bbdc8a30";
+    hash = "sha256-HhCGB4ZslglB4o+xZ1gUmeUKWTR1VPnYS2Maqi++OaY=";
     fetchSubmodules = true;
   };
 
@@ -71,5 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ wineee ];
     inherit (wayfire.meta) platforms;
+
+    problems = lib.optionalAttrs withPixdecorPlugin {
+      broken.message = "Pixdecor is broken in wayfire-plugins-extra. Use `wayfirePlugins.pixdecor` instead if you want it.";
+    };
   };
 })
diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
index cc9902acc0dc..521f73ea5a41 100644
--- a/pkgs/applications/window-managers/wayfire/wcm.nix
+++ b/pkgs/applications/window-managers/wayfire/wcm.nix
@@ -15,18 +15,19 @@
   libevdev,
   libxml2,
   libxkbcommon,
+  fmt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wcm";
-  version = "0.10.0";
+  version = "0.11.0-unstable-2026-07-28";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wcm";
-    rev = "v${finalAttrs.version}";
+    rev = "14f2e03fc4bfa3a20d10b913461636363e39240c";
     fetchSubmodules = true;
-    hash = "sha256-O4BYwb+GOMZIn3I2B/WMJ5tUZlaegvwBuyNK9l/gxvQ=";
+    hash = "sha256-ShclD93AQDHXwjCDTN8zom1xr3v4oMKLzO2q7B3ZAPg=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wayland-scanner
     wrapGAppsHook3
+    fmt.dev
   ];
 
   buildInputs = [
@@ -46,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevdev
     libxml2
     libxkbcommon
+    fmt
   ];
 
   meta = {
diff --git a/pkgs/applications/window-managers/wayfire/wf-config.nix b/pkgs/applications/window-managers/wayfire/wf-config.nix
index 544f577714c7..de60621b32a1 100644
--- a/pkgs/applications/window-managers/wayfire/wf-config.nix
+++ b/pkgs/applications/window-managers/wayfire/wf-config.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wf-config";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wf-config";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WcGt6yl2LpLnAOVtiCyMyWsoMAUMG1MYhvW/m2DDMX4=";
+    hash = "sha256-hZcmnteB8/DbKjQGY1QLSI32z+OBnp1b8RjJ8pPH1JY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
index 0ad7e8efea7e..5ab88a31f019 100644
--- a/pkgs/applications/window-managers/wayfire/wf-shell.nix
+++ b/pkgs/applications/window-managers/wayfire/wf-shell.nix
@@ -8,15 +8,27 @@
   wayland-scanner,
   wayfire,
   alsa-lib,
-  gtkmm3,
-  gtk-layer-shell,
+  gtkmm4,
+  gtk4-layer-shell,
   pulseaudio,
-  libdbusmenu-gtk3,
+  pipewire,
+  wireplumber,
+  libdbusmenu,
+  libepoxy,
+  linux-pam,
+  vala,
+  gobject-introspection,
+  openssl,
+  inotify-tools,
+  wayland-protocols,
+  ddcutil,
+  libxkbcommon,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wf-shell";
-  version = "0.10.0";
+  version = "0.11.0";
   outputs = [
     "out"
     "man"
@@ -27,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wf-shell";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-PLTeFGecxVwU2LdwnDwiWB1OcbaZjJemMpT0pcCFf/w=";
+    hash = "sha256-1HNjCW0a4qygUW+/On5A19lsigkGDCHyFXEf3jvP22o=";
   };
 
   nativeBuildInputs = [
@@ -35,18 +47,39 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     wayland-scanner
+    libxkbcommon.dev
   ];
 
   buildInputs = [
     wayfire
     alsa-lib
-    gtkmm3
-    gtk-layer-shell
+    gtkmm4
+    gtk4-layer-shell
     pulseaudio
-    libdbusmenu-gtk3
+    libdbusmenu
+    ddcutil
+
+    vala
+    gobject-introspection
+
+    wireplumber
+    libdbusmenu
+    libepoxy
+    linux-pam
+    pipewire.dev
+
+    openssl
+
+    inotify-tools
   ];
 
-  mesonFlags = [ "--sysconfdir /etc" ];
+  patches = [
+    (fetchpatch {
+      name = "wf-shell_fix_meson";
+      url = "https://github.com/WayfireWM/wf-shell/commit/8be3ff5671d51b9ea6455b82aff3b7ffad3ef48e.patch";
+      hash = "sha256-0z5Nc/wylHIQgfbnLSbxL3hHpXp2gjLdiCEes8lHV6U=";
+    })
+  ];
 
   meta = {
     homepage = "https://github.com/WayfireWM/wf-shell";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3735560b0e13..56e9b274c10f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9622,6 +9622,7 @@ with pkgs;
     plugins = with wayfirePlugins; [
       wcm
       wf-shell
+      pixdecor
     ];
   };
 
