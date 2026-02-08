From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/52] mate.python-caja: move to top-level
Date: Sun, 08 Feb 2026 21:25:26 +0000
Message-ID: <488488.patch.298eafcfd1a5@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/298eafcfd1a5b35dfab09cf86ecea715f16d6a38
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/python-caja/package.nix    | 52 ++++++++++++++++++++++
 pkgs/desktops/mate/default.nix             |  3 +-
 pkgs/desktops/mate/python-caja/default.nix | 52 ----------------------
 3 files changed, 53 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/py/python-caja/package.nix
 delete mode 100644 pkgs/desktops/mate/python-caja/default.nix

diff --git a/pkgs/by-name/py/python-caja/package.nix b/pkgs/by-name/py/python-caja/package.nix
new file mode 100644
index 000000000000..b06000ba2e13
--- /dev/null
+++ b/pkgs/by-name/py/python-caja/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  caja,
+  gtk3,
+  python3Packages,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "python-caja";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/python-caja-${finalAttrs.version}.tar.xz";
+    sha256 = "sFbCOdvf4z7QzIQx+zUAqTj3h7Weh19f+TV4umb2gNY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    python3Packages.wrapPython
+  ];
+
+  buildInputs = [
+    caja
+    gtk3
+    python3Packages.python
+    python3Packages.pygobject3
+  ];
+
+  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/python-caja";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Python binding for Caja components";
+    homepage = "https://github.com/mate-desktop/python-caja";
+    license = [ lib.licenses.gpl2Plus ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index ceb96c744687..52a55880c9fa 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,8 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      python-caja = callPackage ./python-caja { };
-
       # Caja and mate-panel are managed in NixOS module.
       basePackages = [
         libmatekbd
@@ -128,4 +126,5 @@ lib.makeScope pkgs.newScope packages
   mate-wayland-session = lib.warnOnInstantiate "‘mate.mate-wayland-session’ was moved to top-level. Please use ‘pkgs.mate-wayland-session’ directly" pkgs.mate-wayland-session; # Added on 2026-02-08
   mozo = lib.warnOnInstantiate "‘mate.mozo’ was moved to top-level. Please use ‘pkgs.mozo’ directly" pkgs.mozo; # Added on 2026-02-08
   pluma = lib.warnOnInstantiate "‘mate.pluma’ was moved to top-level. Please use ‘pkgs.pluma’ directly" pkgs.pluma; # Added on 2026-02-08
+  python-caja = lib.warnOnInstantiate "‘mate.python-caja’ was moved to top-level. Please use ‘pkgs.python-caja’ directly" pkgs.python-caja; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/python-caja/default.nix b/pkgs/desktops/mate/python-caja/default.nix
deleted file mode 100644
index b06000ba2e13..000000000000
--- a/pkgs/desktops/mate/python-caja/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  caja,
-  gtk3,
-  python3Packages,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "python-caja";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/python-caja-${finalAttrs.version}.tar.xz";
-    sha256 = "sFbCOdvf4z7QzIQx+zUAqTj3h7Weh19f+TV4umb2gNY=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    python3Packages.wrapPython
-  ];
-
-  buildInputs = [
-    caja
-    gtk3
-    python3Packages.python
-    python3Packages.pygobject3
-  ];
-
-  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/python-caja";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Python binding for Caja components";
-    homepage = "https://github.com/mate-desktop/python-caja";
-    license = [ lib.licenses.gpl2Plus ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
