From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/52] mate.libmatekbd: move to top-level
Date: Sun, 08 Feb 2026 21:24:53 +0000
Message-ID: <488488.patch.da6c2a4b700c@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/da6c2a4b700c0d6a495294ef70bcc6f84aad089e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmatekbd/package.nix    | 60 +++++++++++++++++++++++
 pkgs/desktops/mate/default.nix            |  3 +-
 pkgs/desktops/mate/libmatekbd/default.nix | 60 -----------------------
 3 files changed, 62 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/li/libmatekbd/package.nix
 delete mode 100644 pkgs/desktops/mate/libmatekbd/default.nix

diff --git a/pkgs/by-name/li/libmatekbd/package.nix b/pkgs/by-name/li/libmatekbd/package.nix
new file mode 100644
index 000000000000..7af06f9df0f4
--- /dev/null
+++ b/pkgs/by-name/li/libmatekbd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3-x11,
+  gobject-introspection,
+  libxklavier,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmatekbd";
+  version = "1.28.0";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "libmatekbd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6s8JiuXbBWOHxbNSuO8rglzOCRKlQ9fx/GsYYc08GmI=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glib
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    gtk3-x11
+    libxklavier
+  ];
+
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Keyboard management library for MATE";
+    homepage = "https://github.com/mate-desktop/libmatekbd";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 7fe6d0ae443b..b895c64c1992 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      libmatekbd = callPackage ./libmatekbd { };
       libmatemixer = callPackage ./libmatemixer { };
       libmateweather = callPackage ./libmateweather { };
       marco = callPackage ./marco { };
@@ -53,6 +52,7 @@ let
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
       mate-screensaver = callPackage ./mate-screensaver { };
       mate-system-monitor = callPackage ./mate-system-monitor { };
+
       mate-terminal = callPackage ./mate-terminal { };
       mate-themes = callPackage ./mate-themes { };
       mate-tweak = callPackage ./mate-tweak { };
@@ -127,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   atril = lib.warnOnInstantiate "‘mate.atril’ was moved to top-level. Please use ‘pkgs.atril’ directly" pkgs.atril; # Added on 2026-02-08
   engrampa = lib.warnOnInstantiate "‘mate.engrampa’ was moved to top-level. Please use ‘pkgs.engrampa’ directly" pkgs.engrampa; # Added on 2026-02-08
   eom = lib.warnOnInstantiate "‘mate.eom’ was moved to top-level. Please use ‘pkgs.eom’ directly" pkgs.eom; # Added on 2026-02-08
+  libmatekbd = lib.warnOnInstantiate "‘mate.libmatekbd’ was moved to top-level. Please use ‘pkgs.libmatekbd’ directly" pkgs.libmatekbd; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/libmatekbd/default.nix b/pkgs/desktops/mate/libmatekbd/default.nix
deleted file mode 100644
index 7af06f9df0f4..000000000000
--- a/pkgs/desktops/mate/libmatekbd/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3-x11,
-  gobject-introspection,
-  libxklavier,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libmatekbd";
-  version = "1.28.0";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "libmatekbd";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6s8JiuXbBWOHxbNSuO8rglzOCRKlQ9fx/GsYYc08GmI=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    glib
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    gtk3-x11
-    libxklavier
-  ];
-
-  postInstall = ''
-    glib-compile-schemas $out/share/glib-2.0/schemas
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Keyboard management library for MATE";
-    homepage = "https://github.com/mate-desktop/libmatekbd";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
