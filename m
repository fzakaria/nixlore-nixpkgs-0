From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] xfce.xfce4-taskmanager: move to top-level
Date: Sat, 27 Dec 2025 02:31:34 +0000
Message-ID: <474484.patch.4118fc3e2b89@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/4118fc3e2b89987703916e043d2a16204af98811
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-taskmanager/package.nix | 65 +++++++++++++++++++
 .../xfce4-taskmanager/default.nix             | 65 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 66 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-taskmanager/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix

diff --git a/pkgs/by-name/xf/xfce4-taskmanager/package.nix b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
new file mode 100644
index 000000000000..f6e5273c7282
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfconf,
+  libwnck,
+  libX11,
+  libXmu,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-taskmanager";
+  version = "1.6.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-taskmanager";
+    tag = "xfce4-taskmanager-${finalAttrs.version}";
+    hash = "sha256-HQsZ7SmOX8Z5yuQUe+AvQFx+HVWNRRHEO7dE5DnfT/8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfconf
+    libwnck
+    libX11
+    libXmu
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-taskmanager-"; };
+
+  meta = {
+    description = "Easy to use task manager for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-taskmanager";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-taskmanager";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix b/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix
deleted file mode 100644
index f6e5273c7282..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  xfconf,
-  libwnck,
-  libX11,
-  libXmu,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-taskmanager";
-  version = "1.6.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-taskmanager";
-    tag = "xfce4-taskmanager-${finalAttrs.version}";
-    hash = "sha256-HQsZ7SmOX8Z5yuQUe+AvQFx+HVWNRRHEO7dE5DnfT/8=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libxfce4ui
-    libxfce4util
-    xfconf
-    libwnck
-    libX11
-    libXmu
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-taskmanager-"; };
-
-  meta = {
-    description = "Easy to use task manager for Xfce";
-    homepage = "https://gitlab.xfce.org/apps/xfce4-taskmanager";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-taskmanager";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index e02b1b5e6cbc..f70987dca4f7 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -20,8 +20,6 @@ makeScopeWithSplicing' {
 
       xfmpc = callPackage ./applications/xfmpc { };
 
-      xfce4-taskmanager = callPackage ./applications/xfce4-taskmanager { };
-
       xfce4-terminal = callPackage ./applications/xfce4-terminal { };
 
       xfdashboard = callPackage ./applications/xfdashboard { };
@@ -85,6 +83,7 @@ makeScopeWithSplicing' {
   xfce4-panel-profiles = lib.warnOnInstantiate "‘xfce.xfce4-panel-profiles’ was moved to top-level. Please use ‘pkgs.xfce4-panel-profiles’ directly" pkgs.xfce4-panel-profiles; # Added on 2025-12-26
   xfce4-screensaver = lib.warnOnInstantiate "‘xfce.xfce4-screensaver’ was moved to top-level. Please use ‘pkgs.xfce4-screensaver’ directly" pkgs.xfce4-screensaver; # Added on 2025-12-26
   xfce4-screenshooter = lib.warnOnInstantiate "‘xfce.xfce4-screenshooter’ was moved to top-level. Please use ‘pkgs.xfce4-screenshooter’ directly" pkgs.xfce4-screenshooter; # Added on 2025-12-26
+  xfce4-taskmanager = lib.warnOnInstantiate "‘xfce.xfce4-taskmanager’ was moved to top-level. Please use ‘pkgs.xfce4-taskmanager’ directly" pkgs.xfce4-taskmanager; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
