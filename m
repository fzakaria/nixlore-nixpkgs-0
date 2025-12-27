From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] xfce.xfwm4: move to top-level
Date: Sat, 27 Dec 2025 02:31:20 +0000
Message-ID: <474484.patch.d35baae6035d@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/d35baae6035da03a8d82e56935a329b13a0e7e77
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfwm4/package.nix         | 72 +++++++++++++++++++++++
 pkgs/desktops/xfce/core/xfwm4/default.nix | 72 -----------------------
 pkgs/desktops/xfce/default.nix            |  3 +-
 3 files changed, 73 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfwm4/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfwm4/default.nix

diff --git a/pkgs/by-name/xf/xfwm4/package.nix b/pkgs/by-name/xf/xfwm4/package.nix
new file mode 100644
index 000000000000..ed8e2fa7632b
--- /dev/null
+++ b/pkgs/by-name/xf/xfwm4/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  librsvg,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  dbus-glib,
+  libepoxy,
+  gtk3,
+  libXdamage,
+  libstartup_notification,
+  libxfce4ui,
+  libxfce4util,
+  libwnck,
+  libXpresent,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfwm4";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfwm4";
+    tag = "xfwm4-${finalAttrs.version}";
+    hash = "sha256-5UZQrAH0oz+G+7cvXCLDJ4GSXNJcyl4Ap9umb7h0f5Q=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    librsvg # rsvg-convert
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus-glib
+    libepoxy
+    gtk3
+    libXdamage
+    libstartup_notification
+    libxfce4ui
+    libxfce4util
+    libwnck
+    libXpresent
+    xfconf
+  ];
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfwm4-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Window manager for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/xfwm4";
+    mainProgram = "xfwm4";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfwm4/default.nix b/pkgs/desktops/xfce/core/xfwm4/default.nix
deleted file mode 100644
index ed8e2fa7632b..000000000000
--- a/pkgs/desktops/xfce/core/xfwm4/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  librsvg,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  dbus-glib,
-  libepoxy,
-  gtk3,
-  libXdamage,
-  libstartup_notification,
-  libxfce4ui,
-  libxfce4util,
-  libwnck,
-  libXpresent,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfwm4";
-  version = "4.20.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfwm4";
-    tag = "xfwm4-${finalAttrs.version}";
-    hash = "sha256-5UZQrAH0oz+G+7cvXCLDJ4GSXNJcyl4Ap9umb7h0f5Q=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    librsvg # rsvg-convert
-    pkg-config
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dbus-glib
-    libepoxy
-    gtk3
-    libXdamage
-    libstartup_notification
-    libxfce4ui
-    libxfce4util
-    libwnck
-    libXpresent
-    xfconf
-  ];
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfwm4-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Window manager for Xfce";
-    homepage = "https://gitlab.xfce.org/xfce/xfwm4";
-    mainProgram = "xfwm4";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 42755bc7b8fe..81bd74bad312 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      xfwm4 = callPackage ./core/xfwm4 { };
-
       xfce4-appfinder = callPackage ./core/xfce4-appfinder { };
 
       #### APPLICATIONS
@@ -100,6 +98,7 @@ makeScopeWithSplicing' {
   xfce4-settings = lib.warnOnInstantiate "‘xfce.xfce4-settings’ was moved to top-level. Please use ‘pkgs.xfce4-settings’ directly" pkgs.xfce4-settings; # Added on 2025-12-26
   xfce4-power-manager = lib.warnOnInstantiate "‘xfce.xfce4-power-manager’ was moved to top-level. Please use ‘pkgs.xfce4-power-manager’ directly" pkgs.xfce4-power-manager; # Added on 2025-12-26
   xfdesktop = lib.warnOnInstantiate "‘xfce.xfdesktop’ was moved to top-level. Please use ‘pkgs.xfdesktop’ directly" pkgs.xfdesktop; # Added on 2025-12-26
+  xfwm4 = lib.warnOnInstantiate "‘xfce.xfwm4’ was moved to top-level. Please use ‘pkgs.xfwm4’ directly" pkgs.xfwm4; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
