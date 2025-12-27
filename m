From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/40] xfce.xfmpc: move to top-level
Date: Sat, 27 Dec 2025 02:31:38 +0000
Message-ID: <474484.patch.10cb1f1e7a85@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/10cb1f1e7a859f55116ab0c1c37cb152bb9dc52f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfmpc/package.nix             | 67 +++++++++++++++++++
 .../xfce/applications/xfmpc/default.nix       | 67 -------------------
 pkgs/desktops/xfce/default.nix                |  5 +-
 3 files changed, 68 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfmpc/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfmpc/default.nix

diff --git a/pkgs/by-name/xf/xfmpc/package.nix b/pkgs/by-name/xf/xfmpc/package.nix
new file mode 100644
index 000000000000..aba98e9c99b1
--- /dev/null
+++ b/pkgs/by-name/xf/xfmpc/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  wrapGAppsHook3,
+  libxfce4util,
+  libxfce4ui,
+  gtk3,
+  glib,
+  libmpd,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfmpc";
+  version = "0.4.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfmpc";
+    tag = "xfmpc-${finalAttrs.version}";
+    hash = "sha256-fYK8JbWFnkzFpgfmSHa6usnlke4G7pxmdSm7kEQsL5M=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+    # Needed both here and in buildInputs for cross compilation to work
+    # as they failed to find native vapigen and thus not building the
+    # *.vapi files (this should be fixed when these libraries are built
+    # with meson).
+    libxfce4ui
+    libxfce4util
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    libxfce4ui
+    libxfce4util
+    libmpd
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfmpc-"; };
+
+  meta = {
+    description = "MPD client written in GTK";
+    homepage = "https://docs.xfce.org/apps/xfmpc/start";
+    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/xfmpc-${finalAttrs.version}/NEWS";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    teams = [ lib.teams.xfce ];
+    mainProgram = "xfmpc";
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
deleted file mode 100644
index aba98e9c99b1..000000000000
--- a/pkgs/desktops/xfce/applications/xfmpc/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  wrapGAppsHook3,
-  libxfce4util,
-  libxfce4ui,
-  gtk3,
-  glib,
-  libmpd,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfmpc";
-  version = "0.4.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfmpc";
-    tag = "xfmpc-${finalAttrs.version}";
-    hash = "sha256-fYK8JbWFnkzFpgfmSHa6usnlke4G7pxmdSm7kEQsL5M=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-    # Needed both here and in buildInputs for cross compilation to work
-    # as they failed to find native vapigen and thus not building the
-    # *.vapi files (this should be fixed when these libraries are built
-    # with meson).
-    libxfce4ui
-    libxfce4util
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-    libxfce4ui
-    libxfce4util
-    libmpd
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfmpc-"; };
-
-  meta = {
-    description = "MPD client written in GTK";
-    homepage = "https://docs.xfce.org/apps/xfmpc/start";
-    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/xfmpc-${finalAttrs.version}/NEWS";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ doronbehar ];
-    teams = [ lib.teams.xfce ];
-    mainProgram = "xfmpc";
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 85c823d3084f..13e71941ad0d 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -16,10 +16,6 @@ makeScopeWithSplicing' {
     in
     {
 
-      #### APPLICATIONS
-
-      xfmpc = callPackage ./applications/xfmpc { };
-
       #### ART
 
       xfce4-icon-theme = callPackage ./art/xfce4-icon-theme { };
@@ -81,6 +77,7 @@ makeScopeWithSplicing' {
   xfce4-terminal = lib.warnOnInstantiate "‘xfce.xfce4-terminal’ was moved to top-level. Please use ‘pkgs.xfce4-terminal’ directly" pkgs.xfce4-terminal; # Added on 2025-12-26
   xfce4-volumed-pulse = lib.warnOnInstantiate "‘xfce.xfce4-volumed-pulse’ was moved to top-level. Please use ‘pkgs.xfce4-volumed-pulse’ directly" pkgs.xfce4-volumed-pulse; # Added on 2025-12-26
   xfdashboard = lib.warnOnInstantiate "‘xfce.xfdashboard’ was moved to top-level. Please use ‘pkgs.xfdashboard’ directly" pkgs.xfdashboard; # Added on 2025-12-26
+  xfmpc = lib.warnOnInstantiate "‘xfce.xfmpc’ was moved to top-level. Please use ‘pkgs.xfmpc’ directly" pkgs.xfmpc; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
