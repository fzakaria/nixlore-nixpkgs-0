From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] xfce4-clipman-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:02 +0000
Message-ID: <472595.patch.a65e0a67ba54@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/a65e0a67ba54064a9d5f1e2f8e60641271241859
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-clipman-plugin/package.nix       | 75 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-clipman-plugin/default.nix          | 75 -------------------
 3 files changed, 76 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
new file mode 100644
index 000000000000..91228bf7e6ba
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libX11,
+  libXtst,
+  libxfce4ui,
+  libxfce4util,
+  qrencode,
+  xfce4-panel,
+  xfconf,
+  wayland,
+  wlr-protocols,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-clipman-plugin";
+  version = "1.7.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-clipman-plugin";
+    tag = "xfce4-clipman-plugin-${finalAttrs.version}";
+    hash = "sha256-w9axHJJnTQrkN9s3RQyvkOcK0FOqsvWpoJ+UCDntnZk=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libX11
+    libXtst
+    libxfce4ui
+    libxfce4util
+    qrencode
+    xfce4-panel
+    xfconf
+    wayland
+    wlr-protocols
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-clipman-plugin-"; };
+
+  meta = {
+    description = "Clipboard manager for Xfce panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-clipman-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 4eb7fd4a016e..fbdb0572cc93 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -89,8 +89,6 @@ makeScopeWithSplicing' {
 
       #### PANEL PLUGINS
 
-      xfce4-clipman-plugin = callPackage ./panel-plugins/xfce4-clipman-plugin { };
-
       xfce4-cpufreq-plugin = callPackage ./panel-plugins/xfce4-cpufreq-plugin { };
 
       xfce4-cpugraph-plugin = callPackage ./panel-plugins/xfce4-cpugraph-plugin { };
@@ -169,4 +167,5 @@ makeScopeWithSplicing' {
 
   xfce4-alsa-plugin = lib.warnOnInstantiate "‘xfce.xfce4-alsa-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-alsa-plugin’ directly" pkgs.xfce4-alsa-plugin; # Added on 2025-12-19
   xfce4-battery-plugin = lib.warnOnInstantiate "‘xfce.xfce4-battery-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-battery-plugin’ directly" pkgs.xfce4-battery-plugin; # Added on 2025-12-19
+  xfce4-clipman-plugin = lib.warnOnInstantiate "‘xfce.xfce4-clipman-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-clipman-plugin’ directly" pkgs.xfce4-clipman-plugin; # Added on 2025-12-19
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
deleted file mode 100644
index 91228bf7e6ba..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libX11,
-  libXtst,
-  libxfce4ui,
-  libxfce4util,
-  qrencode,
-  xfce4-panel,
-  xfconf,
-  wayland,
-  wlr-protocols,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-clipman-plugin";
-  version = "1.7.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-clipman-plugin";
-    tag = "xfce4-clipman-plugin-${finalAttrs.version}";
-    hash = "sha256-w9axHJJnTQrkN9s3RQyvkOcK0FOqsvWpoJ+UCDntnZk=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libX11
-    libXtst
-    libxfce4ui
-    libxfce4util
-    qrencode
-    xfce4-panel
-    xfconf
-    wayland
-    wlr-protocols
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-clipman-plugin-"; };
-
-  meta = {
-    description = "Clipboard manager for Xfce panel";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-clipman-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
