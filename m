From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libxfce4util: Move to top-level
Date: Tue, 23 Dec 2025 14:18:56 +0000
Message-ID: <473588.patch.2c09a8e8fb98@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/2c09a8e8fb98dd5099ee2f263d0805f8e7069c1f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jg/jgmenu/package.nix            |  3 +-
 pkgs/by-name/li/libxfce4util/package.nix      | 73 +++++++++++++++++++
 .../xfce/core/libxfce4util/default.nix        | 73 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 77 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/li/libxfce4util/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/libxfce4util/default.nix

diff --git a/pkgs/by-name/jg/jgmenu/package.nix b/pkgs/by-name/jg/jgmenu/package.nix
index db4643e17746..ca8100c20bcf 100644
--- a/pkgs/by-name/jg/jgmenu/package.nix
+++ b/pkgs/by-name/jg/jgmenu/package.nix
@@ -6,6 +6,7 @@
   python3Packages,
   pango,
   librsvg,
+  libxfce4util,
   libxml2,
   menu-cache,
   xorg,
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals enableXfcePanelApplet [
     gtk3
-    xfce.libxfce4util
+    libxfce4util
     xfce.xfce4-panel
   ];
 
diff --git a/pkgs/by-name/li/libxfce4util/package.nix b/pkgs/by-name/li/libxfce4util/package.nix
new file mode 100644
index 000000000000..d2c1e5362bc1
--- /dev/null
+++ b/pkgs/by-name/li/libxfce4util/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  python3,
+  vala,
+  xfce4-dev-tools,
+  wrapGAppsNoGuiHook,
+  glib,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxfce4util";
+  version = "4.20.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "libxfce4util";
+    tag = "libxfce4util-${finalAttrs.version}";
+    hash = "sha256-QlT5ev4NhjR/apbgYQsjrweJ2IqLySozLYLzCAnmkfM=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    python3
+    xfce4-dev-tools
+    wrapGAppsNoGuiHook
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+    vala # vala bindings require GObject introspection
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  postPatch = ''
+    patchShebangs xdt-gen-visibility
+  '';
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "libxfce4util-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Extension library for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/libxfce4util";
+    mainProgram = "xfce4-kiosk-query";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/libxfce4util/default.nix b/pkgs/desktops/xfce/core/libxfce4util/default.nix
deleted file mode 100644
index d2c1e5362bc1..000000000000
--- a/pkgs/desktops/xfce/core/libxfce4util/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  python3,
-  vala,
-  xfce4-dev-tools,
-  wrapGAppsNoGuiHook,
-  glib,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxfce4util";
-  version = "4.20.1";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "libxfce4util";
-    tag = "libxfce4util-${finalAttrs.version}";
-    hash = "sha256-QlT5ev4NhjR/apbgYQsjrweJ2IqLySozLYLzCAnmkfM=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    python3
-    xfce4-dev-tools
-    wrapGAppsNoGuiHook
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    vala # vala bindings require GObject introspection
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  postPatch = ''
-    patchShebangs xdt-gen-visibility
-  '';
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "libxfce4util-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Extension library for Xfce";
-    homepage = "https://gitlab.xfce.org/xfce/libxfce4util";
-    mainProgram = "xfce4-kiosk-query";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index f1d1fb001a37..0a5ae1737a76 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -23,8 +23,6 @@ makeScopeWithSplicing' {
 
       libxfce4ui = callPackage ./core/libxfce4ui { };
 
-      libxfce4util = callPackage ./core/libxfce4util { };
-
       libxfce4windowing = callPackage ./core/libxfce4windowing { };
 
       thunar-unwrapped = callPackage ./core/thunar { };
@@ -176,5 +174,6 @@ makeScopeWithSplicing' {
 }
 // lib.optionalAttrs config.allowAliases {
   # These aliases need to be placed outside the scope or they will shadow the attributes from parent scope.
+  libxfce4util = lib.warnOnInstantiate "‘xfce.libxfce4util’ was moved to top-level. Please use ‘pkgs.libxfce4util’ directly" pkgs.libxfce4util; # Added on 2025-12-23
   xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c54fa90f5003..6048d076b74c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12467,7 +12467,7 @@ with pkgs;
   };
 
   xmonad_log_applet = callPackage ../applications/window-managers/xmonad/log-applet {
-    inherit (xfce) libxfce4util xfce4-panel;
+    inherit (xfce) xfce4-panel;
   };
 
   xmonad_log_applet_mate = xmonad_log_applet.override {
