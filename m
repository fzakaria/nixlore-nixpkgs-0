From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/52] mate.mate-tweak: move to top-level
Date: Sun, 08 Feb 2026 21:25:19 +0000
Message-ID: <488488.patch.536e81d90ffa@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/536e81d90ffa09ca3b0f48b19a89f32eff72e97e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-tweak/package.nix    | 88 +++++++++++++++++++++++
 pkgs/desktops/mate/default.nix            |  2 +-
 pkgs/desktops/mate/mate-tweak/default.nix | 88 -----------------------
 3 files changed, 89 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-tweak/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-tweak/default.nix

diff --git a/pkgs/by-name/ma/mate-tweak/package.nix b/pkgs/by-name/ma/mate-tweak/package.nix
new file mode 100644
index 000000000000..f7225cf363d0
--- /dev/null
+++ b/pkgs/by-name/ma/mate-tweak/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  intltool,
+  mate,
+  libnotify,
+  gtk3,
+  gdk-pixbuf,
+  gobject-introspection,
+  wrapGAppsHook3,
+  glib,
+  gitUpdater,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mate-tweak";
+  version = "22.10.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ubuntu-mate";
+    repo = "mate-tweak";
+    rev = version;
+    sha256 = "emeNgCzMhHMeLOyUkXe+8OzQMEWuwNdD4xkGXIFgbh4=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    intltool
+    python3Packages.distutils-extra
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    gdk-pixbuf
+    libnotify
+    glib
+    mate.mate-applets
+    mate.mate-panel
+    mate.marco
+    mate.libmatekbd
+    mate.mate-session-manager
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    distro
+    pygobject3
+    psutil
+    setproctitle
+  ];
+
+  strictDeps = false;
+
+  dontWrapGApps = true;
+
+  postPatch = ''
+    # mate-tweak hardcodes absolute paths everywhere. Nuke from orbit.
+    find . -type f -exec sed -i \
+      -e s,/usr/lib/mate-tweak,$out/lib/mate-tweak,g \
+      {} +
+
+    sed -i 's,{prefix}/,,g' setup.py
+  '';
+
+  # Arguments to be passed to `makeWrapper`, only used by buildPython*
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    for i in bin/.mate-tweak-wrapped lib/mate-tweak/mate-tweak-helper; do
+      sed -i "s,usr,run/current-system/sw,g" $out/$i
+    done
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Tweak tool for the MATE Desktop";
+    homepage = "https://github.com/ubuntu-mate/mate-tweak";
+    changelog = "https://github.com/ubuntu-mate/mate-tweak/releases/tag/${version}";
+    license = [ lib.licenses.gpl2Plus ];
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+}
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 6c42706b5c28..466d74abddaf 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-tweak = callPackage ./mate-tweak { };
       mate-user-guide = callPackage ./mate-user-guide { };
       mate-user-share = callPackage ./mate-user-share { };
       mate-utils = callPackage ./mate-utils { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-system-monitor = lib.warnOnInstantiate "‘mate.mate-system-monitor’ was moved to top-level. Please use ‘pkgs.mate-system-monitor’ directly" pkgs.mate-system-monitor; # Added on 2026-02-08
   mate-terminal = lib.warnOnInstantiate "‘mate.mate-terminal’ was moved to top-level. Please use ‘pkgs.mate-terminal’ directly" pkgs.mate-terminal; # Added on 2026-02-08
   mate-themes = lib.warnOnInstantiate "‘mate.mate-themes’ was moved to top-level. Please use ‘pkgs.mate-themes’ directly" pkgs.mate-themes; # Added on 2026-02-08
+  mate-tweak = lib.warnOnInstantiate "‘mate.mate-tweak’ was moved to top-level. Please use ‘pkgs.mate-tweak’ directly" pkgs.mate-tweak; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
deleted file mode 100644
index f7225cf363d0..000000000000
--- a/pkgs/desktops/mate/mate-tweak/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  intltool,
-  mate,
-  libnotify,
-  gtk3,
-  gdk-pixbuf,
-  gobject-introspection,
-  wrapGAppsHook3,
-  glib,
-  gitUpdater,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "mate-tweak";
-  version = "22.10.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ubuntu-mate";
-    repo = "mate-tweak";
-    rev = version;
-    sha256 = "emeNgCzMhHMeLOyUkXe+8OzQMEWuwNdD4xkGXIFgbh4=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    intltool
-    python3Packages.distutils-extra
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    gdk-pixbuf
-    libnotify
-    glib
-    mate.mate-applets
-    mate.mate-panel
-    mate.marco
-    mate.libmatekbd
-    mate.mate-session-manager
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    distro
-    pygobject3
-    psutil
-    setproctitle
-  ];
-
-  strictDeps = false;
-
-  dontWrapGApps = true;
-
-  postPatch = ''
-    # mate-tweak hardcodes absolute paths everywhere. Nuke from orbit.
-    find . -type f -exec sed -i \
-      -e s,/usr/lib/mate-tweak,$out/lib/mate-tweak,g \
-      {} +
-
-    sed -i 's,{prefix}/,,g' setup.py
-  '';
-
-  # Arguments to be passed to `makeWrapper`, only used by buildPython*
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  postFixup = ''
-    for i in bin/.mate-tweak-wrapped lib/mate-tweak/mate-tweak-helper; do
-      sed -i "s,usr,run/current-system/sw,g" $out/$i
-    done
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Tweak tool for the MATE Desktop";
-    homepage = "https://github.com/ubuntu-mate/mate-tweak";
-    changelog = "https://github.com/ubuntu-mate/mate-tweak/releases/tag/${version}";
-    license = [ lib.licenses.gpl2Plus ];
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-}
