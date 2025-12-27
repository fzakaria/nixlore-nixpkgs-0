From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] xfce.xfdashboard: move to top-level
Date: Sat, 27 Dec 2025 02:31:37 +0000
Message-ID: <474484.patch.6072a4d249be@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/6072a4d249be5547fd95ce3fbda581b137cf5982
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfdashboard/package.nix       | 88 +++++++++++++++++++
 .../xfce/applications/xfdashboard/default.nix | 88 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 89 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfdashboard/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfdashboard/default.nix

diff --git a/pkgs/by-name/xf/xfdashboard/package.nix b/pkgs/by-name/xf/xfdashboard/package.nix
new file mode 100644
index 000000000000..29df0de640a1
--- /dev/null
+++ b/pkgs/by-name/xf/xfdashboard/package.nix
@@ -0,0 +1,88 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  clutter,
+  gettext,
+  libXcomposite,
+  libXinerama,
+  libXdamage,
+  libX11,
+  libwnck,
+  libxfce4ui,
+  libxfce4util,
+  garcon,
+  xfconf,
+  gtk3,
+  glib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfdashboard";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfdashboard";
+    tag = "xfdashboard-${finalAttrs.version}";
+    hash = "sha256-D8Tue+45CO5yy7sxealKQoFQZobCiDUzoxCsDksTTxI=";
+  };
+
+  patches = [
+    # Exit early if not on X11
+    (fetchpatch {
+      url = "https://gitlab.xfce.org/apps/xfdashboard/-/commit/7452a7074dfc36c5af42c4105aadaac8656c2f60.patch";
+      hash = "sha256-u0djTProV3On0uutg89Q+psgmVGJS768KwiYxZ7dhrE=";
+    })
+
+    # build: Fix version/so_version inversion
+    (fetchpatch {
+      url = "https://gitlab.xfce.org/apps/xfdashboard/-/commit/20f23e62576d186fada6688af3bb05bc7f223f44.patch";
+      hash = "sha256-C2oIBi9tfoQF123Ez3YbFUs8vX2DeYdr3BDc85ExTgQ=";
+    })
+  ];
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
+    clutter
+    garcon
+    glib
+    gtk3
+    libX11
+    libXcomposite
+    libXdamage
+    libXinerama
+    libwnck
+    libxfce4ui
+    libxfce4util
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfdashboard-"; };
+
+  meta = {
+    description = "GNOME shell like dashboard";
+    homepage = "https://gitlab.xfce.org/apps/xfdashboard";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfdashboard";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfdashboard/default.nix b/pkgs/desktops/xfce/applications/xfdashboard/default.nix
deleted file mode 100644
index 29df0de640a1..000000000000
--- a/pkgs/desktops/xfce/applications/xfdashboard/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  fetchpatch,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  clutter,
-  gettext,
-  libXcomposite,
-  libXinerama,
-  libXdamage,
-  libX11,
-  libwnck,
-  libxfce4ui,
-  libxfce4util,
-  garcon,
-  xfconf,
-  gtk3,
-  glib,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfdashboard";
-  version = "1.1.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfdashboard";
-    tag = "xfdashboard-${finalAttrs.version}";
-    hash = "sha256-D8Tue+45CO5yy7sxealKQoFQZobCiDUzoxCsDksTTxI=";
-  };
-
-  patches = [
-    # Exit early if not on X11
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/apps/xfdashboard/-/commit/7452a7074dfc36c5af42c4105aadaac8656c2f60.patch";
-      hash = "sha256-u0djTProV3On0uutg89Q+psgmVGJS768KwiYxZ7dhrE=";
-    })
-
-    # build: Fix version/so_version inversion
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/apps/xfdashboard/-/commit/20f23e62576d186fada6688af3bb05bc7f223f44.patch";
-      hash = "sha256-C2oIBi9tfoQF123Ez3YbFUs8vX2DeYdr3BDc85ExTgQ=";
-    })
-  ];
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
-    clutter
-    garcon
-    glib
-    gtk3
-    libX11
-    libXcomposite
-    libXdamage
-    libXinerama
-    libwnck
-    libxfce4ui
-    libxfce4util
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfdashboard-"; };
-
-  meta = {
-    description = "GNOME shell like dashboard";
-    homepage = "https://gitlab.xfce.org/apps/xfdashboard";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfdashboard";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 8b51048b996c..85c823d3084f 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -20,8 +20,6 @@ makeScopeWithSplicing' {
 
       xfmpc = callPackage ./applications/xfmpc { };
 
-      xfdashboard = callPackage ./applications/xfdashboard { };
-
       #### ART
 
       xfce4-icon-theme = callPackage ./art/xfce4-icon-theme { };
@@ -82,6 +80,7 @@ makeScopeWithSplicing' {
   xfce4-taskmanager = lib.warnOnInstantiate "‘xfce.xfce4-taskmanager’ was moved to top-level. Please use ‘pkgs.xfce4-taskmanager’ directly" pkgs.xfce4-taskmanager; # Added on 2025-12-26
   xfce4-terminal = lib.warnOnInstantiate "‘xfce.xfce4-terminal’ was moved to top-level. Please use ‘pkgs.xfce4-terminal’ directly" pkgs.xfce4-terminal; # Added on 2025-12-26
   xfce4-volumed-pulse = lib.warnOnInstantiate "‘xfce.xfce4-volumed-pulse’ was moved to top-level. Please use ‘pkgs.xfce4-volumed-pulse’ directly" pkgs.xfce4-volumed-pulse; # Added on 2025-12-26
+  xfdashboard = lib.warnOnInstantiate "‘xfce.xfdashboard’ was moved to top-level. Please use ‘pkgs.xfdashboard’ directly" pkgs.xfdashboard; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
