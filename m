From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/52] mate.mate-menus: move to top-level
Date: Sun, 08 Feb 2026 21:25:08 +0000
Message-ID: <488488.patch.b390451f24d6@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/b390451f24d6606dafc2383ad8c3d994345b52a8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-menus/package.nix    | 64 +++++++++++++++++++++++
 pkgs/desktops/mate/default.nix            |  2 +-
 pkgs/desktops/mate/mate-menus/default.nix | 64 -----------------------
 3 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-menus/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-menus/default.nix

diff --git a/pkgs/by-name/ma/mate-menus/package.nix b/pkgs/by-name/ma/mate-menus/package.nix
new file mode 100644
index 000000000000..2faa0b376541
--- /dev/null
+++ b/pkgs/by-name/ma/mate-menus/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  glib,
+  gobject-introspection,
+  mate-common,
+  python3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-menus";
+  version = "1.28.1";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-menus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GAc9DPsXdswmyNKlbY6cyHBWO2OSKCBygtzttNHN/p4=";
+  };
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    pkg-config
+    gettext
+    gobject-introspection
+    mate-common # mate-common.m4 macros
+  ];
+
+  buildInputs = [
+    glib
+    python3
+  ];
+
+  makeFlags = [
+    "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/"
+    "INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-menus";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Menu system for MATE";
+    homepage = "https://github.com/mate-desktop/mate-menus";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 58517c71f45b..4a245086e420 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-menus = callPackage ./mate-menus { };
       mate-netbook = callPackage ./mate-netbook { };
       mate-notification-daemon = callPackage ./mate-notification-daemon { };
       mate-panel = callPackage ./mate-panel { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-icon-theme-faenza = lib.warnOnInstantiate "‘mate.mate-icon-theme-faenza’ was moved to top-level. Please use ‘pkgs.mate-icon-theme-faenza’ directly" pkgs.mate-icon-theme-faenza; # Added on 2026-02-08
   mate-indicator-applet = lib.warnOnInstantiate "‘mate.mate-indicator-applet’ was moved to top-level. Please use ‘pkgs.mate-indicator-applet’ directly" pkgs.mate-indicator-applet; # Added on 2026-02-08
   mate-media = lib.warnOnInstantiate "‘mate.mate-media’ was moved to top-level. Please use ‘pkgs.mate-media’ directly" pkgs.mate-media; # Added on 2026-02-08
+  mate-menus = lib.warnOnInstantiate "‘mate.mate-menus’ was moved to top-level. Please use ‘pkgs.mate-menus’ directly" pkgs.mate-menus; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-menus/default.nix b/pkgs/desktops/mate/mate-menus/default.nix
deleted file mode 100644
index 2faa0b376541..000000000000
--- a/pkgs/desktops/mate/mate-menus/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  glib,
-  gobject-introspection,
-  mate-common,
-  python3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-menus";
-  version = "1.28.1";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "mate-menus";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GAc9DPsXdswmyNKlbY6cyHBWO2OSKCBygtzttNHN/p4=";
-  };
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    pkg-config
-    gettext
-    gobject-introspection
-    mate-common # mate-common.m4 macros
-  ];
-
-  buildInputs = [
-    glib
-    python3
-  ];
-
-  makeFlags = [
-    "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/"
-    "INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-menus";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Menu system for MATE";
-    homepage = "https://github.com/mate-desktop/mate-menus";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
