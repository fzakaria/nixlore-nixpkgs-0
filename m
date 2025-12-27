From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] xfce.xfce4-settings: move to top-level
Date: Sat, 27 Dec 2025 02:31:17 +0000
Message-ID: <474484.patch.72bd9c6190a4@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/72bd9c6190a4c897a185fc93ed930898dcf8c62f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-settings/package.nix    | 97 +++++++++++++++++++
 .../xfce/core/xfce4-settings/default.nix      | 97 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 98 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-settings/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-settings/default.nix

diff --git a/pkgs/by-name/xf/xfce4-settings/package.nix b/pkgs/by-name/xf/xfce4-settings/package.nix
new file mode 100644
index 000000000000..dbc5078e6499
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-settings/package.nix
@@ -0,0 +1,97 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wayland-scanner,
+  wrapGAppsHook3,
+  xfce4-exo,
+  garcon,
+  gtk3,
+  gtk-layer-shell,
+  glib,
+  libnotify,
+  libX11,
+  libXext,
+  libxfce4ui,
+  libxfce4util,
+  libxklavier,
+  withXrandr ? true,
+  upower,
+  # Disabled by default on upstream and actually causes issues:
+  # https://gitlab.xfce.org/xfce/xfce4-settings/-/issues/222
+  withUpower ? false,
+  wlr-protocols,
+  xfconf,
+  xf86inputlibinput,
+  colord,
+  withColord ? true,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-settings";
+  version = "4.20.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-settings";
+    tag = "xfce4-settings-${finalAttrs.version}";
+    hash = "sha256-hx1ilXPcwWWDwNR/k2b+9vR5aCv9UlPR0d42OE6JxEk=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    xfce4-exo
+    garcon
+    glib
+    gtk3
+    gtk-layer-shell
+    libnotify
+    libX11
+    libXext
+    libxfce4ui
+    libxfce4util
+    libxklavier
+    wlr-protocols
+    xf86inputlibinput
+    xfconf
+  ]
+  ++ lib.optionals withUpower [ upower ]
+  ++ lib.optionals withColord [ colord ];
+
+  configureFlags = [
+    "--enable-maintainer-mode"
+    "--enable-pluggable-dialogs"
+    "--enable-sound-settings"
+    (lib.enableFeature withXrandr "xrandr")
+  ]
+  ++ lib.optionals withUpower [ "--enable-upower-glib" ]
+  ++ lib.optionals withColord [ "--enable-colord" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-settings-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Settings manager for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-settings";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-settings-manager";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
deleted file mode 100644
index dbc5078e6499..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  wayland-scanner,
-  wrapGAppsHook3,
-  xfce4-exo,
-  garcon,
-  gtk3,
-  gtk-layer-shell,
-  glib,
-  libnotify,
-  libX11,
-  libXext,
-  libxfce4ui,
-  libxfce4util,
-  libxklavier,
-  withXrandr ? true,
-  upower,
-  # Disabled by default on upstream and actually causes issues:
-  # https://gitlab.xfce.org/xfce/xfce4-settings/-/issues/222
-  withUpower ? false,
-  wlr-protocols,
-  xfconf,
-  xf86inputlibinput,
-  colord,
-  withColord ? true,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-settings";
-  version = "4.20.2";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfce4-settings";
-    tag = "xfce4-settings-${finalAttrs.version}";
-    hash = "sha256-hx1ilXPcwWWDwNR/k2b+9vR5aCv9UlPR0d42OE6JxEk=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    xfce4-dev-tools
-    wayland-scanner
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    xfce4-exo
-    garcon
-    glib
-    gtk3
-    gtk-layer-shell
-    libnotify
-    libX11
-    libXext
-    libxfce4ui
-    libxfce4util
-    libxklavier
-    wlr-protocols
-    xf86inputlibinput
-    xfconf
-  ]
-  ++ lib.optionals withUpower [ upower ]
-  ++ lib.optionals withColord [ colord ];
-
-  configureFlags = [
-    "--enable-maintainer-mode"
-    "--enable-pluggable-dialogs"
-    "--enable-sound-settings"
-    (lib.enableFeature withXrandr "xrandr")
-  ]
-  ++ lib.optionals withUpower [ "--enable-upower-glib" ]
-  ++ lib.optionals withColord [ "--enable-colord" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfce4-settings-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Settings manager for Xfce";
-    homepage = "https://gitlab.xfce.org/xfce/xfce4-settings";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-settings-manager";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 4f5c719ec06b..65a07bc7d743 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      xfce4-settings = callPackage ./core/xfce4-settings { };
-
       xfce4-power-manager = callPackage ./core/xfce4-power-manager { };
 
       xfdesktop = callPackage ./core/xfdesktop { };
@@ -103,6 +101,7 @@ makeScopeWithSplicing' {
   thunar-volman = lib.warnOnInstantiate "‘xfce.thunar-volman’ was moved to top-level. Please use ‘pkgs.thunar-volman’ directly" pkgs.thunar-volman; # Added on 2025-12-26
   tumbler = lib.warnOnInstantiate "‘xfce.tumbler’ was moved to top-level. Please use ‘pkgs.tumbler’ directly" pkgs.tumbler; # Added on 2025-12-26
   xfce4-session = lib.warnOnInstantiate "‘xfce.xfce4-session’ was moved to top-level. Please use ‘pkgs.xfce4-session’ directly" pkgs.xfce4-session; # Added on 2025-12-26
+  xfce4-settings = lib.warnOnInstantiate "‘xfce.xfce4-settings’ was moved to top-level. Please use ‘pkgs.xfce4-settings’ directly" pkgs.xfce4-settings; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
