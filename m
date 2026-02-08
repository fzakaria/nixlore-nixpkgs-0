From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/52] mate.mate-system-monitor: move to top-level
Date: Sun, 08 Feb 2026 21:25:16 +0000
Message-ID: <488488.patch.3bcf3376e6f6@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/3bcf3376e6f616cebceb62fc37868bb3c87487b3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-system-monitor/package.nix        | 69 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-system-monitor/default.nix      | 69 -------------------
 3 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-system-monitor/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-system-monitor/default.nix

diff --git a/pkgs/by-name/ma/mate-system-monitor/package.nix b/pkgs/by-name/ma/mate-system-monitor/package.nix
new file mode 100644
index 000000000000..bc8715962c5e
--- /dev/null
+++ b/pkgs/by-name/ma/mate-system-monitor/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  gtkmm3,
+  libxml2,
+  libgtop,
+  librsvg,
+  polkit,
+  systemd,
+  wrapGAppsHook3,
+  mate-desktop,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-system-monitor";
+  version = "1.28.1";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-system-monitor-${finalAttrs.version}.tar.xz";
+    sha256 = "QtZj1rkPtTYevBP2VHmD1vHirHXcKuTxysbqYymWWiU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+    libxml2 # xmllint
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtkmm3
+    libxml2
+    libgtop
+    librsvg
+    polkit
+    systemd
+  ];
+
+  postPatch = ''
+    # This package does not provide mate-version.xml.
+    substituteInPlace src/sysinfo.cpp \
+      --replace-fail 'DATADIR "/mate-about/mate-version.xml"' '"${mate-desktop}/share/mate-about/mate-version.xml"'
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-system-monitor";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "System monitor for the MATE desktop";
+    mainProgram = "mate-system-monitor";
+    homepage = "https://mate-desktop.org";
+    license = [ lib.licenses.gpl2Plus ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index aa6eddeda42d..cf3da48776f9 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -29,7 +29,6 @@ let
       mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
-      mate-system-monitor = callPackage ./mate-system-monitor { };
 
       mate-terminal = callPackage ./mate-terminal { };
       mate-themes = callPackage ./mate-themes { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-screensaver = lib.warnOnInstantiate "‘mate.mate-screensaver’ was moved to top-level. Please use ‘pkgs.mate-screensaver’ directly" pkgs.mate-screensaver; # Added on 2026-02-08
   mate-sensors-applet = lib.warnOnInstantiate "‘mate.mate-sensors-applet’ was moved to top-level. Please use ‘pkgs.mate-sensors-applet’ directly" pkgs.mate-sensors-applet; # Added on 2026-02-08
   mate-session-manager = lib.warnOnInstantiate "‘mate.mate-session-manager’ was moved to top-level. Please use ‘pkgs.mate-session-manager’ directly" pkgs.mate-session-manager; # Added on 2026-02-08
+  mate-system-monitor = lib.warnOnInstantiate "‘mate.mate-system-monitor’ was moved to top-level. Please use ‘pkgs.mate-system-monitor’ directly" pkgs.mate-system-monitor; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-system-monitor/default.nix b/pkgs/desktops/mate/mate-system-monitor/default.nix
deleted file mode 100644
index bc8715962c5e..000000000000
--- a/pkgs/desktops/mate/mate-system-monitor/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  gtkmm3,
-  libxml2,
-  libgtop,
-  librsvg,
-  polkit,
-  systemd,
-  wrapGAppsHook3,
-  mate-desktop,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-system-monitor";
-  version = "1.28.1";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-system-monitor-${finalAttrs.version}.tar.xz";
-    sha256 = "QtZj1rkPtTYevBP2VHmD1vHirHXcKuTxysbqYymWWiU=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-    libxml2 # xmllint
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtkmm3
-    libxml2
-    libgtop
-    librsvg
-    polkit
-    systemd
-  ];
-
-  postPatch = ''
-    # This package does not provide mate-version.xml.
-    substituteInPlace src/sysinfo.cpp \
-      --replace-fail 'DATADIR "/mate-about/mate-version.xml"' '"${mate-desktop}/share/mate-about/mate-version.xml"'
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-system-monitor";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "System monitor for the MATE desktop";
-    mainProgram = "mate-system-monitor";
-    homepage = "https://mate-desktop.org";
-    license = [ lib.licenses.gpl2Plus ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
