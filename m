From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/52] mate.mate-power-manager: move to top-level
Date: Sun, 08 Feb 2026 21:25:12 +0000
Message-ID: <488488.patch.11b157524160@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/11b15752416012271db25f3ac8b7d198e04e8b46
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/mate-power-manager/package.nix | 80 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-power-manager/default.nix       | 80 -------------------
 3 files changed, 81 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-power-manager/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-power-manager/default.nix

diff --git a/pkgs/by-name/ma/mate-power-manager/package.nix b/pkgs/by-name/ma/mate-power-manager/package.nix
new file mode 100644
index 000000000000..9f67b36f661b
--- /dev/null
+++ b/pkgs/by-name/ma/mate-power-manager/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  glib,
+  itstool,
+  libxml2,
+  mate-desktop,
+  mate-panel,
+  libnotify,
+  libcanberra-gtk3,
+  libsecret,
+  dbus-glib,
+  upower,
+  gtk3,
+  libtool,
+  polkit,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-power-manager";
+  version = "1.28.1";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-power-manager-${finalAttrs.version}.tar.xz";
+    sha256 = "jr3LdLYH6Ggza6moFGze+Pl7zlNcKwyzv2UMWPce7iE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    libtool
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    itstool
+    libxml2
+    libcanberra-gtk3
+    gtk3
+    libsecret
+    libnotify
+    dbus-glib
+    upower
+    polkit
+    mate-desktop
+    mate-panel
+  ];
+
+  configureFlags = [ "--enable-applets" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-power-manager";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "MATE Power Manager";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      fdl11Plus
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ chpatrick ];
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 22e75c216cac..7750b4a19e17 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -27,7 +27,6 @@ let
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
       mate-panel = callPackage ./mate-panel { };
       mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
-      mate-power-manager = callPackage ./mate-power-manager { };
       mate-sensors-applet = callPackage ./mate-sensors-applet { };
       mate-session-manager = callPackage ./mate-session-manager { };
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-netbook = lib.warnOnInstantiate "‘mate.mate-netbook’ was moved to top-level. Please use ‘pkgs.mate-netbook’ directly" pkgs.mate-netbook; # Added on 2026-02-08
   mate-notification-daemon = lib.warnOnInstantiate "‘mate.mate-notification-daemon’ was moved to top-level. Please use ‘pkgs.mate-notification-daemon’ directly" pkgs.mate-notification-daemon; # Added on 2026-02-08
   mate-polkit = lib.warnOnInstantiate "‘mate.mate-polkit’ was moved to top-level. Please use ‘pkgs.mate-polkit’ directly" pkgs.mate-polkit; # Added on 2026-02-08
+  mate-power-manager = lib.warnOnInstantiate "‘mate.mate-power-manager’ was moved to top-level. Please use ‘pkgs.mate-power-manager’ directly" pkgs.mate-power-manager; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-power-manager/default.nix b/pkgs/desktops/mate/mate-power-manager/default.nix
deleted file mode 100644
index 9f67b36f661b..000000000000
--- a/pkgs/desktops/mate/mate-power-manager/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  glib,
-  itstool,
-  libxml2,
-  mate-desktop,
-  mate-panel,
-  libnotify,
-  libcanberra-gtk3,
-  libsecret,
-  dbus-glib,
-  upower,
-  gtk3,
-  libtool,
-  polkit,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-power-manager";
-  version = "1.28.1";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-power-manager-${finalAttrs.version}.tar.xz";
-    sha256 = "jr3LdLYH6Ggza6moFGze+Pl7zlNcKwyzv2UMWPce7iE=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    libtool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    itstool
-    libxml2
-    libcanberra-gtk3
-    gtk3
-    libsecret
-    libnotify
-    dbus-glib
-    upower
-    polkit
-    mate-desktop
-    mate-panel
-  ];
-
-  configureFlags = [ "--enable-applets" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-power-manager";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "MATE Power Manager";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      fdl11Plus
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ chpatrick ];
-    teams = [ lib.teams.mate ];
-  };
-})
