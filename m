From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] xfce.xfce4-power-manager: move to top-level
Date: Sat, 27 Dec 2025 02:31:18 +0000
Message-ID: <474484.patch.418105a5f895@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/418105a5f8952fdbd3fa3037de875daf6f6b00f0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-power-manager/package.nix        | 80 +++++++++++++++++++
 .../xfce/core/xfce4-power-manager/default.nix | 80 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 81 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-power-manager/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-power-manager/default.nix

diff --git a/pkgs/by-name/xf/xfce4-power-manager/package.nix b/pkgs/by-name/xf/xfce4-power-manager/package.nix
new file mode 100644
index 000000000000..b32bb82307cb
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-power-manager/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  wayland-scanner,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  gtk3,
+  libnotify,
+  libxfce4ui,
+  libxfce4util,
+  polkit,
+  upower,
+  wayland-protocols,
+  wlr-protocols,
+  xfconf,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-power-manager";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-power-manager";
+    tag = "xfce4-power-manager-${finalAttrs.version}";
+    hash = "sha256-qKUdrr+giLzNemhT3EQsOKTSiIx50NakmK14Ak7ZOCE=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    wayland-scanner
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libnotify
+    libxfce4ui
+    libxfce4util
+    polkit
+    upower
+    wayland-protocols
+    wlr-protocols
+    xfconf
+    xfce4-panel
+  ];
+
+  # using /run/current-system/sw/bin instead of nix store path prevents polkit permission errors on
+  # rebuild.  See https://github.com/NixOS/nixpkgs/issues/77485
+  postPatch = ''
+    substituteInPlace src/org.xfce.power.policy.in.in --replace-fail "@sbindir@" "/run/current-system/sw/bin"
+    substituteInPlace common/xfpm-brightness-polkit.c --replace-fail "SBINDIR" "\"/run/current-system/sw/bin\""
+    substituteInPlace src/xfpm-suspend.c --replace-fail "SBINDIR" "\"/run/current-system/sw/bin\""
+  '';
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-power-manager-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Power manager for the Xfce Desktop Environment";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-power-manager";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-power-manager";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix b/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix
deleted file mode 100644
index b32bb82307cb..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  wayland-scanner,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  gtk3,
-  libnotify,
-  libxfce4ui,
-  libxfce4util,
-  polkit,
-  upower,
-  wayland-protocols,
-  wlr-protocols,
-  xfconf,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-power-manager";
-  version = "4.20.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfce4-power-manager";
-    tag = "xfce4-power-manager-${finalAttrs.version}";
-    hash = "sha256-qKUdrr+giLzNemhT3EQsOKTSiIx50NakmK14Ak7ZOCE=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    wayland-scanner
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libnotify
-    libxfce4ui
-    libxfce4util
-    polkit
-    upower
-    wayland-protocols
-    wlr-protocols
-    xfconf
-    xfce4-panel
-  ];
-
-  # using /run/current-system/sw/bin instead of nix store path prevents polkit permission errors on
-  # rebuild.  See https://github.com/NixOS/nixpkgs/issues/77485
-  postPatch = ''
-    substituteInPlace src/org.xfce.power.policy.in.in --replace-fail "@sbindir@" "/run/current-system/sw/bin"
-    substituteInPlace common/xfpm-brightness-polkit.c --replace-fail "SBINDIR" "\"/run/current-system/sw/bin\""
-    substituteInPlace src/xfpm-suspend.c --replace-fail "SBINDIR" "\"/run/current-system/sw/bin\""
-  '';
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfce4-power-manager-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Power manager for the Xfce Desktop Environment";
-    homepage = "https://gitlab.xfce.org/xfce/xfce4-power-manager";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-power-manager";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 65a07bc7d743..4e37bd8bdf84 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      xfce4-power-manager = callPackage ./core/xfce4-power-manager { };
-
       xfdesktop = callPackage ./core/xfdesktop { };
 
       xfwm4 = callPackage ./core/xfwm4 { };
@@ -102,6 +100,7 @@ makeScopeWithSplicing' {
   tumbler = lib.warnOnInstantiate "‘xfce.tumbler’ was moved to top-level. Please use ‘pkgs.tumbler’ directly" pkgs.tumbler; # Added on 2025-12-26
   xfce4-session = lib.warnOnInstantiate "‘xfce.xfce4-session’ was moved to top-level. Please use ‘pkgs.xfce4-session’ directly" pkgs.xfce4-session; # Added on 2025-12-26
   xfce4-settings = lib.warnOnInstantiate "‘xfce.xfce4-settings’ was moved to top-level. Please use ‘pkgs.xfce4-settings’ directly" pkgs.xfce4-settings; # Added on 2025-12-26
+  xfce4-power-manager = lib.warnOnInstantiate "‘xfce.xfce4-power-manager’ was moved to top-level. Please use ‘pkgs.xfce4-power-manager’ directly" pkgs.xfce4-power-manager; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
