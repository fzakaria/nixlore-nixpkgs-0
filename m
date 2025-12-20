From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] xfce4-xkb-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:18 +0000
Message-ID: <472595.patch.fc8cd13011e2@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/fc8cd13011e2f1e10a21171b6cb5b3c037b24d12
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-xkb-plugin/package.nix  | 67 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-xkb-plugin/default.nix              | 67 -------------------
 3 files changed, 68 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix b/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
new file mode 100644
index 000000000000..e10dc5a10631
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  libnotify,
+  librsvg,
+  libwnck,
+  libxklavier,
+  garcon,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-xkb-plugin";
+  version = "0.9.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-xkb-plugin";
+    tag = "xfce4-xkb-plugin-${finalAttrs.version}";
+    hash = "sha256-yLlUKp7X8bylJs7ioQJ36mfqFlsiZXOgFXa0ZP7AG1E=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    garcon
+    glib
+    gtk3
+    libnotify
+    librsvg
+    libxfce4ui
+    libxfce4util
+    libxklavier
+    libwnck
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-xkb-plugin-"; };
+
+  meta = {
+    description = "Allows you to setup and use multiple keyboard layouts";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-xkb-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 5d3c2e23366f..748d96b8069e 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -93,8 +93,6 @@ makeScopeWithSplicing' {
         libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
       };
 
-      xfce4-xkb-plugin = callPackage ./panel-plugins/xfce4-xkb-plugin { };
-
       xfce4-weather-plugin = callPackage ./panel-plugins/xfce4-weather-plugin { };
 
       xfce4-whiskermenu-plugin = callPackage ./panel-plugins/xfce4-whiskermenu-plugin { };
@@ -152,5 +150,6 @@ makeScopeWithSplicing' {
   xfce4-time-out-plugin = lib.warnOnInstantiate "‘xfce.xfce4-time-out-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-time-out-plugin’ directly" pkgs.xfce4-time-out-plugin; # Added on 2025-12-19
   xfce4-timer-plugin = lib.warnOnInstantiate "‘xfce.xfce4-timer-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-timer-plugin’ directly" pkgs.xfce4-timer-plugin; # Added on 2025-12-19
   xfce4-verve-plugin = lib.warnOnInstantiate "‘xfce.xfce4-verve-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-verve-plugin’ directly" pkgs.xfce4-verve-plugin; # Added on 2025-12-19
+  xfce4-xkb-plugin = lib.warnOnInstantiate "‘xfce.xfce4-xkb-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-xkb-plugin’ directly" pkgs.xfce4-xkb-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix
deleted file mode 100644
index e10dc5a10631..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3,
-  libnotify,
-  librsvg,
-  libwnck,
-  libxklavier,
-  garcon,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-xkb-plugin";
-  version = "0.9.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-xkb-plugin";
-    tag = "xfce4-xkb-plugin-${finalAttrs.version}";
-    hash = "sha256-yLlUKp7X8bylJs7ioQJ36mfqFlsiZXOgFXa0ZP7AG1E=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    garcon
-    glib
-    gtk3
-    libnotify
-    librsvg
-    libxfce4ui
-    libxfce4util
-    libxklavier
-    libwnck
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-xkb-plugin-"; };
-
-  meta = {
-    description = "Allows you to setup and use multiple keyboard layouts";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-xkb-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
