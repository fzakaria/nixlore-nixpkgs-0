From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] garcon: Move to top-level
Date: Tue, 23 Dec 2025 14:19:01 +0000
Message-ID: <473588.patch.aaf60f73c335@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/aaf60f73c335a3c43180ec31b816c52efcc17b13
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/xfce.nix    |  2 +-
 pkgs/by-name/ga/garcon/package.nix            | 69 +++++++++++++++++++
 pkgs/desktops/xfce/core/garcon/default.nix    | 69 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 4 files changed, 71 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/ga/garcon/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/garcon/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index b115451e0818..46e5cf358d13 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -130,7 +130,7 @@ in
         xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
 
         xfce4-exo
-        xfce.garcon
+        garcon
         libxfce4ui
 
         xfce.mousepad
diff --git a/pkgs/by-name/ga/garcon/package.nix b/pkgs/by-name/ga/garcon/package.nix
new file mode 100644
index 000000000000..49d1a7badb5b
--- /dev/null
+++ b/pkgs/by-name/ga/garcon/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "garcon";
+  version = "4.20.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "garcon";
+    tag = "garcon-${finalAttrs.version}";
+    hash = "sha256-MeZkDb2QgGMaloO6Nwlj9JmZByepd6ERqpAWqrVv1xw=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    libxfce4ui
+    libxfce4util
+  ];
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "garcon-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Xfce menu support library";
+    homepage = "https://gitlab.xfce.org/xfce/garcon";
+    license = with lib.licenses; [
+      lgpl2Only
+      fdl11Only
+    ];
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/garcon/default.nix b/pkgs/desktops/xfce/core/garcon/default.nix
deleted file mode 100644
index 49d1a7badb5b..000000000000
--- a/pkgs/desktops/xfce/core/garcon/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "garcon";
-  version = "4.20.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "garcon";
-    tag = "garcon-${finalAttrs.version}";
-    hash = "sha256-MeZkDb2QgGMaloO6Nwlj9JmZByepd6ERqpAWqrVv1xw=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    xfce4-dev-tools
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    libxfce4ui
-    libxfce4util
-  ];
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "garcon-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Xfce menu support library";
-    homepage = "https://gitlab.xfce.org/xfce/garcon";
-    license = with lib.licenses; [
-      lgpl2Only
-      fdl11Only
-    ];
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index db4afc7a3660..12989e8332c1 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      garcon = callPackage ./core/garcon { };
-
       thunar-unwrapped = callPackage ./core/thunar { };
 
       thunar = callPackage ./core/thunar/wrapper.nix { };
@@ -167,6 +165,7 @@ makeScopeWithSplicing' {
 // lib.optionalAttrs config.allowAliases {
   # These aliases need to be placed outside the scope or they will shadow the attributes from parent scope.
   exo = lib.warnOnInstantiate "‘xfce.exo’ was moved to top-level. Please use ‘pkgs.xfce4-exo’ directly" pkgs.xfce4-exo; # Added on 2025-12-23
+  garcon = lib.warnOnInstantiate "‘xfce.garcon’ was moved to top-level. Please use ‘pkgs.garcon’ directly" pkgs.garcon; # Added on 2025-12-23
   libxfce4ui = lib.warnOnInstantiate "‘xfce.libxfce4ui’ was moved to top-level. Please use ‘pkgs.libxfce4ui’ directly" pkgs.libxfce4ui; # Added on 2025-12-23
   libxfce4util = lib.warnOnInstantiate "‘xfce.libxfce4util’ was moved to top-level. Please use ‘pkgs.libxfce4util’ directly" pkgs.libxfce4util; # Added on 2025-12-23
   libxfce4windowing = lib.warnOnInstantiate "‘xfce.libxfce4windowing’ was moved to top-level. Please use ‘pkgs.libxfce4windowing’ directly" pkgs.libxfce4windowing; # Added on 2025-12-23
