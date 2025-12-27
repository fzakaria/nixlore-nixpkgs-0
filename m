From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] xfce.xfce4-session: move to top-level
Date: Sat, 27 Dec 2025 02:31:16 +0000
Message-ID: <474484.patch.fd31b50bd7f3@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/fd31b50bd7f3baf5cd2fdf912d91032676491f31
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-session/package.nix     | 80 +++++++++++++++++++
 .../xfce/core/xfce4-session/default.nix       | 80 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 81 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-session/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-session/default.nix

diff --git a/pkgs/by-name/xf/xfce4-session/package.nix b/pkgs/by-name/xf/xfce4-session/package.nix
new file mode 100644
index 000000000000..05dbbb9848b3
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-session/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  polkit,
+  xfce4-exo,
+  libxfce4util,
+  libxfce4ui,
+  libxfce4windowing,
+  xfconf,
+  iceauth,
+  gtk3,
+  gtk-layer-shell,
+  glib,
+  libwnck,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-session";
+  version = "4.20.3";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-session";
+    tag = "xfce4-session-${finalAttrs.version}";
+    hash = "sha256-HfVspmAkjuGgoI87VHNHFGZP17ZA0b31llY93gUtWxs=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    xfce4-exo
+    gtk3
+    gtk-layer-shell
+    glib
+    libxfce4ui
+    libxfce4util
+    libxfce4windowing
+    libwnck
+    xfconf
+    polkit
+    iceauth
+  ];
+
+  configureFlags = [
+    "--enable-maintainer-mode"
+    "--with-xsession-prefix=${placeholder "out"}"
+    "--with-wayland-session-prefix=${placeholder "out"}"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    xinitrc = "${finalAttrs.finalPackage}/etc/xdg/xfce4/xinitrc";
+    updateScript = gitUpdater {
+      rev-prefix = "xfce4-session-";
+      odd-unstable = true;
+    };
+  };
+
+  meta = {
+    description = "Session manager for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-session";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-session";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfce4-session/default.nix b/pkgs/desktops/xfce/core/xfce4-session/default.nix
deleted file mode 100644
index 05dbbb9848b3..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-session/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  polkit,
-  xfce4-exo,
-  libxfce4util,
-  libxfce4ui,
-  libxfce4windowing,
-  xfconf,
-  iceauth,
-  gtk3,
-  gtk-layer-shell,
-  glib,
-  libwnck,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-session";
-  version = "4.20.3";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfce4-session";
-    tag = "xfce4-session-${finalAttrs.version}";
-    hash = "sha256-HfVspmAkjuGgoI87VHNHFGZP17ZA0b31llY93gUtWxs=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    xfce4-exo
-    gtk3
-    gtk-layer-shell
-    glib
-    libxfce4ui
-    libxfce4util
-    libxfce4windowing
-    libwnck
-    xfconf
-    polkit
-    iceauth
-  ];
-
-  configureFlags = [
-    "--enable-maintainer-mode"
-    "--with-xsession-prefix=${placeholder "out"}"
-    "--with-wayland-session-prefix=${placeholder "out"}"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    xinitrc = "${finalAttrs.finalPackage}/etc/xdg/xfce4/xinitrc";
-    updateScript = gitUpdater {
-      rev-prefix = "xfce4-session-";
-      odd-unstable = true;
-    };
-  };
-
-  meta = {
-    description = "Session manager for Xfce";
-    homepage = "https://gitlab.xfce.org/xfce/xfce4-session";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-session";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index ec60a8e4d2ad..4f5c719ec06b 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      xfce4-session = callPackage ./core/xfce4-session { };
-
       xfce4-settings = callPackage ./core/xfce4-settings { };
 
       xfce4-power-manager = callPackage ./core/xfce4-power-manager { };
@@ -104,6 +102,7 @@ makeScopeWithSplicing' {
   thunar-unwrapped = lib.warnOnInstantiate "‘xfce.thunar-unwrapped’ was moved to top-level. Please use ‘pkgs.thunar-unwrapped’ directly" pkgs.thunar-unwrapped; # Added on 2025-12-26
   thunar-volman = lib.warnOnInstantiate "‘xfce.thunar-volman’ was moved to top-level. Please use ‘pkgs.thunar-volman’ directly" pkgs.thunar-volman; # Added on 2025-12-26
   tumbler = lib.warnOnInstantiate "‘xfce.tumbler’ was moved to top-level. Please use ‘pkgs.tumbler’ directly" pkgs.tumbler; # Added on 2025-12-26
+  xfce4-session = lib.warnOnInstantiate "‘xfce.xfce4-session’ was moved to top-level. Please use ‘pkgs.xfce4-session’ directly" pkgs.xfce4-session; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
