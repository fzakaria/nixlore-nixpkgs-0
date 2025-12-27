From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] xfce.xfce4-icon-theme: move to top-level
Date: Sat, 27 Dec 2025 02:31:39 +0000
Message-ID: <474484.patch.39e42c575975@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/39e42c575975daa135e7782d5f4d17fa7015406b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-icon-theme/package.nix  | 49 +++++++++++++++++++
 .../xfce/art/xfce4-icon-theme/default.nix     | 49 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 50 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-icon-theme/package.nix
 delete mode 100644 pkgs/desktops/xfce/art/xfce4-icon-theme/default.nix

diff --git a/pkgs/by-name/xf/xfce4-icon-theme/package.nix b/pkgs/by-name/xf/xfce4-icon-theme/package.nix
new file mode 100644
index 000000000000..1f8e47c51021
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-icon-theme/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  intltool,
+  gtk3,
+  gnome-icon-theme,
+  tango-icon-theme,
+  hicolor-icon-theme,
+  httpTwoLevelsUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfce4-icon-theme";
+  version = "4.4.3";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/art/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-1HhmktVrilY/ZqXyYPHxOt4R6Gx4y8slqfml/EfPZvo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    gtk3
+  ];
+
+  buildInputs = [
+    gnome-icon-theme
+    tango-icon-theme
+    hicolor-icon-theme
+    # missing parent icon theme Industrial
+  ];
+
+  dontDropIconThemeCache = true;
+
+  passthru.updateScript = httpTwoLevelsUpdater {
+    url = "https://archive.xfce.org/src/art/${pname}";
+  };
+
+  meta = {
+    homepage = "https://www.xfce.org/";
+    description = "Icons for Xfce";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+}
diff --git a/pkgs/desktops/xfce/art/xfce4-icon-theme/default.nix b/pkgs/desktops/xfce/art/xfce4-icon-theme/default.nix
deleted file mode 100644
index 1f8e47c51021..000000000000
--- a/pkgs/desktops/xfce/art/xfce4-icon-theme/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  gtk3,
-  gnome-icon-theme,
-  tango-icon-theme,
-  hicolor-icon-theme,
-  httpTwoLevelsUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xfce4-icon-theme";
-  version = "4.4.3";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/art/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-1HhmktVrilY/ZqXyYPHxOt4R6Gx4y8slqfml/EfPZvo=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    gtk3
-  ];
-
-  buildInputs = [
-    gnome-icon-theme
-    tango-icon-theme
-    hicolor-icon-theme
-    # missing parent icon theme Industrial
-  ];
-
-  dontDropIconThemeCache = true;
-
-  passthru.updateScript = httpTwoLevelsUpdater {
-    url = "https://archive.xfce.org/src/art/${pname}";
-  };
-
-  meta = {
-    homepage = "https://www.xfce.org/";
-    description = "Icons for Xfce";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-}
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 13e71941ad0d..1b5314bd3987 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### ART
 
-      xfce4-icon-theme = callPackage ./art/xfce4-icon-theme { };
-
       xfwm4-themes = callPackage ./art/xfwm4-themes { };
 
     }
@@ -78,6 +76,7 @@ makeScopeWithSplicing' {
   xfce4-volumed-pulse = lib.warnOnInstantiate "‘xfce.xfce4-volumed-pulse’ was moved to top-level. Please use ‘pkgs.xfce4-volumed-pulse’ directly" pkgs.xfce4-volumed-pulse; # Added on 2025-12-26
   xfdashboard = lib.warnOnInstantiate "‘xfce.xfdashboard’ was moved to top-level. Please use ‘pkgs.xfdashboard’ directly" pkgs.xfdashboard; # Added on 2025-12-26
   xfmpc = lib.warnOnInstantiate "‘xfce.xfmpc’ was moved to top-level. Please use ‘pkgs.xfmpc’ directly" pkgs.xfmpc; # Added on 2025-12-26
+  xfce4-icon-theme = lib.warnOnInstantiate "‘xfce.xfce4-icon-theme’ was moved to top-level. Please use ‘pkgs.xfce4-icon-theme’ directly" pkgs.xfce4-icon-theme; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
