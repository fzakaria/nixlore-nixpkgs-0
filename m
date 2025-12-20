From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] xfce4-eyes-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:06 +0000
Message-ID: <472595.patch.c1aeb8eb9627@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/c1aeb8eb9627869abb897745d20197de69d26266
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-eyes-plugin/package.nix | 55 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-eyes-plugin/default.nix             | 55 -------------------
 3 files changed, 56 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-eyes-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-eyes-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix b/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix
new file mode 100644
index 000000000000..b5397798feb2
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  libxfce4util,
+  xfce4-panel,
+  libxfce4ui,
+  glib,
+  gtk3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-eyes-plugin";
+  version = "4.7.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-eyes-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-eyes-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-h/m5eMp1q7OqXtsTFetl75hlSmYsFGIYR93/6KpldK0=";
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
+    libxfce4util
+    libxfce4ui
+    xfce4-panel
+    glib
+    gtk3
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-eyes-plugin";
+    rev-prefix = "xfce4-eyes-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-eyes-plugin";
+    description = "Rolling eyes (following mouse pointer) plugin for the Xfce panel";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index e3a689fc72df..0bb9fb0048b9 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -89,8 +89,6 @@ makeScopeWithSplicing' {
 
       #### PANEL PLUGINS
 
-      xfce4-eyes-plugin = callPackage ./panel-plugins/xfce4-eyes-plugin { };
-
       xfce4-fsguard-plugin = callPackage ./panel-plugins/xfce4-fsguard-plugin { };
 
       xfce4-genmon-plugin = callPackage ./panel-plugins/xfce4-genmon-plugin { };
@@ -164,5 +162,6 @@ makeScopeWithSplicing' {
   xfce4-cpugraph-plugin = lib.warnOnInstantiate "‘xfce.xfce4-cpugraph-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-cpugraph-plugin’ directly" pkgs.xfce4-cpugraph-plugin; # Added on 2025-12-19
   xfce4-dockbarx-plugin = lib.warnOnInstantiate "‘xfce.xfce4-dockbarx-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-dockbarx-plugin’ directly" pkgs.xfce4-dockbarx-plugin; # Added on 2025-12-19
   xfce4-docklike-plugin = lib.warnOnInstantiate "‘xfce.xfce4-docklike-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-docklike-plugin’ directly" pkgs.xfce4-docklike-plugin; # Added on 2025-12-19
+  xfce4-eyes-plugin = lib.warnOnInstantiate "‘xfce.xfce4-eyes-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-eyes-plugin’ directly" pkgs.xfce4-eyes-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-eyes-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-eyes-plugin/default.nix
deleted file mode 100644
index b5397798feb2..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-eyes-plugin/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  libxfce4util,
-  xfce4-panel,
-  libxfce4ui,
-  glib,
-  gtk3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-eyes-plugin";
-  version = "4.7.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-eyes-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-eyes-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-h/m5eMp1q7OqXtsTFetl75hlSmYsFGIYR93/6KpldK0=";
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
-    libxfce4util
-    libxfce4ui
-    xfce4-panel
-    glib
-    gtk3
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-eyes-plugin";
-    rev-prefix = "xfce4-eyes-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-eyes-plugin";
-    description = "Rolling eyes (following mouse pointer) plugin for the Xfce panel";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
