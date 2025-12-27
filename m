From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] xfce.xfce4-notifyd: move to top-level
Date: Sat, 27 Dec 2025 02:31:30 +0000
Message-ID: <474484.patch.ce9f5d50fdbf@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/ce9f5d50fdbfa0a5a7cfc3103a208d59d37331c2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-notifyd/package.nix     | 77 +++++++++++++++++++
 .../applications/xfce4-notifyd/default.nix    | 77 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 78 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-notifyd/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix

diff --git a/pkgs/by-name/xf/xfce4-notifyd/package.nix b/pkgs/by-name/xf/xfce4-notifyd/package.nix
new file mode 100644
index 000000000000..d046c546c25d
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-notifyd/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  dbus,
+  glib,
+  gtk3,
+  gtk-layer-shell,
+  libcanberra-gtk3,
+  libnotify,
+  libX11,
+  libxfce4ui,
+  libxfce4util,
+  sqlite,
+  systemd,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-notifyd";
+  version = "0.9.7";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-notifyd";
+    tag = "xfce4-notifyd-${finalAttrs.version}";
+    hash = "sha256-pgdoy3mZOGMOBwK/cYEl8fre4fZo2lfyWzZnrSYlQ64=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    glib # glib-genmarshal
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus
+    gtk3
+    gtk-layer-shell
+    glib
+    libcanberra-gtk3
+    libnotify
+    libX11
+    libxfce4ui
+    libxfce4util
+    sqlite
+    systemd
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-notifyd-";
+  };
+
+  meta = {
+    description = "Simple notification daemon for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-notifyd";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-notifyd-config";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix b/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
deleted file mode 100644
index d046c546c25d..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  dbus,
-  glib,
-  gtk3,
-  gtk-layer-shell,
-  libcanberra-gtk3,
-  libnotify,
-  libX11,
-  libxfce4ui,
-  libxfce4util,
-  sqlite,
-  systemd,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-notifyd";
-  version = "0.9.7";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-notifyd";
-    tag = "xfce4-notifyd-${finalAttrs.version}";
-    hash = "sha256-pgdoy3mZOGMOBwK/cYEl8fre4fZo2lfyWzZnrSYlQ64=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    glib # glib-genmarshal
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dbus
-    gtk3
-    gtk-layer-shell
-    glib
-    libcanberra-gtk3
-    libnotify
-    libX11
-    libxfce4ui
-    libxfce4util
-    sqlite
-    systemd
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfce4-notifyd-";
-  };
-
-  meta = {
-    description = "Simple notification daemon for Xfce";
-    homepage = "https://gitlab.xfce.org/apps/xfce4-notifyd";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-notifyd-config";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index f49632f37d30..f5f06f285754 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -32,8 +32,6 @@ makeScopeWithSplicing' {
 
       xfce4-volumed-pulse = callPackage ./applications/xfce4-volumed-pulse { };
 
-      xfce4-notifyd = callPackage ./applications/xfce4-notifyd { };
-
       xfce4-panel-profiles = callPackage ./applications/xfce4-panel-profiles { };
 
       #### ART
@@ -89,6 +87,7 @@ makeScopeWithSplicing' {
   ristretto = lib.warnOnInstantiate "‘xfce.ristretto’ was moved to top-level. Please use ‘pkgs.ristretto’ directly" pkgs.ristretto; # Added on 2025-12-26
   xfburn = lib.warnOnInstantiate "‘xfce.xfburn’ was moved to top-level. Please use ‘pkgs.xfburn’ directly" pkgs.xfburn; # Added on 2025-12-26
   xfce4-dict = lib.warnOnInstantiate "‘xfce.xfce4-dict’ was moved to top-level. Please use ‘pkgs.xfce4-dict’ directly" pkgs.xfce4-dict; # Added on 2025-12-26
+  xfce4-notifyd = lib.warnOnInstantiate "‘xfce.xfce4-notifyd’ was moved to top-level. Please use ‘pkgs.xfce4-notifyd’ directly" pkgs.xfce4-notifyd; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
