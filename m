From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {dropbox,dropbox-cli}: move to by-name
Date: Sat, 06 Jun 2026 19:15:26 +0000
Message-ID: <528912.patch.242b2928b912@nixpkgs.nixlore.dev>
In-Reply-To: <528912@nixpkgs.nixlore.dev>
References: <528912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528912/commits/242b2928b91264376383edfae1119213448a7d0e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 40e14b821fa5c78b6f3c7adac40afa2001be5751)
---
 pkgs/applications/networking/dropbox/cli.nix  |  82 ------------
 .../networking/dropbox/default.nix            | 121 ------------------
 .../networking/dropbox/fix-cli-paths.patch    |  11 --
 .../dr/dropbox-cli/fix-cli-paths.patch        |  11 ++
 pkgs/by-name/dr/dropbox-cli/package.nix       |  82 ++++++++++++
 pkgs/by-name/dr/dropbox/package.nix           | 121 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 214 insertions(+), 218 deletions(-)
 delete mode 100644 pkgs/applications/networking/dropbox/cli.nix
 delete mode 100644 pkgs/applications/networking/dropbox/default.nix
 delete mode 100644 pkgs/applications/networking/dropbox/fix-cli-paths.patch
 create mode 100644 pkgs/by-name/dr/dropbox-cli/fix-cli-paths.patch
 create mode 100644 pkgs/by-name/dr/dropbox-cli/package.nix
 create mode 100644 pkgs/by-name/dr/dropbox/package.nix

