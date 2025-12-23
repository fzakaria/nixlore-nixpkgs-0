From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] libxfce4windowing: Move to top-level
Date: Tue, 23 Dec 2025 14:19:00 +0000
Message-ID: <473588.patch.6d7f9a3a260b@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/6d7f9a3a260bd7978055aa85deaaef240c176b3e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-desktop/package.nix    |  4 +-
 .../bu/budgie-media-player-applet/package.nix |  4 +-
 pkgs/by-name/li/libxfce4windowing/package.nix | 86 +++++++++++++++++++
 .../xfce/core/libxfce4windowing/default.nix   | 86 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 5 files changed, 91 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/li/libxfce4windowing/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/libxfce4windowing/default.nix

diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index ac014cfcd01a..29e729bfa3d3 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -41,7 +41,7 @@
   upower,
   vala,
   validatePkgConfig,
-  xfce,
+  libxfce4windowing,
   wrapGAppsHook3,
   zenity,
 }:
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     sassc
     udev
     upower
-    xfce.libxfce4windowing
+    libxfce4windowing
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
index 7315b6065be6..630103b5a5dc 100644
--- a/pkgs/by-name/bu/budgie-media-player-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -8,7 +8,7 @@
   ninja,
   nix-update-script,
   python3Packages,
-  xfce,
+  libxfce4windowing,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk3
-    xfce.libxfce4windowing
+    libxfce4windowing
   ];
 
   pythonPath = with python3Packages; [
diff --git a/pkgs/by-name/li/libxfce4windowing/package.nix b/pkgs/by-name/li/libxfce4windowing/package.nix
new file mode 100644
index 000000000000..8e82630e099f
--- /dev/null
+++ b/pkgs/by-name/li/libxfce4windowing/package.nix
@@ -0,0 +1,86 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  python3,
+  wayland-scanner,
+  xfce4-dev-tools,
+  glib,
+  gtk3,
+  libdisplay-info,
+  libwnck,
+  libX11,
+  libXrandr,
+  wayland,
+  wayland-protocols,
+  wlr-protocols,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxfce4windowing";
+  version = "4.20.4";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "libxfce4windowing";
+    tag = "libxfce4windowing-${finalAttrs.version}";
+    hash = "sha256-8iLkljuGyJ4giVN5yuOFuTZsrdr8U3avTS/1aRSpaxc=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    python3
+    wayland-scanner
+    xfce4-dev-tools
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libdisplay-info
+    libwnck
+    libX11
+    libXrandr
+    wayland
+    wayland-protocols
+    wlr-protocols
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
+    rev-prefix = "libxfce4windowing-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Windowing concept abstraction library for X11 and Wayland";
+    homepage = "https://gitlab.xfce.org/xfce/libxfce4windowing";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
deleted file mode 100644
index 8e82630e099f..000000000000
--- a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  python3,
-  wayland-scanner,
-  xfce4-dev-tools,
-  glib,
-  gtk3,
-  libdisplay-info,
-  libwnck,
-  libX11,
-  libXrandr,
-  wayland,
-  wayland-protocols,
-  wlr-protocols,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxfce4windowing";
-  version = "4.20.4";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "libxfce4windowing";
-    tag = "libxfce4windowing-${finalAttrs.version}";
-    hash = "sha256-8iLkljuGyJ4giVN5yuOFuTZsrdr8U3avTS/1aRSpaxc=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    python3
-    wayland-scanner
-    xfce4-dev-tools
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libdisplay-info
-    libwnck
-    libX11
-    libXrandr
-    wayland
-    wayland-protocols
-    wlr-protocols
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
-    rev-prefix = "libxfce4windowing-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Windowing concept abstraction library for X11 and Wayland";
-    homepage = "https://gitlab.xfce.org/xfce/libxfce4windowing";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index b47923865891..db4afc7a3660 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -19,8 +19,6 @@ makeScopeWithSplicing' {
 
       garcon = callPackage ./core/garcon { };
 
-      libxfce4windowing = callPackage ./core/libxfce4windowing { };
-
       thunar-unwrapped = callPackage ./core/thunar { };
 
       thunar = callPackage ./core/thunar/wrapper.nix { };
@@ -171,6 +169,7 @@ makeScopeWithSplicing' {
   exo = lib.warnOnInstantiate "‘xfce.exo’ was moved to top-level. Please use ‘pkgs.xfce4-exo’ directly" pkgs.xfce4-exo; # Added on 2025-12-23
   libxfce4ui = lib.warnOnInstantiate "‘xfce.libxfce4ui’ was moved to top-level. Please use ‘pkgs.libxfce4ui’ directly" pkgs.libxfce4ui; # Added on 2025-12-23
   libxfce4util = lib.warnOnInstantiate "‘xfce.libxfce4util’ was moved to top-level. Please use ‘pkgs.libxfce4util’ directly" pkgs.libxfce4util; # Added on 2025-12-23
+  libxfce4windowing = lib.warnOnInstantiate "‘xfce.libxfce4windowing’ was moved to top-level. Please use ‘pkgs.libxfce4windowing’ directly" pkgs.libxfce4windowing; # Added on 2025-12-23
   xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
   xfconf = lib.warnOnInstantiate "‘xfce.xfconf’ was moved to top-level. Please use ‘pkgs.xfconf’ directly" pkgs.xfconf; # Added on 2025-12-23
 }
