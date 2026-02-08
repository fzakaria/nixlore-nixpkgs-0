From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/52] mate.mate-sensors-applet: move to top-level
Date: Sun, 08 Feb 2026 21:25:14 +0000
Message-ID: <488488.patch.37c4415a341f@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/37c4415a341f13081c168a61e398be4e9df5aa04
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-sensors-applet/package.nix        | 72 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-sensors-applet/default.nix      | 72 -------------------
 3 files changed, 73 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-sensors-applet/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-sensors-applet/default.nix

diff --git a/pkgs/by-name/ma/mate-sensors-applet/package.nix b/pkgs/by-name/ma/mate-sensors-applet/package.nix
new file mode 100644
index 000000000000..536b3c3251fa
--- /dev/null
+++ b/pkgs/by-name/ma/mate-sensors-applet/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gettext,
+  itstool,
+  gtk3,
+  libxml2,
+  libxslt,
+  libatasmart,
+  libnotify,
+  lm_sensors,
+  mate-panel,
+  hicolor-icon-theme,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-sensors-applet";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-sensors-applet-${finalAttrs.version}.tar.xz";
+    sha256 = "1GU2ZoKvj+uGGCg8l4notw22/RfKj6lQrG9xAQIxWoE=";
+  };
+
+  patches = [
+    # Fix an invalid pointer crash with glib 2.83.2
+    # https://github.com/mate-desktop/mate-sensors-applet/pull/137
+    (fetchpatch {
+      url = "https://github.com/mate-desktop/mate-sensors-applet/commit/9b74dc16d852a40d37f7ce6c236406959fd013e5.patch";
+      hash = "sha256-PjMc2uEFMljaiKOM5lf6MsdWztZkMfb2Vuxs9tgdaos=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+  ];
+
+  buildInputs = [
+    gtk3
+    libxml2
+    libxslt
+    libatasmart
+    libnotify
+    lm_sensors
+    mate-panel
+    hicolor-icon-theme
+  ];
+
+  configureFlags = [ "--enable-in-process" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-sensors-applet";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    homepage = "https://github.com/mate-desktop/mate-sensors-applet";
+    description = "MATE panel applet for hardware sensors";
+    license = with lib.licenses; [ gpl2Plus ];
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 2716c149fb2c..e833700925f1 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -27,7 +27,6 @@ let
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
       mate-panel = callPackage ./mate-panel { };
       mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
-      mate-sensors-applet = callPackage ./mate-sensors-applet { };
       mate-session-manager = callPackage ./mate-session-manager { };
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-polkit = lib.warnOnInstantiate "‘mate.mate-polkit’ was moved to top-level. Please use ‘pkgs.mate-polkit’ directly" pkgs.mate-polkit; # Added on 2026-02-08
   mate-power-manager = lib.warnOnInstantiate "‘mate.mate-power-manager’ was moved to top-level. Please use ‘pkgs.mate-power-manager’ directly" pkgs.mate-power-manager; # Added on 2026-02-08
   mate-screensaver = lib.warnOnInstantiate "‘mate.mate-screensaver’ was moved to top-level. Please use ‘pkgs.mate-screensaver’ directly" pkgs.mate-screensaver; # Added on 2026-02-08
+  mate-sensors-applet = lib.warnOnInstantiate "‘mate.mate-sensors-applet’ was moved to top-level. Please use ‘pkgs.mate-sensors-applet’ directly" pkgs.mate-sensors-applet; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-sensors-applet/default.nix b/pkgs/desktops/mate/mate-sensors-applet/default.nix
deleted file mode 100644
index 536b3c3251fa..000000000000
--- a/pkgs/desktops/mate/mate-sensors-applet/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gettext,
-  itstool,
-  gtk3,
-  libxml2,
-  libxslt,
-  libatasmart,
-  libnotify,
-  lm_sensors,
-  mate-panel,
-  hicolor-icon-theme,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-sensors-applet";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-sensors-applet-${finalAttrs.version}.tar.xz";
-    sha256 = "1GU2ZoKvj+uGGCg8l4notw22/RfKj6lQrG9xAQIxWoE=";
-  };
-
-  patches = [
-    # Fix an invalid pointer crash with glib 2.83.2
-    # https://github.com/mate-desktop/mate-sensors-applet/pull/137
-    (fetchpatch {
-      url = "https://github.com/mate-desktop/mate-sensors-applet/commit/9b74dc16d852a40d37f7ce6c236406959fd013e5.patch";
-      hash = "sha256-PjMc2uEFMljaiKOM5lf6MsdWztZkMfb2Vuxs9tgdaos=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-  ];
-
-  buildInputs = [
-    gtk3
-    libxml2
-    libxslt
-    libatasmart
-    libnotify
-    lm_sensors
-    mate-panel
-    hicolor-icon-theme
-  ];
-
-  configureFlags = [ "--enable-in-process" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-sensors-applet";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    homepage = "https://github.com/mate-desktop/mate-sensors-applet";
-    description = "MATE panel applet for hardware sensors";
-    license = with lib.licenses; [ gpl2Plus ];
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-})
