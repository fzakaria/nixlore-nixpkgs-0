From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/52] mate.mate-common: move to top-level
Date: Sun, 08 Feb 2026 21:25:00 +0000
Message-ID: <488488.patch.456ef1e40098@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/456ef1e40098a201bde6cf4abffc43fd1e80e740
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-common/package.nix    | 32 ++++++++++++++++++++++
 pkgs/desktops/mate/default.nix             |  2 +-
 pkgs/desktops/mate/mate-common/default.nix | 32 ----------------------
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-common/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-common/default.nix

diff --git a/pkgs/by-name/ma/mate-common/package.nix b/pkgs/by-name/ma/mate-common/package.nix
new file mode 100644
index 000000000000..9d0a13a84cc9
--- /dev/null
+++ b/pkgs/by-name/ma/mate-common/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mate-common";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-common-${finalAttrs.version}.tar.xz";
+    sha256 = "QrfCzuJo9x1+HBrU9pvNoOzWVXipZyIYfGt2N40mugo=";
+  };
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-common";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Common files for development of MATE packages";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 746f74f1c396..a0ac1919356d 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-common = callPackage ./mate-common { };
       mate-control-center = callPackage ./mate-control-center { };
       mate-desktop = callPackage ./mate-desktop { };
       mate-gsettings-overrides = callPackage ./mate-gsettings-overrides { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-applets = lib.warnOnInstantiate "‘mate.mate-applets’ was moved to top-level. Please use ‘pkgs.mate-applets’ directly" pkgs.mate-applets; # Added on 2026-02-08
   mate-backgrounds = lib.warnOnInstantiate "‘mate.mate-backgrounds’ was moved to top-level. Please use ‘pkgs.mate-backgrounds’ directly" pkgs.mate-backgrounds; # Added on 2026-02-08
   mate-calc = lib.warnOnInstantiate "‘mate.mate-calc’ was moved to top-level. Please use ‘pkgs.mate-calc’ directly" pkgs.mate-calc; # Added on 2026-02-08
+  mate-common = lib.warnOnInstantiate "‘mate.mate-common’ was moved to top-level. Please use ‘pkgs.mate-common’ directly" pkgs.mate-common; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-common/default.nix b/pkgs/desktops/mate/mate-common/default.nix
deleted file mode 100644
index 9d0a13a84cc9..000000000000
--- a/pkgs/desktops/mate/mate-common/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "mate-common";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-common-${finalAttrs.version}.tar.xz";
-    sha256 = "QrfCzuJo9x1+HBrU9pvNoOzWVXipZyIYfGt2N40mugo=";
-  };
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-common";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Common files for development of MATE packages";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
