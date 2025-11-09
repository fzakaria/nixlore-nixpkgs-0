From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] wayfirePlugins.wayfire-plugins-extra: 0.9.0 -> 0.10.0
Date: Sun, 09 Nov 2025 13:42:25 +0000
Message-ID: <460056.patch.a6318ced8e85@nixpkgs.nixlore.dev>
In-Reply-To: <460056@nixpkgs.nixlore.dev>
References: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056/commits/a6318ced8e859f814cfe67c0bbe3fc57fb358364
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build all plugins in the subprojects by default.
These can be excluded by passing the respective `with*Plugin` attribute.

Remove `wayfirePlugins.focus-request` and
`wayfirePlugins.wayfire-shadows` as they are now included with
`wayfirePlugins.wayfire-plugins-extra`.
---
 .../window-managers/wayfire/focus-request.nix | 59 -------------------
 .../window-managers/wayfire/plugins.nix       |  4 +-
 .../wayfire/wayfire-plugins-extra.nix         | 25 +++++---
 .../wayfire/wayfire-shadows.nix               | 54 -----------------
 4 files changed, 19 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/wayfire/focus-request.nix
 delete mode 100644 pkgs/applications/window-managers/wayfire/wayfire-shadows.nix

diff --git a/pkgs/applications/window-managers/wayfire/focus-request.nix b/pkgs/applications/window-managers/wayfire/focus-request.nix
deleted file mode 100644
index 2b7bd6fad686..000000000000
--- a/pkgs/applications/window-managers/wayfire/focus-request.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  wayfire,
-  wf-config,
-  wayland,
-  pango,
-  libinput,
-  libxkbcommon,
-  librsvg,
-  libGL,
-  xcbutilwm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "focus-request";
-  version = "0.8.0.2";
-
-  src = fetchFromGitLab {
-    owner = "wayfireplugins";
-    repo = "focus-request";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-kUYvLC28IPrvnMT/wKFRlOVkc2ohF3k0T/Qrm/zVkpE=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    wayfire
-    wf-config
-    wayland
-    pango
-    libinput
-    libxkbcommon
-    librsvg
-    libGL
-    xcbutilwm
-  ];
-
-  env = {
-    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
-  };
-
-  meta = {
-    homepage = "https://gitlab.com/wayfireplugins/focus-request";
-    description = "Wayfire plugin provides a mechanism to grant focus to views that make a focus self-request";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wineee ];
-    inherit (wayfire.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index d456058c245c..e2c81e41505d 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -10,9 +10,7 @@ lib.makeScope pkgs.newScope (
     inherit (self) callPackage;
   in
   {
-    focus-request = callPackage ./focus-request.nix { };
     wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
-    wayfire-shadows = callPackage ./wayfire-shadows.nix { };
     wcm = callPackage ./wcm.nix { };
     wf-shell = callPackage ./wf-shell.nix { };
     windecor = callPackage ./windecor.nix { };
@@ -21,4 +19,6 @@ lib.makeScope pkgs.newScope (
 )
 // lib.optionalAttrs config.allowAliases {
   firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
+  focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra";
+  wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra";
 }
diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
index 8a5801ec2237..2a96830ffef7 100644
--- a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
+++ b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
@@ -8,23 +8,30 @@
   wayfire,
   wayland-scanner,
   wf-config,
+  boost,
+  libdrm,
   libevdev,
   libinput,
   libxkbcommon,
-  nlohmann_json,
+  vulkan-headers,
   xcbutilwm,
   gtkmm3,
+  withFiltersPlugin ? true,
+  withFocusRequestPlugin ? true,
+  withPixdecorPlugin ? true,
+  withWayfireShadowsPlugin ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfire-plugins-extra";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wayfire-plugins-extra";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TukDomxqfrM45+C7azfO8jVaqk3E5irdphH8U5IYItg=";
+    hash = "sha256-C5dgs81R4XuPjIm7sj1Mtu4IMIRBEYU6izg2olymeVI=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
@@ -37,19 +44,21 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     wayfire
     wf-config
+    boost
+    libdrm
     libevdev
     libinput
     libxkbcommon
-    nlohmann_json
+    vulkan-headers
     xcbutilwm
     gtkmm3
   ];
 
   mesonFlags = [
-    # plugins in submodule, packaged individually
-    (lib.mesonBool "enable_windecor" false)
-    (lib.mesonBool "enable_wayfire_shadows" false)
-    (lib.mesonBool "enable_focus_request" false)
+    (lib.mesonBool "enable_filters" withFiltersPlugin)
+    (lib.mesonBool "enable_focus_request" withFocusRequestPlugin)
+    (lib.mesonBool "enable_pixdecor" withPixdecorPlugin)
+    (lib.mesonBool "enable_wayfire_shadows" withWayfireShadowsPlugin)
   ];
 
   env = {
diff --git a/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix b/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix
deleted file mode 100644
index 9aef4a60e18f..000000000000
--- a/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  meson,
-  ninja,
-  pkg-config,
-  wayfire,
-  libxkbcommon,
-  libGL,
-  libinput,
-  xcbutilwm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wayfire-shadows";
-  version = "0-unstable-2025-03-04";
-
-  src = fetchFromGitHub {
-    owner = "timgott";
-    repo = "wayfire-shadows";
-    rev = "8257a4f04670d8baf29e2d9cee0d78f978f0233f";
-    hash = "sha256-cRayvjbolVxWtr1PbLSjxtIpZogTJaoAMxPOcZ+zBT8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    wayfire
-    libxkbcommon
-    libGL
-    libinput
-    xcbutilwm
-  ];
-
-  env = {
-    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/timgott/wayfire-shadows";
-    description = "Wayfire plugin that adds window shadows";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wineee ];
-    inherit (wayfire.meta) platforms;
-  };
-})
