From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/52] mate.mozo: move to top-level
Date: Sun, 08 Feb 2026 21:25:24 +0000
Message-ID: <488488.patch.a064ee094c16@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/a064ee094c16ccf32e7316e506adf3a21fe6f1cb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozo/package.nix    | 60 +++++++++++++++++++++++++++++
 pkgs/desktops/mate/default.nix      |  2 +-
 pkgs/desktops/mate/mozo/default.nix | 60 -----------------------------
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/mo/mozo/package.nix
 delete mode 100644 pkgs/desktops/mate/mozo/default.nix

diff --git a/pkgs/by-name/mo/mozo/package.nix b/pkgs/by-name/mo/mozo/package.nix
new file mode 100644
index 000000000000..f90066f4e1fe
--- /dev/null
+++ b/pkgs/by-name/mo/mozo/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3,
+  fetchurl,
+  pkg-config,
+  gettext,
+  mate-menus,
+  gtk3,
+  glib,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gitUpdater,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "mozo";
+  version = "1.28.0";
+
+  pyproject = false;
+  doCheck = false;
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/mozo-${version}.tar.xz";
+    sha256 = "/piYT/1qqMNtBZS879ugPeObQtQeAHJRaAOE8870SSQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  propagatedBuildInputs = [
+    mate-menus
+    python3.pkgs.pygobject3
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mozo";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "MATE Desktop menu editor";
+    mainProgram = "mozo";
+    homepage = "https://github.com/mate-desktop/mozo";
+    license = with lib.licenses; [ lgpl2Plus ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+}
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 80c43633997d..b6de083d8ca6 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mozo = callPackage ./mozo { };
       pluma = callPackage ./pluma { };
       python-caja = callPackage ./python-caja { };
 
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-user-share = lib.warnOnInstantiate "‘mate.mate-user-share’ was moved to top-level. Please use ‘pkgs.mate-user-share’ directly" pkgs.mate-user-share; # Added on 2026-02-08
   mate-utils = lib.warnOnInstantiate "‘mate.mate-utils’ was moved to top-level. Please use ‘pkgs.mate-utils’ directly" pkgs.mate-utils; # Added on 2026-02-08
   mate-wayland-session = lib.warnOnInstantiate "‘mate.mate-wayland-session’ was moved to top-level. Please use ‘pkgs.mate-wayland-session’ directly" pkgs.mate-wayland-session; # Added on 2026-02-08
+  mozo = lib.warnOnInstantiate "‘mate.mozo’ was moved to top-level. Please use ‘pkgs.mozo’ directly" pkgs.mozo; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mozo/default.nix b/pkgs/desktops/mate/mozo/default.nix
deleted file mode 100644
index f90066f4e1fe..000000000000
--- a/pkgs/desktops/mate/mozo/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  python3,
-  fetchurl,
-  pkg-config,
-  gettext,
-  mate-menus,
-  gtk3,
-  glib,
-  wrapGAppsHook3,
-  gobject-introspection,
-  gitUpdater,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "mozo";
-  version = "1.28.0";
-
-  pyproject = false;
-  doCheck = false;
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/mozo-${version}.tar.xz";
-    sha256 = "/piYT/1qqMNtBZS879ugPeObQtQeAHJRaAOE8870SSQ=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    gobject-introspection
-    wrapGAppsHook3
-  ];
-
-  propagatedBuildInputs = [
-    mate-menus
-    python3.pkgs.pygobject3
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mozo";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "MATE Desktop menu editor";
-    mainProgram = "mozo";
-    homepage = "https://github.com/mate-desktop/mozo";
-    license = with lib.licenses; [ lgpl2Plus ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-}
