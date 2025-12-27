From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] xfce.xfwm4-themes: move to top-level
Date: Sat, 27 Dec 2025 02:31:40 +0000
Message-ID: <474484.patch.78242bb9a3c7@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/78242bb9a3c76ff3b140960adc9f58db015f5433
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfwm4-themes/package.nix      | 28 +++++++++++++++++++
 .../xfce/art/xfwm4-themes/default.nix         | 28 -------------------
 pkgs/desktops/xfce/default.nix                |  5 +---
 3 files changed, 29 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfwm4-themes/package.nix
 delete mode 100644 pkgs/desktops/xfce/art/xfwm4-themes/default.nix

diff --git a/pkgs/by-name/xf/xfwm4-themes/package.nix b/pkgs/by-name/xf/xfwm4-themes/package.nix
new file mode 100644
index 000000000000..a16564522fef
--- /dev/null
+++ b/pkgs/by-name/xf/xfwm4-themes/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  httpTwoLevelsUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfwm4-themes";
+  version = "4.10.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/art/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-MhTV8A6XA7XoyefDKH1gbe3scoXOtNXbMy6TraZv1XU=";
+  };
+
+  passthru.updateScript = httpTwoLevelsUpdater {
+    url = "https://archive.xfce.org/src/art/${pname}";
+  };
+
+  meta = {
+    homepage = "https://www.xfce.org/";
+    description = "Themes for Xfce";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+}
diff --git a/pkgs/desktops/xfce/art/xfwm4-themes/default.nix b/pkgs/desktops/xfce/art/xfwm4-themes/default.nix
deleted file mode 100644
index a16564522fef..000000000000
--- a/pkgs/desktops/xfce/art/xfwm4-themes/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  httpTwoLevelsUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xfwm4-themes";
-  version = "4.10.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/art/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-MhTV8A6XA7XoyefDKH1gbe3scoXOtNXbMy6TraZv1XU=";
-  };
-
-  passthru.updateScript = httpTwoLevelsUpdater {
-    url = "https://archive.xfce.org/src/art/${pname}";
-  };
-
-  meta = {
-    homepage = "https://www.xfce.org/";
-    description = "Themes for Xfce";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-}
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 1b5314bd3987..8c5b0ff488ca 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -16,10 +16,6 @@ makeScopeWithSplicing' {
     in
     {
 
-      #### ART
-
-      xfwm4-themes = callPackage ./art/xfwm4-themes { };
-
     }
     // lib.optionalAttrs config.allowAliases {
       #### ALIASES
@@ -77,6 +73,7 @@ makeScopeWithSplicing' {
   xfdashboard = lib.warnOnInstantiate "‘xfce.xfdashboard’ was moved to top-level. Please use ‘pkgs.xfdashboard’ directly" pkgs.xfdashboard; # Added on 2025-12-26
   xfmpc = lib.warnOnInstantiate "‘xfce.xfmpc’ was moved to top-level. Please use ‘pkgs.xfmpc’ directly" pkgs.xfmpc; # Added on 2025-12-26
   xfce4-icon-theme = lib.warnOnInstantiate "‘xfce.xfce4-icon-theme’ was moved to top-level. Please use ‘pkgs.xfce4-icon-theme’ directly" pkgs.xfce4-icon-theme; # Added on 2025-12-26
+  xfwm4-themes = lib.warnOnInstantiate "‘xfce.xfwm4-themes’ was moved to top-level. Please use ‘pkgs.xfwm4-themes’ directly" pkgs.xfwm4-themes; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
