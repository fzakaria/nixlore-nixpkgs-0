From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libxfce4ui: Move to top-level
Date: Tue, 23 Dec 2025 14:18:58 +0000
Message-ID: <473588.patch.d1fa4b2cc722@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/d1fa4b2cc722a2cd1fd3e1b391cf9fa11b717cc6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/xfce.nix    |  2 +-
 pkgs/by-name/li/libxfce4ui/package.nix        | 95 +++++++++++++++++++
 pkgs/by-name/pr/pragha/package.nix            |  4 +-
 .../desktops/xfce/core/libxfce4ui/default.nix | 95 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 5 files changed, 99 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/li/libxfce4ui/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/libxfce4ui/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 74c481dd5b8c..04f4f78de45e 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -131,7 +131,7 @@ in
 
         xfce.exo
         xfce.garcon
-        xfce.libxfce4ui
+        libxfce4ui
 
         xfce.mousepad
         xfce.parole
diff --git a/pkgs/by-name/li/libxfce4ui/package.nix b/pkgs/by-name/li/libxfce4ui/package.nix
new file mode 100644
index 000000000000..c809c5cd15d6
--- /dev/null
+++ b/pkgs/by-name/li/libxfce4ui/package.nix
@@ -0,0 +1,95 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  perl,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  libICE,
+  libSM,
+  libepoxy,
+  libgtop,
+  libgudev,
+  libstartup_notification,
+  xfconf,
+  gtk3,
+  libxfce4util,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  vala,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxfce4ui";
+  version = "4.20.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "libxfce4ui";
+    tag = "libxfce4ui-${finalAttrs.version}";
+    hash = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    perl
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+    vala # vala bindings require GObject introspection
+  ];
+
+  buildInputs = [
+    libICE
+    libSM
+    libepoxy
+    libgtop
+    libgudev
+    libstartup_notification
+    xfconf
+  ];
+
+  propagatedBuildInputs = [
+    gtk3
+    libxfce4util
+  ];
+
+  configureFlags = [
+    "--enable-maintainer-mode"
+    "--with-vendor-info=NixOS"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "libxfce4ui-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Widgets library for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/libxfce4ui";
+    mainProgram = "xfce4-about";
+    license = with lib.licenses; [
+      lgpl2Plus
+      lgpl21Plus
+    ];
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index 5e92f657a67f..8afac719c45b 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -34,7 +34,7 @@
   withGudev ? false, # experimental
   libmtp,
   withMtp ? false, # experimental
-  xfce,
+  libxfce4ui,
   xfce4-dev-tools,
   withXfce4ui ? false,
   totem-pl-parser,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withGlyr glyr
     ++ lib.optional withLibsoup libsoup_2_4
     ++ lib.optional withMtp libmtp
-    ++ lib.optional withXfce4ui xfce.libxfce4ui
+    ++ lib.optional withXfce4ui libxfce4ui
     ++ lib.optional withTotemPlParser totem-pl-parser
   # ++ lib.optional withGrilo grilo
   # ++ lib.optional withRygel rygel
diff --git a/pkgs/desktops/xfce/core/libxfce4ui/default.nix b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
deleted file mode 100644
index c809c5cd15d6..000000000000
--- a/pkgs/desktops/xfce/core/libxfce4ui/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  perl,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  libICE,
-  libSM,
-  libepoxy,
-  libgtop,
-  libgudev,
-  libstartup_notification,
-  xfconf,
-  gtk3,
-  libxfce4util,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  vala,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxfce4ui";
-  version = "4.20.2";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "libxfce4ui";
-    tag = "libxfce4ui-${finalAttrs.version}";
-    hash = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    perl
-    pkg-config
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    vala # vala bindings require GObject introspection
-  ];
-
-  buildInputs = [
-    libICE
-    libSM
-    libepoxy
-    libgtop
-    libgudev
-    libstartup_notification
-    xfconf
-  ];
-
-  propagatedBuildInputs = [
-    gtk3
-    libxfce4util
-  ];
-
-  configureFlags = [
-    "--enable-maintainer-mode"
-    "--with-vendor-info=NixOS"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "libxfce4ui-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Widgets library for Xfce";
-    homepage = "https://gitlab.xfce.org/xfce/libxfce4ui";
-    mainProgram = "xfce4-about";
-    license = with lib.licenses; [
-      lgpl2Plus
-      lgpl21Plus
-    ];
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 1809881e2284..767340586773 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -21,8 +21,6 @@ makeScopeWithSplicing' {
 
       garcon = callPackage ./core/garcon { };
 
-      libxfce4ui = callPackage ./core/libxfce4ui { };
-
       libxfce4windowing = callPackage ./core/libxfce4windowing { };
 
       thunar-unwrapped = callPackage ./core/thunar { };
@@ -172,6 +170,7 @@ makeScopeWithSplicing' {
 }
 // lib.optionalAttrs config.allowAliases {
   # These aliases need to be placed outside the scope or they will shadow the attributes from parent scope.
+  libxfce4ui = lib.warnOnInstantiate "‘xfce.libxfce4ui’ was moved to top-level. Please use ‘pkgs.libxfce4ui’ directly" pkgs.libxfce4ui; # Added on 2025-12-23
   libxfce4util = lib.warnOnInstantiate "‘xfce.libxfce4util’ was moved to top-level. Please use ‘pkgs.libxfce4util’ directly" pkgs.libxfce4util; # Added on 2025-12-23
   xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
   xfconf = lib.warnOnInstantiate "‘xfce.xfconf’ was moved to top-level. Please use ‘pkgs.xfconf’ directly" pkgs.xfconf; # Added on 2025-12-23
