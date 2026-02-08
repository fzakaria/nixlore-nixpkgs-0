From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/52] mate.caja-dropbox: move to top-level
Date: Sun, 08 Feb 2026 21:25:27 +0000
Message-ID: <488488.patch.1d9e1f5049b8@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/1d9e1f5049b80e705974a6cd900114dfcbb971ec
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/caja-dropbox/fix-cli-paths.patch       | 11 +++
 pkgs/by-name/ca/caja-dropbox/package.nix      | 76 +++++++++++++++++++
 pkgs/desktops/mate/caja-dropbox/default.nix   | 76 -------------------
 .../mate/caja-dropbox/fix-cli-paths.patch     | 11 ---
 pkgs/desktops/mate/default.nix                |  2 +-
 5 files changed, 88 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/ca/caja-dropbox/fix-cli-paths.patch
 create mode 100644 pkgs/by-name/ca/caja-dropbox/package.nix
 delete mode 100644 pkgs/desktops/mate/caja-dropbox/default.nix
 delete mode 100644 pkgs/desktops/mate/caja-dropbox/fix-cli-paths.patch

diff --git a/pkgs/by-name/ca/caja-dropbox/fix-cli-paths.patch b/pkgs/by-name/ca/caja-dropbox/fix-cli-paths.patch
new file mode 100644
index 000000000000..de591f493f6f
--- /dev/null
+++ b/pkgs/by-name/ca/caja-dropbox/fix-cli-paths.patch
@@ -0,0 +1,11 @@
+--- a/caja-dropbox.in
++++ b/caja-dropbox.in
+@@ -70,7 +70,7 @@ DOWNLOADING = "Downloading Dropbox... %d%%"
+ UNPACKING = "Unpacking Dropbox... %d%%"
+
+ PARENT_DIR = os.path.expanduser("~")
+-DROPBOXD_PATH = "%s/.dropbox-dist/dropboxd" % PARENT_DIR
++DROPBOXD_PATH = "@dropboxd@"
+ DESKTOP_FILE = "@DESKTOP_FILE_DIR@/caja-dropbox.desktop"
+
+ enc = locale.getpreferredencoding()
diff --git a/pkgs/by-name/ca/caja-dropbox/package.nix b/pkgs/by-name/ca/caja-dropbox/package.nix
new file mode 100644
index 000000000000..e6e999fad8ff
--- /dev/null
+++ b/pkgs/by-name/ca/caja-dropbox/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  replaceVars,
+  pkg-config,
+  gobject-introspection,
+  gdk-pixbuf,
+  caja,
+  gtk3,
+  python3,
+  dropbox,
+  gitUpdater,
+}:
+
+let
+  dropboxd = "${dropbox}/bin/dropbox";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "caja-dropbox";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/caja-dropbox-${finalAttrs.version}.tar.xz";
+    sha256 = "t0w4qZQlS9PPfLxxK8LsdRagypQqpleFJs29aqYgGWM=";
+  };
+
+  patches = [
+    (replaceVars ./fix-cli-paths.patch {
+      inherit dropboxd;
+      # patch context
+      DESKTOP_FILE_DIR = null;
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gobject-introspection
+    gdk-pixbuf
+    (python3.withPackages (
+      ps: with ps; [
+        docutils
+        pygobject3
+      ]
+    ))
+  ];
+
+  buildInputs = [
+    caja
+    gtk3
+    python3
+  ];
+
+  configureFlags = [ "--with-caja-extension-dir=$$out/lib/caja/extensions-2.0" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/caja-dropbox";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Dropbox extension for Caja file manager";
+    homepage = "https://github.com/mate-desktop/caja-dropbox";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc-by-nd-30
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/caja-dropbox/default.nix b/pkgs/desktops/mate/caja-dropbox/default.nix
deleted file mode 100644
index e6e999fad8ff..000000000000
--- a/pkgs/desktops/mate/caja-dropbox/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  replaceVars,
-  pkg-config,
-  gobject-introspection,
-  gdk-pixbuf,
-  caja,
-  gtk3,
-  python3,
-  dropbox,
-  gitUpdater,
-}:
-
-let
-  dropboxd = "${dropbox}/bin/dropbox";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "caja-dropbox";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/caja-dropbox-${finalAttrs.version}.tar.xz";
-    sha256 = "t0w4qZQlS9PPfLxxK8LsdRagypQqpleFJs29aqYgGWM=";
-  };
-
-  patches = [
-    (replaceVars ./fix-cli-paths.patch {
-      inherit dropboxd;
-      # patch context
-      DESKTOP_FILE_DIR = null;
-    })
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    gobject-introspection
-    gdk-pixbuf
-    (python3.withPackages (
-      ps: with ps; [
-        docutils
-        pygobject3
-      ]
-    ))
-  ];
-
-  buildInputs = [
-    caja
-    gtk3
-    python3
-  ];
-
-  configureFlags = [ "--with-caja-extension-dir=$$out/lib/caja/extensions-2.0" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/caja-dropbox";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Dropbox extension for Caja file manager";
-    homepage = "https://github.com/mate-desktop/caja-dropbox";
-    license = with lib.licenses; [
-      gpl3Plus
-      cc-by-nd-30
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
diff --git a/pkgs/desktops/mate/caja-dropbox/fix-cli-paths.patch b/pkgs/desktops/mate/caja-dropbox/fix-cli-paths.patch
deleted file mode 100644
index de591f493f6f..000000000000
--- a/pkgs/desktops/mate/caja-dropbox/fix-cli-paths.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/caja-dropbox.in
-+++ b/caja-dropbox.in
-@@ -70,7 +70,7 @@ DOWNLOADING = "Downloading Dropbox... %d%%"
- UNPACKING = "Unpacking Dropbox... %d%%"
-
- PARENT_DIR = os.path.expanduser("~")
--DROPBOXD_PATH = "%s/.dropbox-dist/dropboxd" % PARENT_DIR
-+DROPBOXD_PATH = "@dropboxd@"
- DESKTOP_FILE = "@DESKTOP_FILE_DIR@/caja-dropbox.desktop"
-
- enc = locale.getpreferredencoding()
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 52a55880c9fa..d80422f66777 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -22,7 +22,6 @@ let
         };
 
       caja = callPackage ./caja { };
-      caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
       mate-panel = callPackage ./mate-panel { };
@@ -127,4 +126,5 @@ lib.makeScope pkgs.newScope packages
   mozo = lib.warnOnInstantiate "‘mate.mozo’ was moved to top-level. Please use ‘pkgs.mozo’ directly" pkgs.mozo; # Added on 2026-02-08
   pluma = lib.warnOnInstantiate "‘mate.pluma’ was moved to top-level. Please use ‘pkgs.pluma’ directly" pkgs.pluma; # Added on 2026-02-08
   python-caja = lib.warnOnInstantiate "‘mate.python-caja’ was moved to top-level. Please use ‘pkgs.python-caja’ directly" pkgs.python-caja; # Added on 2026-02-08
+  caja-dropbox = lib.warnOnInstantiate "‘mate.caja-dropbox’ was moved to top-level. Please use ‘pkgs.caja-dropbox’ directly" pkgs.caja-dropbox; # Added on 2026-02-08
 }
