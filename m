From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] xfce.thunar-volman: move to top-level
Date: Sat, 27 Dec 2025 02:31:13 +0000
Message-ID: <474484.patch.ffb7034e7ca9@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/ffb7034e7ca959da2e69d631a3c4f72809becfde
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunar-volman/package.nix     | 62 +++++++++++++++++++
 .../xfce/core/thunar-volman/default.nix       | 62 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 63 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/th/thunar-volman/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/thunar-volman/default.nix

diff --git a/pkgs/by-name/th/thunar-volman/package.nix b/pkgs/by-name/th/thunar-volman/package.nix
new file mode 100644
index 000000000000..995d77c07bd7
--- /dev/null
+++ b/pkgs/by-name/th/thunar-volman/package.nix
@@ -0,0 +1,62 @@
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
+  libgudev,
+  libxfce4ui,
+  libxfce4util,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thunar-volman";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "thunar-volman";
+    tag = "thunar-volman-${finalAttrs.version}";
+    hash = "sha256-XIVs/vRwy3QJQW/U7eLBvGdzplWlhdxn3f1lyTQsmpE=";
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
+    libgudev
+    libxfce4ui
+    libxfce4util
+    xfconf
+  ];
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "thunar-volman-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Thunar extension for automatic management of removable drives and media";
+    homepage = "https://gitlab.xfce.org/xfce/thunar-volman";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "thunar-volman";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/thunar-volman/default.nix b/pkgs/desktops/xfce/core/thunar-volman/default.nix
deleted file mode 100644
index 995d77c07bd7..000000000000
--- a/pkgs/desktops/xfce/core/thunar-volman/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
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
-  libgudev,
-  libxfce4ui,
-  libxfce4util,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thunar-volman";
-  version = "4.20.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "thunar-volman";
-    tag = "thunar-volman-${finalAttrs.version}";
-    hash = "sha256-XIVs/vRwy3QJQW/U7eLBvGdzplWlhdxn3f1lyTQsmpE=";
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
-    libgudev
-    libxfce4ui
-    libxfce4util
-    xfconf
-  ];
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "thunar-volman-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Thunar extension for automatic management of removable drives and media";
-    homepage = "https://gitlab.xfce.org/xfce/thunar-volman";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "thunar-volman";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 70b78358ebf2..604ffaefa66b 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      thunar-volman = callPackage ./core/thunar-volman { };
-
       thunar-archive-plugin = callPackage ./thunar-plugins/archive { };
 
       thunar-dropbox-plugin = callPackage ./thunar-plugins/dropbox { };
@@ -114,6 +112,7 @@ makeScopeWithSplicing' {
   xfconf = lib.warnOnInstantiate "‘xfce.xfconf’ was moved to top-level. Please use ‘pkgs.xfconf’ directly" pkgs.xfconf; # Added on 2025-12-23
   thunar = lib.warnOnInstantiate "‘xfce.thunar’ was moved to top-level. Please use ‘pkgs.thunar’ directly" pkgs.thunar; # Added on 2025-12-26
   thunar-unwrapped = lib.warnOnInstantiate "‘xfce.thunar-unwrapped’ was moved to top-level. Please use ‘pkgs.thunar-unwrapped’ directly" pkgs.thunar-unwrapped; # Added on 2025-12-26
+  thunar-volman = lib.warnOnInstantiate "‘xfce.thunar-volman’ was moved to top-level. Please use ‘pkgs.thunar-volman’ directly" pkgs.thunar-volman; # Added on 2025-12-26
 
   xfce4-alsa-plugin = lib.warnOnInstantiate "‘xfce.xfce4-alsa-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-alsa-plugin’ directly" pkgs.xfce4-alsa-plugin; # Added on 2025-12-19
   xfce4-battery-plugin = lib.warnOnInstantiate "‘xfce.xfce4-battery-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-battery-plugin’ directly" pkgs.xfce4-battery-plugin; # Added on 2025-12-19
