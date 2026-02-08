From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/52] mate.mate-notification-daemon: move to top-level
Date: Sun, 08 Feb 2026 21:25:10 +0000
Message-ID: <488488.patch.71aacad1aa52@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/71aacad1aa52e57f9e92ecf0ca6da3bf25beb68a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-notification-daemon/package.nix   | 81 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-notification-daemon/default.nix | 81 -------------------
 3 files changed, 82 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-notification-daemon/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-notification-daemon/default.nix

diff --git a/pkgs/by-name/ma/mate-notification-daemon/package.nix b/pkgs/by-name/ma/mate-notification-daemon/package.nix
new file mode 100644
index 000000000000..e2fa4aef56d0
--- /dev/null
+++ b/pkgs/by-name/ma/mate-notification-daemon/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  glib,
+  libcanberra-gtk3,
+  libnotify,
+  libwnck,
+  gtk-layer-shell,
+  gtk3,
+  libxml2,
+  mate-common,
+  mate-desktop,
+  mate-panel,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-notification-daemon";
+  version = "1.28.5";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-notification-daemon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6N6lD63JL9xAtALn9URjYiCEhMZBC9TfIsrdalyY3YY=";
+  };
+
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    pkg-config
+    gettext
+    libxml2 # for xmllint
+    mate-common # mate-common.m4 macros
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libcanberra-gtk3
+    libnotify
+    libwnck
+    gtk-layer-shell
+    gtk3
+    mate-desktop
+    mate-panel
+  ];
+
+  configureFlags = [ "--enable-in-process" ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-notification-daemon";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Notification daemon for MATE Desktop";
+    mainProgram = "mate-notification-properties";
+    homepage = "https://github.com/mate-desktop/mate-notification-daemon";
+    license = with lib.licenses; [
+      gpl2Plus
+      gpl3Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index d93ed0c513d6..5b324e0f1883 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-notification-daemon = callPackage ./mate-notification-daemon { };
       mate-panel = callPackage ./mate-panel { };
       mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
       mate-polkit = callPackage ./mate-polkit { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-media = lib.warnOnInstantiate "‘mate.mate-media’ was moved to top-level. Please use ‘pkgs.mate-media’ directly" pkgs.mate-media; # Added on 2026-02-08
   mate-menus = lib.warnOnInstantiate "‘mate.mate-menus’ was moved to top-level. Please use ‘pkgs.mate-menus’ directly" pkgs.mate-menus; # Added on 2026-02-08
   mate-netbook = lib.warnOnInstantiate "‘mate.mate-netbook’ was moved to top-level. Please use ‘pkgs.mate-netbook’ directly" pkgs.mate-netbook; # Added on 2026-02-08
+  mate-notification-daemon = lib.warnOnInstantiate "‘mate.mate-notification-daemon’ was moved to top-level. Please use ‘pkgs.mate-notification-daemon’ directly" pkgs.mate-notification-daemon; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-notification-daemon/default.nix b/pkgs/desktops/mate/mate-notification-daemon/default.nix
deleted file mode 100644
index e2fa4aef56d0..000000000000
--- a/pkgs/desktops/mate/mate-notification-daemon/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  glib,
-  libcanberra-gtk3,
-  libnotify,
-  libwnck,
-  gtk-layer-shell,
-  gtk3,
-  libxml2,
-  mate-common,
-  mate-desktop,
-  mate-panel,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-notification-daemon";
-  version = "1.28.5";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "mate-notification-daemon";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6N6lD63JL9xAtALn9URjYiCEhMZBC9TfIsrdalyY3YY=";
-  };
-
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    pkg-config
-    gettext
-    libxml2 # for xmllint
-    mate-common # mate-common.m4 macros
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    libcanberra-gtk3
-    libnotify
-    libwnck
-    gtk-layer-shell
-    gtk3
-    mate-desktop
-    mate-panel
-  ];
-
-  configureFlags = [ "--enable-in-process" ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-notification-daemon";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Notification daemon for MATE Desktop";
-    mainProgram = "mate-notification-properties";
-    homepage = "https://github.com/mate-desktop/mate-notification-daemon";
-    license = with lib.licenses; [
-      gpl2Plus
-      gpl3Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
