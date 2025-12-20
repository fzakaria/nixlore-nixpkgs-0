From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] xfce4-time-out-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:15 +0000
Message-ID: <472595.patch.87806e2874e2@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/87806e2874e295d178ef24e6b26fed9d44950640
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-time-out-plugin/package.nix      | 57 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-time-out-plugin/default.nix         | 57 -------------------
 3 files changed, 58 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix b/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
new file mode 100644
index 000000000000..317edc3bb139
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
@@ -0,0 +1,57 @@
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
+  libX11,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-time-out-plugin";
+  version = "1.2.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-time-out-plugin";
+    tag = "xfce4-time-out-plugin-${finalAttrs.version}";
+    hash = "sha256-hyeqSnynsjAeD67oPjQs0ZeLKreXFMZXmvu38zweqrE=";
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
+    glib
+    gtk3
+    libX11
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-time-out-plugin-"; };
+
+  meta = {
+    description = "Panel plug-in to take periodical breaks from the computer";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-time-out-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 31c43d00559a..4072affeb021 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -93,8 +93,6 @@ makeScopeWithSplicing' {
         libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
       };
 
-      xfce4-time-out-plugin = callPackage ./panel-plugins/xfce4-time-out-plugin { };
-
       xfce4-timer-plugin = callPackage ./panel-plugins/xfce4-timer-plugin { };
 
       xfce4-verve-plugin = callPackage ./panel-plugins/xfce4-verve-plugin { };
@@ -155,5 +153,6 @@ makeScopeWithSplicing' {
   xfce4-netload-plugin = lib.warnOnInstantiate "‘xfce.xfce4-netload-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-netload-plugin’ directly" pkgs.xfce4-netload-plugin; # Added on 2025-12-19
   xfce4-notes-plugin = lib.warnOnInstantiate "‘xfce.xfce4-notes-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-notes-plugin’ directly" pkgs.xfce4-notes-plugin; # Added on 2025-12-19
   xfce4-systemload-plugin = lib.warnOnInstantiate "‘xfce.xfce4-systemload-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-systemload-plugin’ directly" pkgs.xfce4-systemload-plugin; # Added on 2025-12-19
+  xfce4-time-out-plugin = lib.warnOnInstantiate "‘xfce.xfce4-time-out-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-time-out-plugin’ directly" pkgs.xfce4-time-out-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
deleted file mode 100644
index 317edc3bb139..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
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
-  libX11,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-time-out-plugin";
-  version = "1.2.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-time-out-plugin";
-    tag = "xfce4-time-out-plugin-${finalAttrs.version}";
-    hash = "sha256-hyeqSnynsjAeD67oPjQs0ZeLKreXFMZXmvu38zweqrE=";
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
-    glib
-    gtk3
-    libX11
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-time-out-plugin-"; };
-
-  meta = {
-    description = "Panel plug-in to take periodical breaks from the computer";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-time-out-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
