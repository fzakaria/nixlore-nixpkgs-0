From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] xfce.xfce4-panel-profiles: move to top-level
Date: Sat, 27 Dec 2025 02:31:31 +0000
Message-ID: <474484.patch.cfe96a70304c@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/cfe96a70304c47a254e1b314316707d4a596f2b7
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-panel-profiles/package.nix       | 68 +++++++++++++++++++
 .../xfce4-panel-profiles/default.nix          | 68 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 69 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-panel-profiles/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix

diff --git a/pkgs/by-name/xf/xfce4-panel-profiles/package.nix b/pkgs/by-name/xf/xfce4-panel-profiles/package.nix
new file mode 100644
index 000000000000..2cb7dea4c316
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-panel-profiles/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  gobject-introspection,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  python3,
+  gitUpdater,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.pygobject3
+    ps.psutil
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-panel-profiles";
+  version = "1.1.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-panel-profiles";
+    rev = "xfce4-panel-profiles-${finalAttrs.version}";
+    hash = "sha256-4sUNlabWp6WpBlePVFHejq/+TXiJYSQTnZFp5B258Wc=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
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
+    pythonEnv
+  ];
+
+  mesonFlags = [
+    "-Dpython-path=${lib.getExe pythonEnv}"
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-panel-profiles-"; };
+
+  meta = {
+    homepage = "https://docs.xfce.org/apps/xfce4-panel-profiles/start";
+    description = "Simple application to manage Xfce panel layouts";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "xfce4-panel-profiles";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix b/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
deleted file mode 100644
index 2cb7dea4c316..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  gobject-introspection,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  python3,
-  gitUpdater,
-}:
-
-let
-  pythonEnv = python3.withPackages (ps: [
-    ps.pygobject3
-    ps.psutil
-  ]);
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-panel-profiles";
-  version = "1.1.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-panel-profiles";
-    rev = "xfce4-panel-profiles-${finalAttrs.version}";
-    hash = "sha256-4sUNlabWp6WpBlePVFHejq/+TXiJYSQTnZFp5B258Wc=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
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
-    pythonEnv
-  ];
-
-  mesonFlags = [
-    "-Dpython-path=${lib.getExe pythonEnv}"
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-panel-profiles-"; };
-
-  meta = {
-    homepage = "https://docs.xfce.org/apps/xfce4-panel-profiles/start";
-    description = "Simple application to manage Xfce panel layouts";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "xfce4-panel-profiles";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index f5f06f285754..8078d962a8df 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -32,8 +32,6 @@ makeScopeWithSplicing' {
 
       xfce4-volumed-pulse = callPackage ./applications/xfce4-volumed-pulse { };
 
-      xfce4-panel-profiles = callPackage ./applications/xfce4-panel-profiles { };
-
       #### ART
 
       xfce4-icon-theme = callPackage ./art/xfce4-icon-theme { };
@@ -88,6 +86,7 @@ makeScopeWithSplicing' {
   xfburn = lib.warnOnInstantiate "‘xfce.xfburn’ was moved to top-level. Please use ‘pkgs.xfburn’ directly" pkgs.xfburn; # Added on 2025-12-26
   xfce4-dict = lib.warnOnInstantiate "‘xfce.xfce4-dict’ was moved to top-level. Please use ‘pkgs.xfce4-dict’ directly" pkgs.xfce4-dict; # Added on 2025-12-26
   xfce4-notifyd = lib.warnOnInstantiate "‘xfce.xfce4-notifyd’ was moved to top-level. Please use ‘pkgs.xfce4-notifyd’ directly" pkgs.xfce4-notifyd; # Added on 2025-12-26
+  xfce4-panel-profiles = lib.warnOnInstantiate "‘xfce.xfce4-panel-profiles’ was moved to top-level. Please use ‘pkgs.xfce4-panel-profiles’ directly" pkgs.xfce4-panel-profiles; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
