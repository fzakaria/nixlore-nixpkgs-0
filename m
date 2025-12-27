From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] xfce.xfce4-screensaver: move to top-level
Date: Sat, 27 Dec 2025 02:31:32 +0000
Message-ID: <474484.patch.b0e90ef6069d@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/b0e90ef6069d02b884b01b2f82f52307770c04ea
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-screensaver/package.nix | 96 +++++++++++++++++++
 .../xfce4-screensaver/default.nix             | 96 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 97 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-screensaver/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix

diff --git a/pkgs/by-name/xf/xfce4-screensaver/package.nix b/pkgs/by-name/xf/xfce4-screensaver/package.nix
new file mode 100644
index 000000000000..fb60ab05a706
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-screensaver/package.nix
@@ -0,0 +1,96 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  docbook_xml_dtd_412,
+  docbook-xsl-ns,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  xmlto,
+  dbus-glib,
+  garcon,
+  glib,
+  gtk3,
+  libX11,
+  libXScrnSaver,
+  libXrandr,
+  libwnck,
+  libxfce4ui,
+  libxfce4util,
+  libxklavier,
+  pam,
+  python3,
+  systemd,
+  xfconf,
+  xfdesktop,
+  gitUpdater,
+}:
+
+let
+  # For xfce4-screensaver-configure
+  pythonEnv = python3.withPackages (pp: [ pp.pygobject3 ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-screensaver";
+  version = "4.20.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-screensaver";
+    tag = "xfce4-screensaver-${finalAttrs.version}";
+    hash = "sha256-FdO6fZTKBPjncjBBe2rK5DSfVLHTRFpo9NtgZ5nFgRU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    docbook_xml_dtd_412
+    docbook-xsl-ns
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+    xmlto
+  ];
+
+  buildInputs = [
+    dbus-glib
+    garcon
+    glib
+    gtk3
+    libX11
+    libXScrnSaver
+    libXrandr
+    libwnck
+    libxfce4ui
+    libxfce4util
+    libxklavier
+    pam
+    pythonEnv
+    systemd
+    xfconf
+  ];
+
+  preFixup = ''
+    # For default wallpaper.
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${xfdesktop}/share")
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-screensaver-"; };
+
+  meta = {
+    homepage = "https://gitlab.xfce.org/apps/xfce4-screensaver";
+    description = "Screensaver for Xfce";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-screensaver";
+    maintainers = with lib.maintainers; [ symphorien ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
deleted file mode 100644
index fb60ab05a706..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  docbook_xml_dtd_412,
-  docbook-xsl-ns,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  xmlto,
-  dbus-glib,
-  garcon,
-  glib,
-  gtk3,
-  libX11,
-  libXScrnSaver,
-  libXrandr,
-  libwnck,
-  libxfce4ui,
-  libxfce4util,
-  libxklavier,
-  pam,
-  python3,
-  systemd,
-  xfconf,
-  xfdesktop,
-  gitUpdater,
-}:
-
-let
-  # For xfce4-screensaver-configure
-  pythonEnv = python3.withPackages (pp: [ pp.pygobject3 ]);
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-screensaver";
-  version = "4.20.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-screensaver";
-    tag = "xfce4-screensaver-${finalAttrs.version}";
-    hash = "sha256-FdO6fZTKBPjncjBBe2rK5DSfVLHTRFpo9NtgZ5nFgRU=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    docbook_xml_dtd_412
-    docbook-xsl-ns
-    gettext
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-    xmlto
-  ];
-
-  buildInputs = [
-    dbus-glib
-    garcon
-    glib
-    gtk3
-    libX11
-    libXScrnSaver
-    libXrandr
-    libwnck
-    libxfce4ui
-    libxfce4util
-    libxklavier
-    pam
-    pythonEnv
-    systemd
-    xfconf
-  ];
-
-  preFixup = ''
-    # For default wallpaper.
-    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${xfdesktop}/share")
-  '';
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-screensaver-"; };
-
-  meta = {
-    homepage = "https://gitlab.xfce.org/apps/xfce4-screensaver";
-    description = "Screensaver for Xfce";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-screensaver";
-    maintainers = with lib.maintainers; [ symphorien ];
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 8078d962a8df..12a0b8042528 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -24,8 +24,6 @@ makeScopeWithSplicing' {
 
       xfce4-terminal = callPackage ./applications/xfce4-terminal { };
 
-      xfce4-screensaver = callPackage ./applications/xfce4-screensaver { };
-
       xfce4-screenshooter = callPackage ./applications/xfce4-screenshooter { };
 
       xfdashboard = callPackage ./applications/xfdashboard { };
@@ -87,6 +85,7 @@ makeScopeWithSplicing' {
   xfce4-dict = lib.warnOnInstantiate "‘xfce.xfce4-dict’ was moved to top-level. Please use ‘pkgs.xfce4-dict’ directly" pkgs.xfce4-dict; # Added on 2025-12-26
   xfce4-notifyd = lib.warnOnInstantiate "‘xfce.xfce4-notifyd’ was moved to top-level. Please use ‘pkgs.xfce4-notifyd’ directly" pkgs.xfce4-notifyd; # Added on 2025-12-26
   xfce4-panel-profiles = lib.warnOnInstantiate "‘xfce.xfce4-panel-profiles’ was moved to top-level. Please use ‘pkgs.xfce4-panel-profiles’ directly" pkgs.xfce4-panel-profiles; # Added on 2025-12-26
+  xfce4-screensaver = lib.warnOnInstantiate "‘xfce.xfce4-screensaver’ was moved to top-level. Please use ‘pkgs.xfce4-screensaver’ directly" pkgs.xfce4-screensaver; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
