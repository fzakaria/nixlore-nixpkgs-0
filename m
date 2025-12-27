From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] xfce.xfce4-screenshooter: move to top-level
Date: Sat, 27 Dec 2025 02:31:33 +0000
Message-ID: <474484.patch.299d565a1f04@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/299d565a1f04b6c93b7bda7cf869c63744143070
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-screenshooter/package.nix        | 82 +++++++++++++++++++
 .../xfce4-screenshooter/default.nix           | 82 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 83 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-screenshooter/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix

diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
new file mode 100644
index 000000000000..d539966335bd
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  glib,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wrapGAppsHook3,
+  xfce4-exo,
+  gtk3,
+  gtk-layer-shell,
+  libX11,
+  libXext,
+  libXfixes,
+  libXtst,
+  libxfce4ui,
+  libxfce4util,
+  wayland,
+  wlr-protocols,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-screenshooter";
+  version = "1.11.3";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-screenshooter";
+    tag = "xfce4-screenshooter-${finalAttrs.version}";
+    hash = "sha256-VN9j5Ieg3MZwhS4mE4LMRbQ5AM9F8O2n5lx/V0Qk0Po=";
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
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    xfce4-exo
+    gtk3
+    gtk-layer-shell
+    libX11
+    libXext
+    libXfixes
+    libXtst
+    libxfce4ui
+    libxfce4util
+    wayland
+    wlr-protocols
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-screenshooter-"; };
+
+  meta = {
+    description = "Screenshot utility for the Xfce desktop";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-screenshooter";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-screenshooter";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix b/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix
deleted file mode 100644
index d539966335bd..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  glib,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  wrapGAppsHook3,
-  xfce4-exo,
-  gtk3,
-  gtk-layer-shell,
-  libX11,
-  libXext,
-  libXfixes,
-  libXtst,
-  libxfce4ui,
-  libxfce4util,
-  wayland,
-  wlr-protocols,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-screenshooter";
-  version = "1.11.3";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-screenshooter";
-    tag = "xfce4-screenshooter-${finalAttrs.version}";
-    hash = "sha256-VN9j5Ieg3MZwhS4mE4LMRbQ5AM9F8O2n5lx/V0Qk0Po=";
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
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    xfce4-exo
-    gtk3
-    gtk-layer-shell
-    libX11
-    libXext
-    libXfixes
-    libXtst
-    libxfce4ui
-    libxfce4util
-    wayland
-    wlr-protocols
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-screenshooter-"; };
-
-  meta = {
-    description = "Screenshot utility for the Xfce desktop";
-    homepage = "https://gitlab.xfce.org/apps/xfce4-screenshooter";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-screenshooter";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 12a0b8042528..e02b1b5e6cbc 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -24,8 +24,6 @@ makeScopeWithSplicing' {
 
       xfce4-terminal = callPackage ./applications/xfce4-terminal { };
 
-      xfce4-screenshooter = callPackage ./applications/xfce4-screenshooter { };
-
       xfdashboard = callPackage ./applications/xfdashboard { };
 
       xfce4-volumed-pulse = callPackage ./applications/xfce4-volumed-pulse { };
@@ -86,6 +84,7 @@ makeScopeWithSplicing' {
   xfce4-notifyd = lib.warnOnInstantiate "‘xfce.xfce4-notifyd’ was moved to top-level. Please use ‘pkgs.xfce4-notifyd’ directly" pkgs.xfce4-notifyd; # Added on 2025-12-26
   xfce4-panel-profiles = lib.warnOnInstantiate "‘xfce.xfce4-panel-profiles’ was moved to top-level. Please use ‘pkgs.xfce4-panel-profiles’ directly" pkgs.xfce4-panel-profiles; # Added on 2025-12-26
   xfce4-screensaver = lib.warnOnInstantiate "‘xfce.xfce4-screensaver’ was moved to top-level. Please use ‘pkgs.xfce4-screensaver’ directly" pkgs.xfce4-screensaver; # Added on 2025-12-26
+  xfce4-screenshooter = lib.warnOnInstantiate "‘xfce.xfce4-screenshooter’ was moved to top-level. Please use ‘pkgs.xfce4-screenshooter’ directly" pkgs.xfce4-screenshooter; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