diff --git a/pkgs/applications/networking/dropbox/cli.nix b/pkgs/applications/networking/dropbox/cli.nix
deleted file mode 100644
index a166110a5e34..000000000000
--- a/pkgs/applications/networking/dropbox/cli.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVars,
-  autoreconfHook,
-  pkg-config,
-  fetchurl,
-  python3,
-  dropbox,
-  gtk4,
-  nautilus,
-  gdk-pixbuf,
-  gobject-introspection,
-}:
-
-let
-  version = "2024.04.17";
-  dropboxd = "${dropbox}/bin/dropbox";
-in
-stdenv.mkDerivation {
-  pname = "dropbox-cli";
-  inherit version;
-
-  outputs = [
-    "out"
-    "nautilusExtension"
-  ];
-
-  src = fetchurl {
-    url = "https://linux.dropbox.com/packages/nautilus-dropbox-${version}.tar.bz2";
-    hash = "sha256-pqCYzxaqR0f0CBaseT1Z436K47cIDQswYR1sK4Zj8sE=";
-  };
-
-  strictDeps = true;
-
-  patches = [
-    (replaceVars ./fix-cli-paths.patch {
-      inherit dropboxd;
-      # patch context
-      DESKTOP_FILE_DIR = null;
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    gobject-introspection
-    gdk-pixbuf
-    # only for build, the install command also wants to use GTK through introspection
-    # but we are using Nix for installation so we will not need that.
-    (python3.withPackages (
-      ps: with ps; [
-        docutils
-        pygobject3
-      ]
-    ))
-  ];
-
-  buildInputs = [
-    python3
-    gtk4
-    nautilus
-  ];
-
-  configureFlags = [
-    "--with-nautilus-extension-dir=${placeholder "nautilusExtension"}/lib/nautilus/extension-4"
-  ];
-
-  makeFlags = [
-    "EMBLEM_DIR=${placeholder "nautilusExtension"}/share/nautilus-dropbox/emblems"
-  ];
-
-  meta = {
-    homepage = "https://www.dropbox.com";
-    description = "Command line client for the dropbox daemon";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "dropbox";
-    maintainers = [ ];
-    # NOTE: Dropbox itself only works on linux, so this is ok.
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
deleted file mode 100644
index 521a530f3f00..000000000000
--- a/pkgs/applications/networking/dropbox/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  buildFHSEnv,
-  writeScript,
-  makeDesktopItem,
-}:
-
-# Dropbox client to bootstrap installation.
-# The client is self-updating, so the actual version may be newer.
-let
-  version = "246.4.3513";
-  installer = "https://clientupdates.dropboxstatic.com/dbx-releng/client/dropbox-lnx.x86_64-${version}.tar.gz";
-
-  desktopItem = makeDesktopItem {
-    name = "dropbox";
-    exec = "dropbox";
-    comment = "Sync your files across computers and to the web";
-    desktopName = "Dropbox";
-    genericName = "File Synchronizer";
-    categories = [
-      "Network"
-      "FileTransfer"
-    ];
-    startupNotify = false;
-    icon = "dropbox";
-  };
-in
-
-buildFHSEnv {
-  inherit version;
-  pname = "dropbox";
-
-  # The dropbox-cli command `dropbox start` starts the dropbox daemon in a
-  # separate session, and wants the daemon to outlive the launcher.  Enabling
-  # `--die-with-parent` defeats this and causes the daemon to exit when
-  # dropbox-cli exits.
-  dieWithParent = false;
-
-  # dropbox-cli (i.e. nautilus-dropbox) needs the PID to confirm dropbox is running.
-  # Dropbox's internal limit-to-one-instance check also relies on the PID.
-  unsharePid = false;
-
-  targetPkgs =
-    pkgs: with pkgs; [
-      libice
-      libsm
-      libx11
-      libxcomposite
-      libxdamage
-      libxext
-      libxfixes
-      libxrender
-      libxmu
-      libxxf86vm
-      libGL
-      libxcb
-      xkeyboard-config
-      curl
-      dbus
-      firefox-bin
-      fontconfig
-      freetype
-      gcc
-      glib
-      gnutar
-      gtk3
-      libxml2
-      libxslt
-      procps
-      zlib
-      libgbm
-      libxshmfence
-      libpthread-stubs
-      libappindicator
-    ];
-
-  extraInstallCommands = ''
-    mkdir -p "$out/share/applications"
-    cp "${desktopItem}/share/applications/"* $out/share/applications
-  '';
-
-  runScript = writeScript "install-and-start-dropbox" ''
-    export BROWSER=firefox
-
-    set -e
-
-    do_install=
-    if ! [ -d "$HOME/.dropbox-dist" ]; then
-        do_install=1
-    else
-        installed_version=$(cat "$HOME/.dropbox-dist/VERSION")
-        latest_version=$(printf "${version}\n$installed_version\n" | sort -rV | head -n 1)
-        if [ "x$installed_version" != "x$latest_version" ]; then
-            do_install=1
-        fi
-    fi
-
-    if [ -n "$do_install" ]; then
-        installer=$(mktemp)
-        # Dropbox is not installed.
-        # Download and unpack the client. If a newer version is available,
-        # the client will update itself when run.
-        curl '${installer}' >"$installer"
-        pkill dropbox || true
-        rm -fr "$HOME/.dropbox-dist"
-        tar -C "$HOME" -x -z -f "$installer"
-        rm "$installer"
-    fi
-
-    exec "$HOME/.dropbox-dist/dropboxd" "$@"
-  '';
-
-  meta = {
-    description = "Online stored folders (daemon version)";
-    homepage = "https://www.dropbox.com/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ttuegel ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "dropbox";
-  };
-}
diff --git a/pkgs/applications/networking/dropbox/fix-cli-paths.patch b/pkgs/applications/networking/dropbox/fix-cli-paths.patch
deleted file mode 100644
index 84cd8014e1e6..000000000000
--- a/pkgs/applications/networking/dropbox/fix-cli-paths.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/dropbox.in
-+++ b/dropbox.in
-@@ -71,7 +71,7 @@
- 
- PARENT_DIR = os.path.expanduser("~")
- DROPBOX_DIST_PATH = "%s/.dropbox-dist" % PARENT_DIR
--DROPBOXD_PATH = os.path.join(DROPBOX_DIST_PATH, "dropboxd")
-+DROPBOXD_PATH = "@dropboxd@"
- DESKTOP_FILE = "@DESKTOP_FILE_DIR@/dropbox.desktop"
- 
- enc = locale.getpreferredencoding()
diff --git a/pkgs/by-name/dr/dropbox-cli/fix-cli-paths.patch b/pkgs/by-name/dr/dropbox-cli/fix-cli-paths.patch
new file mode 100644
index 000000000000..84cd8014e1e6
--- /dev/null
+++ b/pkgs/by-name/dr/dropbox-cli/fix-cli-paths.patch
@@ -0,0 +1,11 @@
+--- a/dropbox.in
++++ b/dropbox.in
+@@ -71,7 +71,7 @@
+ 
+ PARENT_DIR = os.path.expanduser("~")
+ DROPBOX_DIST_PATH = "%s/.dropbox-dist" % PARENT_DIR
+-DROPBOXD_PATH = os.path.join(DROPBOX_DIST_PATH, "dropboxd")
++DROPBOXD_PATH = "@dropboxd@"
+ DESKTOP_FILE = "@DESKTOP_FILE_DIR@/dropbox.desktop"
+ 
+ enc = locale.getpreferredencoding()
diff --git a/pkgs/by-name/dr/dropbox-cli/package.nix b/pkgs/by-name/dr/dropbox-cli/package.nix
new file mode 100644
index 000000000000..a166110a5e34
--- /dev/null
+++ b/pkgs/by-name/dr/dropbox-cli/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  replaceVars,
+  autoreconfHook,
+  pkg-config,
+  fetchurl,
+  python3,
+  dropbox,
+  gtk4,
+  nautilus,
+  gdk-pixbuf,
+  gobject-introspection,
+}:
+
+let
+  version = "2024.04.17";
+  dropboxd = "${dropbox}/bin/dropbox";
+in
+stdenv.mkDerivation {
+  pname = "dropbox-cli";
+  inherit version;
+
+  outputs = [
+    "out"
+    "nautilusExtension"
+  ];
+
+  src = fetchurl {
+    url = "https://linux.dropbox.com/packages/nautilus-dropbox-${version}.tar.bz2";
+    hash = "sha256-pqCYzxaqR0f0CBaseT1Z436K47cIDQswYR1sK4Zj8sE=";
+  };
+
+  strictDeps = true;
+
+  patches = [
+    (replaceVars ./fix-cli-paths.patch {
+      inherit dropboxd;
+      # patch context
+      DESKTOP_FILE_DIR = null;
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gobject-introspection
+    gdk-pixbuf
+    # only for build, the install command also wants to use GTK through introspection
+    # but we are using Nix for installation so we will not need that.
+    (python3.withPackages (
+      ps: with ps; [
+        docutils
+        pygobject3
+      ]
+    ))
+  ];
+
+  buildInputs = [
+    python3
+    gtk4
+    nautilus
+  ];
+
+  configureFlags = [
+    "--with-nautilus-extension-dir=${placeholder "nautilusExtension"}/lib/nautilus/extension-4"
+  ];
+
+  makeFlags = [
+    "EMBLEM_DIR=${placeholder "nautilusExtension"}/share/nautilus-dropbox/emblems"
+  ];
+
+  meta = {
+    homepage = "https://www.dropbox.com";
+    description = "Command line client for the dropbox daemon";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "dropbox";
+    maintainers = [ ];
+    # NOTE: Dropbox itself only works on linux, so this is ok.
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/dr/dropbox/package.nix b/pkgs/by-name/dr/dropbox/package.nix
new file mode 100644
index 000000000000..521a530f3f00
--- /dev/null
+++ b/pkgs/by-name/dr/dropbox/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  buildFHSEnv,
+  writeScript,
+  makeDesktopItem,
+}:
+
+# Dropbox client to bootstrap installation.
+# The client is self-updating, so the actual version may be newer.
+let
+  version = "246.4.3513";
+  installer = "https://clientupdates.dropboxstatic.com/dbx-releng/client/dropbox-lnx.x86_64-${version}.tar.gz";
+
+  desktopItem = makeDesktopItem {
+    name = "dropbox";
+    exec = "dropbox";
+    comment = "Sync your files across computers and to the web";
+    desktopName = "Dropbox";
+    genericName = "File Synchronizer";
+    categories = [
+      "Network"
+      "FileTransfer"
+    ];
+    startupNotify = false;
+    icon = "dropbox";
+  };
+in
+
+buildFHSEnv {
+  inherit version;
+  pname = "dropbox";
+
+  # The dropbox-cli command `dropbox start` starts the dropbox daemon in a
+  # separate session, and wants the daemon to outlive the launcher.  Enabling
+  # `--die-with-parent` defeats this and causes the daemon to exit when
+  # dropbox-cli exits.
+  dieWithParent = false;
+
+  # dropbox-cli (i.e. nautilus-dropbox) needs the PID to confirm dropbox is running.
+  # Dropbox's internal limit-to-one-instance check also relies on the PID.
+  unsharePid = false;
+
+  targetPkgs =
+    pkgs: with pkgs; [
+      libice
+      libsm
+      libx11
+      libxcomposite
+      libxdamage
+      libxext
+      libxfixes
+      libxrender
+      libxmu
+      libxxf86vm
+      libGL
+      libxcb
+      xkeyboard-config
+      curl
+      dbus
+      firefox-bin
+      fontconfig
+      freetype
+      gcc
+      glib
+      gnutar
+      gtk3
+      libxml2
+      libxslt
+      procps
+      zlib
+      libgbm
+      libxshmfence
+      libpthread-stubs
+      libappindicator
+    ];
+
+  extraInstallCommands = ''
+    mkdir -p "$out/share/applications"
+    cp "${desktopItem}/share/applications/"* $out/share/applications
+  '';
+
+  runScript = writeScript "install-and-start-dropbox" ''
+    export BROWSER=firefox
+
+    set -e
+
+    do_install=
+    if ! [ -d "$HOME/.dropbox-dist" ]; then
+        do_install=1
+    else
+        installed_version=$(cat "$HOME/.dropbox-dist/VERSION")
+        latest_version=$(printf "${version}\n$installed_version\n" | sort -rV | head -n 1)
+        if [ "x$installed_version" != "x$latest_version" ]; then
+            do_install=1
+        fi
+    fi
+
+    if [ -n "$do_install" ]; then
+        installer=$(mktemp)
+        # Dropbox is not installed.
+        # Download and unpack the client. If a newer version is available,
+        # the client will update itself when run.
+        curl '${installer}' >"$installer"
+        pkill dropbox || true
+        rm -fr "$HOME/.dropbox-dist"
+        tar -C "$HOME" -x -z -f "$installer"
+        rm "$installer"
+    fi
+
+    exec "$HOME/.dropbox-dist/dropboxd" "$@"
+  '';
+
+  meta = {
+    description = "Online stored folders (daemon version)";
+    homepage = "https://www.dropbox.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ttuegel ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "dropbox";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d45f9ebcac8..ab7b7d9a0127 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9882,10 +9882,6 @@ with pkgs;
     })
   );
 
-  dropbox = callPackage ../applications/networking/dropbox { };
-
-  dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
-
   maestral = with python3Packages; toPythonApplication maestral;
 
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
