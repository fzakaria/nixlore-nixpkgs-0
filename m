From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] xfce4-panel: Move to top-level
Date: Tue, 23 Dec 2025 14:19:02 +0000
Message-ID: <473588.patch.db7a3606d45f@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/db7a3606d45f02816b0f5f39143eafc25d577c6c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/xfce.nix    |   2 +-
 pkgs/by-name/jg/jgmenu/package.nix            |   4 +-
 pkgs/by-name/xf/xfce4-panel/package.nix       | 103 ++++++++++++++++++
 .../xfce/core/xfce4-panel/default.nix         | 103 ------------------
 pkgs/desktops/xfce/default.nix                |   3 +-
 .../xfce4-dockbarx-plugin/default.nix         |   4 +-
 pkgs/top-level/all-packages.nix               |   4 +-
 7 files changed, 110 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-panel/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-panel/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 46e5cf358d13..c40721d7a013 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -160,7 +160,7 @@ in
         xfce.xfwm4-themes
       ]
       ++ lib.optionals (!cfg.noDesktop) [
-        xfce.xfce4-panel
+        xfce4-panel
         xfce.xfdesktop
       ]
       ++ lib.optional cfg.enableScreensaver xfce.xfce4-screensaver
diff --git a/pkgs/by-name/jg/jgmenu/package.nix b/pkgs/by-name/jg/jgmenu/package.nix
index ca8100c20bcf..ce599c2efc51 100644
--- a/pkgs/by-name/jg/jgmenu/package.nix
+++ b/pkgs/by-name/jg/jgmenu/package.nix
@@ -12,7 +12,7 @@
   xorg,
   makeWrapper,
   enableXfcePanelApplet ? false,
-  xfce,
+  xfce4-panel,
   gtk3,
   gitUpdater,
 }:
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals enableXfcePanelApplet [
     gtk3
     libxfce4util
-    xfce.xfce4-panel
+    xfce4-panel
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/xf/xfce4-panel/package.nix b/pkgs/by-name/xf/xfce4-panel/package.nix
new file mode 100644
index 000000000000..1b9a92bd8fc0
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-panel/package.nix
@@ -0,0 +1,103 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  python3,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  cairo,
+  xfce4-exo,
+  garcon,
+  gtk-layer-shell,
+  gtk3,
+  libdbusmenu-gtk3,
+  libwnck,
+  libxfce4ui,
+  libxfce4util,
+  libxfce4windowing,
+  tzdata,
+  wayland,
+  xfconf,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  vala,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-panel";
+  version = "4.20.5";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-panel";
+    tag = "xfce4-panel-${finalAttrs.version}";
+    hash = "sha256-Jftj+EmmsKfK9jk8rj5uMjpteFUHFgOpoEol8JReDNI=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    python3
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+    vala # vala bindings require GObject introspection
+  ];
+
+  buildInputs = [
+    cairo
+    xfce4-exo
+    garcon
+    gtk-layer-shell
+    libdbusmenu-gtk3
+    libxfce4ui
+    libxfce4windowing
+    libwnck
+    tzdata
+    wayland
+    xfconf
+  ];
+
+  propagatedBuildInputs = [
+    gtk3
+    libxfce4util
+  ];
+
+  postPatch = ''
+    patchShebangs xdt-gen-visibility
+
+    substituteInPlace plugins/clock/clock.c \
+       --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+  '';
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-panel-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Panel for the Xfce desktop environment";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-panel";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-panel";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
deleted file mode 100644
index 1b9a92bd8fc0..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  python3,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  cairo,
-  xfce4-exo,
-  garcon,
-  gtk-layer-shell,
-  gtk3,
-  libdbusmenu-gtk3,
-  libwnck,
-  libxfce4ui,
-  libxfce4util,
-  libxfce4windowing,
-  tzdata,
-  wayland,
-  xfconf,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  vala,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-panel";
-  version = "4.20.5";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfce4-panel";
-    tag = "xfce4-panel-${finalAttrs.version}";
-    hash = "sha256-Jftj+EmmsKfK9jk8rj5uMjpteFUHFgOpoEol8JReDNI=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    python3
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    vala # vala bindings require GObject introspection
-  ];
-
-  buildInputs = [
-    cairo
-    xfce4-exo
-    garcon
-    gtk-layer-shell
-    libdbusmenu-gtk3
-    libxfce4ui
-    libxfce4windowing
-    libwnck
-    tzdata
-    wayland
-    xfconf
-  ];
-
-  propagatedBuildInputs = [
-    gtk3
-    libxfce4util
-  ];
-
-  postPatch = ''
-    patchShebangs xdt-gen-visibility
-
-    substituteInPlace plugins/clock/clock.c \
-       --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-  '';
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfce4-panel-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Panel for the Xfce desktop environment";
-    homepage = "https://gitlab.xfce.org/xfce/xfce4-panel";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-panel";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 12989e8332c1..a232610d7bcb 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -33,8 +33,6 @@ makeScopeWithSplicing' {
 
       tumbler = callPackage ./core/tumbler { };
 
-      xfce4-panel = callPackage ./core/xfce4-panel { };
-
       xfce4-session = callPackage ./core/xfce4-session { };
 
       xfce4-settings = callPackage ./core/xfce4-settings { };
@@ -170,5 +168,6 @@ makeScopeWithSplicing' {
   libxfce4util = lib.warnOnInstantiate "‘xfce.libxfce4util’ was moved to top-level. Please use ‘pkgs.libxfce4util’ directly" pkgs.libxfce4util; # Added on 2025-12-23
   libxfce4windowing = lib.warnOnInstantiate "‘xfce.libxfce4windowing’ was moved to top-level. Please use ‘pkgs.libxfce4windowing’ directly" pkgs.libxfce4windowing; # Added on 2025-12-23
   xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
+  xfce4-panel = lib.warnOnInstantiate "‘xfce.xfce4-panel’ was moved to top-level. Please use ‘pkgs.xfce4-panel’ directly" pkgs.xfce4-panel; # Added on 2025-12-23
   xfconf = lib.warnOnInstantiate "‘xfce.xfconf’ was moved to top-level. Please use ‘pkgs.xfconf’ directly" pkgs.xfconf; # Added on 2025-12-23
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
index fd4ece28a56f..cdf9fad0adc6 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
@@ -10,7 +10,7 @@
   pkg-config,
   python3Packages,
   wrapGAppsHook3,
-  xfce,
+  xfce4-panel,
   xfconf,
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     keybinder3
     python3Packages.python
-    xfce.xfce4-panel
+    xfce4-panel
     xfconf
   ]
   ++ pythonPath;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6048d076b74c..3b16a60afbfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12466,9 +12466,7 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  xmonad_log_applet = callPackage ../applications/window-managers/xmonad/log-applet {
-    inherit (xfce) xfce4-panel;
-  };
+  xmonad_log_applet = callPackage ../applications/window-managers/xmonad/log-applet { };
 
   xmonad_log_applet_mate = xmonad_log_applet.override {
     desktopSupport = "mate";
