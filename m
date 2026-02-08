From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/52] mate.mate-calc: move to top-level
Date: Sun, 08 Feb 2026 21:24:59 +0000
Message-ID: <488488.patch.0d1544b9d9a5@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/0d1544b9d9a59af21b2785a1735889aa325caa7b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-calc/package.nix    | 57 ++++++++++++++++++++++++
 pkgs/desktops/mate/default.nix           |  2 +-
 pkgs/desktops/mate/mate-calc/default.nix | 57 ------------------------
 3 files changed, 58 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-calc/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-calc/default.nix

diff --git a/pkgs/by-name/ma/mate-calc/package.nix b/pkgs/by-name/ma/mate-calc/package.nix
new file mode 100644
index 000000000000..3488fd4ba96f
--- /dev/null
+++ b/pkgs/by-name/ma/mate-calc/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  gtk3,
+  libmpc,
+  libxml2,
+  mpfr,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-calc";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-calc-${finalAttrs.version}.tar.xz";
+    sha256 = "gEsSXR4oZLHnSvgW2psquLGUcrmvl0Q37nNVraXmKPU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    itstool
+    libxml2 # xmllint
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libmpc
+    libxml2
+    mpfr
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-calc";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Calculator for the MATE desktop";
+    homepage = "https://mate-desktop.org";
+    license = [ lib.licenses.gpl2Plus ];
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index aabe7e7f7758..746f74f1c396 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-calc = callPackage ./mate-calc { };
       mate-common = callPackage ./mate-common { };
       mate-control-center = callPackage ./mate-control-center { };
       mate-desktop = callPackage ./mate-desktop { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   marco = lib.warnOnInstantiate "‘mate.marco’ was moved to top-level. Please use ‘pkgs.marco’ directly" pkgs.marco; # Added on 2026-02-08
   mate-applets = lib.warnOnInstantiate "‘mate.mate-applets’ was moved to top-level. Please use ‘pkgs.mate-applets’ directly" pkgs.mate-applets; # Added on 2026-02-08
   mate-backgrounds = lib.warnOnInstantiate "‘mate.mate-backgrounds’ was moved to top-level. Please use ‘pkgs.mate-backgrounds’ directly" pkgs.mate-backgrounds; # Added on 2026-02-08
+  mate-calc = lib.warnOnInstantiate "‘mate.mate-calc’ was moved to top-level. Please use ‘pkgs.mate-calc’ directly" pkgs.mate-calc; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-calc/default.nix b/pkgs/desktops/mate/mate-calc/default.nix
deleted file mode 100644
index 3488fd4ba96f..000000000000
--- a/pkgs/desktops/mate/mate-calc/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  gtk3,
-  libmpc,
-  libxml2,
-  mpfr,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-calc";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-calc-${finalAttrs.version}.tar.xz";
-    sha256 = "gEsSXR4oZLHnSvgW2psquLGUcrmvl0Q37nNVraXmKPU=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    itstool
-    libxml2 # xmllint
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libmpc
-    libxml2
-    mpfr
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-calc";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Calculator for the MATE desktop";
-    homepage = "https://mate-desktop.org";
-    license = [ lib.licenses.gpl2Plus ];
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-})
