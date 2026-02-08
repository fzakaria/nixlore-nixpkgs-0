From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/52] mate.mate-user-share: move to top-level
Date: Sun, 08 Feb 2026 21:25:21 +0000
Message-ID: <488488.patch.be2dc3a25dd7@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/be2dc3a25dd700f54202bb9005a4e45bb91e27e3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-user-share/package.nix   | 82 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../desktops/mate/mate-user-share/default.nix | 82 -------------------
 3 files changed, 83 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-user-share/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-user-share/default.nix

diff --git a/pkgs/by-name/ma/mate-user-share/package.nix b/pkgs/by-name/ma/mate-user-share/package.nix
new file mode 100644
index 000000000000..3df42a10b273
--- /dev/null
+++ b/pkgs/by-name/ma/mate-user-share/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  gtk3,
+  caja,
+  dbus-glib,
+  libnotify,
+  libxml2,
+  libcanberra-gtk3,
+  apacheHttpdPackages,
+  hicolor-icon-theme,
+  mate,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+let
+  inherit (apacheHttpdPackages) apacheHttpd mod_dnssd;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-user-share";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-user-share-${finalAttrs.version}.tar.xz";
+    sha256 = "iYVgmZkXllE0jkl+8I81C4YIG5expKcwQHfurlc5rjg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+    libxml2
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    caja
+    dbus-glib
+    libnotify
+    libcanberra-gtk3
+    hicolor-icon-theme
+    # Should mod_dnssd and apacheHttpd be runtime dependencies?
+    # In gnome-user-share they are not.
+    #mod_dnssd
+    #apacheHttpd
+  ];
+
+  preConfigure = ''
+    sed -e 's,^LoadModule dnssd_module.\+,LoadModule dnssd_module ${mod_dnssd}/modules/mod_dnssd.so,' \
+      -e 's,''${HTTP_MODULES_PATH},${apacheHttpd}/modules,' \
+      -i data/dav_user_2.4.conf
+  '';
+
+  configureFlags = [
+    "--with-httpd=${apacheHttpd.out}/bin/httpd"
+    "--with-modules-path=${apacheHttpd}/modules"
+    "--with-cajadir=$(out)/lib/caja/extensions-2.0"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-user-share";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "User level public file sharing for the MATE desktop";
+    mainProgram = "mate-file-share-properties";
+    homepage = "https://github.com/mate-desktop/mate-user-share";
+    license = with lib.licenses; [ gpl2Plus ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index fedd6a7d5628..aaaa5a2cca25 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-user-share = callPackage ./mate-user-share { };
       mate-utils = callPackage ./mate-utils { };
       mate-wayland-session = callPackage ./mate-wayland-session { };
       mozo = callPackage ./mozo { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-themes = lib.warnOnInstantiate "‘mate.mate-themes’ was moved to top-level. Please use ‘pkgs.mate-themes’ directly" pkgs.mate-themes; # Added on 2026-02-08
   mate-tweak = lib.warnOnInstantiate "‘mate.mate-tweak’ was moved to top-level. Please use ‘pkgs.mate-tweak’ directly" pkgs.mate-tweak; # Added on 2026-02-08
   mate-user-guide = lib.warnOnInstantiate "‘mate.mate-user-guide’ was moved to top-level. Please use ‘pkgs.mate-user-guide’ directly" pkgs.mate-user-guide; # Added on 2026-02-08
+  mate-user-share = lib.warnOnInstantiate "‘mate.mate-user-share’ was moved to top-level. Please use ‘pkgs.mate-user-share’ directly" pkgs.mate-user-share; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-user-share/default.nix b/pkgs/desktops/mate/mate-user-share/default.nix
deleted file mode 100644
index 3df42a10b273..000000000000
--- a/pkgs/desktops/mate/mate-user-share/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  gtk3,
-  caja,
-  dbus-glib,
-  libnotify,
-  libxml2,
-  libcanberra-gtk3,
-  apacheHttpdPackages,
-  hicolor-icon-theme,
-  mate,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-let
-  inherit (apacheHttpdPackages) apacheHttpd mod_dnssd;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-user-share";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-user-share-${finalAttrs.version}.tar.xz";
-    sha256 = "iYVgmZkXllE0jkl+8I81C4YIG5expKcwQHfurlc5rjg=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-    libxml2
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    caja
-    dbus-glib
-    libnotify
-    libcanberra-gtk3
-    hicolor-icon-theme
-    # Should mod_dnssd and apacheHttpd be runtime dependencies?
-    # In gnome-user-share they are not.
-    #mod_dnssd
-    #apacheHttpd
-  ];
-
-  preConfigure = ''
-    sed -e 's,^LoadModule dnssd_module.\+,LoadModule dnssd_module ${mod_dnssd}/modules/mod_dnssd.so,' \
-      -e 's,''${HTTP_MODULES_PATH},${apacheHttpd}/modules,' \
-      -i data/dav_user_2.4.conf
-  '';
-
-  configureFlags = [
-    "--with-httpd=${apacheHttpd.out}/bin/httpd"
-    "--with-modules-path=${apacheHttpd}/modules"
-    "--with-cajadir=$(out)/lib/caja/extensions-2.0"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-user-share";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "User level public file sharing for the MATE desktop";
-    mainProgram = "mate-file-share-properties";
-    homepage = "https://github.com/mate-desktop/mate-user-share";
-    license = with lib.licenses; [ gpl2Plus ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
