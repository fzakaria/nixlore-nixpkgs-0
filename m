From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] xfce.xfdesktop: move to top-level
Date: Sat, 27 Dec 2025 02:31:19 +0000
Message-ID: <474484.patch.adae39467279@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/adae3946727924a92643f6fe7ba0842169804ce3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfdesktop/package.nix         | 72 +++++++++++++++++++
 pkgs/desktops/xfce/core/xfdesktop/default.nix | 72 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 73 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfdesktop/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfdesktop/default.nix

diff --git a/pkgs/by-name/xf/xfdesktop/package.nix b/pkgs/by-name/xf/xfdesktop/package.nix
new file mode 100644
index 000000000000..9c8e0e2793d1
--- /dev/null
+++ b/pkgs/by-name/xf/xfdesktop/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  xfce4-exo,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  libxfce4windowing,
+  libyaml,
+  xfconf,
+  libnotify,
+  garcon,
+  gtk-layer-shell,
+  thunar,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfdesktop";
+  version = "4.20.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfdesktop";
+    tag = "xfdesktop-${finalAttrs.version}";
+    hash = "sha256-QBzsHXEdTGj8PlgB+L/TJjxAVksKqf+9KrRN3YaBf44=";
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
+    libxfce4ui
+    libxfce4util
+    libxfce4windowing
+    libyaml
+    xfconf
+    libnotify
+    garcon
+    gtk-layer-shell
+    thunar
+  ];
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfdesktop-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Xfce's desktop manager";
+    homepage = "https://gitlab.xfce.org/xfce/xfdesktop";
+    mainProgram = "xfdesktop";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfdesktop/default.nix b/pkgs/desktops/xfce/core/xfdesktop/default.nix
deleted file mode 100644
index 9c8e0e2793d1..000000000000
--- a/pkgs/desktops/xfce/core/xfdesktop/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  xfce4-exo,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  libxfce4windowing,
-  libyaml,
-  xfconf,
-  libnotify,
-  garcon,
-  gtk-layer-shell,
-  thunar,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfdesktop";
-  version = "4.20.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfdesktop";
-    tag = "xfdesktop-${finalAttrs.version}";
-    hash = "sha256-QBzsHXEdTGj8PlgB+L/TJjxAVksKqf+9KrRN3YaBf44=";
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
-    libxfce4ui
-    libxfce4util
-    libxfce4windowing
-    libyaml
-    xfconf
-    libnotify
-    garcon
-    gtk-layer-shell
-    thunar
-  ];
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfdesktop-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Xfce's desktop manager";
-    homepage = "https://gitlab.xfce.org/xfce/xfdesktop";
-    mainProgram = "xfdesktop";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 4e37bd8bdf84..42755bc7b8fe 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      xfdesktop = callPackage ./core/xfdesktop { };
-
       xfwm4 = callPackage ./core/xfwm4 { };
 
       xfce4-appfinder = callPackage ./core/xfce4-appfinder { };
@@ -101,6 +99,7 @@ makeScopeWithSplicing' {
   xfce4-session = lib.warnOnInstantiate "‘xfce.xfce4-session’ was moved to top-level. Please use ‘pkgs.xfce4-session’ directly" pkgs.xfce4-session; # Added on 2025-12-26
   xfce4-settings = lib.warnOnInstantiate "‘xfce.xfce4-settings’ was moved to top-level. Please use ‘pkgs.xfce4-settings’ directly" pkgs.xfce4-settings; # Added on 2025-12-26
   xfce4-power-manager = lib.warnOnInstantiate "‘xfce.xfce4-power-manager’ was moved to top-level. Please use ‘pkgs.xfce4-power-manager’ directly" pkgs.xfce4-power-manager; # Added on 2025-12-26
+  xfdesktop = lib.warnOnInstantiate "‘xfce.xfdesktop’ was moved to top-level. Please use ‘pkgs.xfdesktop’ directly" pkgs.xfdesktop; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
