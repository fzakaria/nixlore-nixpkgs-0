From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] xfce4-pulseaudio-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:22 +0000
Message-ID: <472595.patch.cf8506348249@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/cf85063482499df1ce6aabef60484b60eea1ff61
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-pulseaudio-plugin/package.nix    | 68 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-pulseaudio-plugin/default.nix       | 68 -------------------
 3 files changed, 69 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix b/pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix
new file mode 100644
index 000000000000..36bcd05f03f3
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  xfce4-exo,
+  gtk3,
+  libcanberra,
+  libpulseaudio,
+  libnotify,
+  libxfce4ui,
+  libxfce4util,
+  libxfce4windowing,
+  meson,
+  ninja,
+  pkg-config,
+  xfce4-panel,
+  xfconf,
+  keybinder3,
+  glib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-pulseaudio-plugin";
+  version = "0.5.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-pulseaudio-plugin";
+    tag = "xfce4-pulseaudio-plugin-${finalAttrs.version}";
+    hash = "sha256-068+lp1X2W201zWN15dklsfEy4Hdy3aOEqC/ic5fMNs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    xfce4-exo
+    glib
+    gtk3
+    keybinder3
+    libcanberra
+    libnotify
+    libpulseaudio
+    libxfce4ui
+    libxfce4util
+    libxfce4windowing
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-pulseaudio-plugin-"; };
+
+  meta = {
+    description = "Adjust the audio volume of the PulseAudio sound system";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-pulseaudio-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 1e0920bf5aef..865b450b02bd 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -93,8 +93,6 @@ makeScopeWithSplicing' {
         libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
       };
 
-      xfce4-pulseaudio-plugin = callPackage ./panel-plugins/xfce4-pulseaudio-plugin { };
-
     }
     // lib.optionalAttrs config.allowAliases {
       #### ALIASES
@@ -148,5 +146,6 @@ makeScopeWithSplicing' {
   xfce4-weather-plugin = lib.warnOnInstantiate "‘xfce.xfce4-weather-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-weather-plugin’ directly" pkgs.xfce4-weather-plugin; # Added on 2025-12-19
   xfce4-whiskermenu-plugin = lib.warnOnInstantiate "‘xfce.xfce4-whiskermenu-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-whiskermenu-plugin’ directly" pkgs.xfce4-whiskermenu-plugin; # Added on 2025-12-19
   xfce4-windowck-plugin = lib.warnOnInstantiate "‘xfce.xfce4-windowck-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-windowck-plugin’ directly" pkgs.xfce4-windowck-plugin; # Added on 2025-12-19
+  xfce4-pulseaudio-plugin = lib.warnOnInstantiate "‘xfce.xfce4-pulseaudio-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-pulseaudio-plugin’ directly" pkgs.xfce4-pulseaudio-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
deleted file mode 100644
index 36bcd05f03f3..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  xfce4-exo,
-  gtk3,
-  libcanberra,
-  libpulseaudio,
-  libnotify,
-  libxfce4ui,
-  libxfce4util,
-  libxfce4windowing,
-  meson,
-  ninja,
-  pkg-config,
-  xfce4-panel,
-  xfconf,
-  keybinder3,
-  glib,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-pulseaudio-plugin";
-  version = "0.5.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-pulseaudio-plugin";
-    tag = "xfce4-pulseaudio-plugin-${finalAttrs.version}";
-    hash = "sha256-068+lp1X2W201zWN15dklsfEy4Hdy3aOEqC/ic5fMNs=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    xfce4-exo
-    glib
-    gtk3
-    keybinder3
-    libcanberra
-    libnotify
-    libpulseaudio
-    libxfce4ui
-    libxfce4util
-    libxfce4windowing
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-pulseaudio-plugin-"; };
-
-  meta = {
-    description = "Adjust the audio volume of the PulseAudio sound system";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-pulseaudio-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
