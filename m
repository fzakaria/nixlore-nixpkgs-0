From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] xfce.xfce4-appfinder: move to top-level
Date: Sat, 27 Dec 2025 02:31:21 +0000
Message-ID: <474484.patch.b21427797e95@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/b21427797e950b4266d10abaa518bde36be85270
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-appfinder/package.nix   | 60 +++++++++++++++++++
 .../xfce/core/xfce4-appfinder/default.nix     | 60 -------------------
 pkgs/desktops/xfce/default.nix                |  4 +-
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-appfinder/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-appfinder/default.nix

diff --git a/pkgs/by-name/xf/xfce4-appfinder/package.nix b/pkgs/by-name/xf/xfce4-appfinder/package.nix
new file mode 100644
index 000000000000..77563a44a736
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-appfinder/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  garcon,
+  gtk3,
+  libxfce4util,
+  libxfce4ui,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-appfinder";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-appfinder";
+    tag = "xfce4-appfinder-${finalAttrs.version}";
+    hash = "sha256-HovQnkfv5BOsRPowgMkMEWQmESkivVK0Xb7I15ZaOMc=";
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
+    garcon
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfconf
+  ];
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-appfinder-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Appfinder for the Xfce4 Desktop Environment";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-appfinder";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-appfinder";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/xfce4-appfinder/default.nix b/pkgs/desktops/xfce/core/xfce4-appfinder/default.nix
deleted file mode 100644
index 77563a44a736..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-appfinder/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  garcon,
-  gtk3,
-  libxfce4util,
-  libxfce4ui,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-appfinder";
-  version = "4.20.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfce4-appfinder";
-    tag = "xfce4-appfinder-${finalAttrs.version}";
-    hash = "sha256-HovQnkfv5BOsRPowgMkMEWQmESkivVK0Xb7I15ZaOMc=";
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
-    garcon
-    gtk3
-    libxfce4ui
-    libxfce4util
-    xfconf
-  ];
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfce4-appfinder-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Appfinder for the Xfce4 Desktop Environment";
-    homepage = "https://gitlab.xfce.org/xfce/xfce4-appfinder";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-appfinder";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 81bd74bad312..22f66917baf4 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -15,9 +15,6 @@ makeScopeWithSplicing' {
       inherit (self) callPackage;
     in
     {
-      #### CORE
-
-      xfce4-appfinder = callPackage ./core/xfce4-appfinder { };
 
       #### APPLICATIONS
 
@@ -99,6 +96,7 @@ makeScopeWithSplicing' {
   xfce4-power-manager = lib.warnOnInstantiate "‘xfce.xfce4-power-manager’ was moved to top-level. Please use ‘pkgs.xfce4-power-manager’ directly" pkgs.xfce4-power-manager; # Added on 2025-12-26
   xfdesktop = lib.warnOnInstantiate "‘xfce.xfdesktop’ was moved to top-level. Please use ‘pkgs.xfdesktop’ directly" pkgs.xfdesktop; # Added on 2025-12-26
   xfwm4 = lib.warnOnInstantiate "‘xfce.xfwm4’ was moved to top-level. Please use ‘pkgs.xfwm4’ directly" pkgs.xfwm4; # Added on 2025-12-26
+  xfce4-appfinder = lib.warnOnInstantiate "‘xfce.xfce4-appfinder’ was moved to top-level. Please use ‘pkgs.xfce4-appfinder’ directly" pkgs.xfce4-appfinder; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
