From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] xfce4-mailwatch-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:10 +0000
Message-ID: <472595.patch.465ba668f811@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/465ba668f811a0f7a19edd6c5ee44fc37990b86e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-mailwatch-plugin/package.nix     | 61 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-mailwatch-plugin/default.nix        | 61 -------------------
 3 files changed, 62 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
new file mode 100644
index 000000000000..9d7419d6df74
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  xfce4-panel,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-exo,
+  glib,
+  gtk3,
+  gnutls,
+  libgcrypt,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-mailwatch-plugin";
+  version = "1.4.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-mailwatch-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mailwatch-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-XCEQJdsQlmY/prjMQSE0ZKbXHyTnYyZJnYV/+B6jhh8=";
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
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    xfce4-exo
+    glib
+    gtk3
+    gnutls
+    libgcrypt
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
+    rev-prefix = "xfce4-mailwatch-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
+    description = "Mail watcher plugin for Xfce panel";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 1d8e295718dd..44436e144077 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -93,8 +93,6 @@ makeScopeWithSplicing' {
 
       xfce4-notes-plugin = callPackage ./panel-plugins/xfce4-notes-plugin { };
 
-      xfce4-mailwatch-plugin = callPackage ./panel-plugins/xfce4-mailwatch-plugin { };
-
       xfce4-mpc-plugin = callPackage ./panel-plugins/xfce4-mpc-plugin { };
 
       xfce4-sensors-plugin = callPackage ./panel-plugins/xfce4-sensors-plugin {
@@ -160,5 +158,6 @@ makeScopeWithSplicing' {
   xfce4-fsguard-plugin = lib.warnOnInstantiate "‘xfce.xfce4-fsguard-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-fsguard-plugin’ directly" pkgs.xfce4-fsguard-plugin; # Added on 2025-12-19
   xfce4-genmon-plugin = lib.warnOnInstantiate "‘xfce.xfce4-genmon-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-genmon-plugin’ directly" pkgs.xfce4-genmon-plugin; # Added on 2025-12-19
   xfce4-i3-workspaces-plugin = lib.warnOnInstantiate "‘xfce.xfce4-i3-workspaces-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-i3-workspaces-plugin’ directly" pkgs.xfce4-i3-workspaces-plugin; # Added on 2025-12-19
+  xfce4-mailwatch-plugin = lib.warnOnInstantiate "‘xfce.xfce4-mailwatch-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-mailwatch-plugin’ directly" pkgs.xfce4-mailwatch-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
deleted file mode 100644
index 9d7419d6df74..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  xfce4-panel,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-exo,
-  glib,
-  gtk3,
-  gnutls,
-  libgcrypt,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-mailwatch-plugin";
-  version = "1.4.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-mailwatch-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mailwatch-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XCEQJdsQlmY/prjMQSE0ZKbXHyTnYyZJnYV/+B6jhh8=";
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
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    xfce4-exo
-    glib
-    gtk3
-    gnutls
-    libgcrypt
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
-    rev-prefix = "xfce4-mailwatch-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
-    description = "Mail watcher plugin for Xfce panel";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
