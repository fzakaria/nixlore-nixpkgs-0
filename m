From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/38] cpupower-gui: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:53 +0000
Message-ID: <532002.patch.059fdf48da58@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/059fdf48da58801b190c208beb09ef0d97a9b983
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b219f4aca472522ea2aa169c68c6c5f88ddfdfb)
---
 pkgs/by-name/cp/cpupower-gui/package.nix      | 102 ++++++++++++++++++
 .../linux/cpupower-gui/default.nix            | 102 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 102 insertions(+), 104 deletions(-)
 create mode 100644 pkgs/by-name/cp/cpupower-gui/package.nix
 delete mode 100644 pkgs/os-specific/linux/cpupower-gui/default.nix

diff --git a/pkgs/by-name/cp/cpupower-gui/package.nix b/pkgs/by-name/cp/cpupower-gui/package.nix
new file mode 100644
index 000000000000..b823fdb21359
--- /dev/null
+++ b/pkgs/by-name/cp/cpupower-gui/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+  appstream-glib,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gobject-introspection,
+  gtk3,
+  hicolor-icon-theme,
+  libappindicator,
+  libhandy,
+  meson,
+  pkg-config,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cpupower-gui";
+  version = "1.0.0";
+
+  # This packages doesn't have a setup.py
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "vagnum08";
+    repo = "cpupower-gui";
+    tag = "v${version}";
+    sha256 = "05lvpi3wgyi741sd8lgcslj8i7yi3wz7jwl7ca3y539y50hwrdas";
+  };
+
+  patches = [
+    # Fix build with 0.61, can be removed on next update
+    # https://hydra.nixos.org/build/171052557/nixlog/1
+    (fetchpatch {
+      url = "https://github.com/vagnum08/cpupower-gui/commit/97f8ac02fe33e412b59d3f3968c16a217753e74b.patch";
+      sha256 = "XYnpm03kq8JLMjAT73BMCJWlzz40IAuHESm715VV6G0=";
+    })
+    # Fixes https://github.com/vagnum08/cpupower-gui/issues/86
+    (fetchpatch {
+      url = "https://github.com/vagnum08/cpupower-gui/commit/22ea668aa4ecf848149ea4c150aa840a25dc6ff8.patch";
+      sha256 = "sha256-Mri7Af1Y79lt2pvZl4DQSvrqSLIJLIjzyXwMPFEbGVI=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils # needed for update-desktop-database
+    gettext
+    glib # needed for glib-compile-schemas
+    gobject-introspection # need for gtk namespace to be available
+    hicolor-icon-theme # needed for postinstall script
+    meson
+    python3Packages.ninja # TODO: maybe swap out for the non-python package
+    pkg-config
+    wrapGAppsHook3
+    python3Packages.dbus-python
+    libappindicator
+    python3Packages.pygobject3
+    python3Packages.pyxdg
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libhandy
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.dbus-python
+    libappindicator
+    python3Packages.pygobject3
+    python3Packages.pyxdg
+  ];
+
+  mesonFlags = [
+    "-Dsystemddir=${placeholder "out"}/lib/systemd"
+  ];
+
+  preConfigure = ''
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  strictDeps = false;
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  postFixup = ''
+    wrapPythonProgramsIn $out/lib "$out $propagatedBuildInputs"
+  '';
+
+  meta = {
+    description = "Change the frequency limits of your cpu and its governor";
+    mainProgram = "cpupower-gui";
+    homepage = "https://github.com/vagnum08/cpupower-gui/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ unode ];
+  };
+}
diff --git a/pkgs/os-specific/linux/cpupower-gui/default.nix b/pkgs/os-specific/linux/cpupower-gui/default.nix
deleted file mode 100644
index b823fdb21359..000000000000
--- a/pkgs/os-specific/linux/cpupower-gui/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  fetchpatch,
-  appstream-glib,
-  desktop-file-utils,
-  gettext,
-  glib,
-  gobject-introspection,
-  gtk3,
-  hicolor-icon-theme,
-  libappindicator,
-  libhandy,
-  meson,
-  pkg-config,
-  wrapGAppsHook3,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "cpupower-gui";
-  version = "1.0.0";
-
-  # This packages doesn't have a setup.py
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "vagnum08";
-    repo = "cpupower-gui";
-    tag = "v${version}";
-    sha256 = "05lvpi3wgyi741sd8lgcslj8i7yi3wz7jwl7ca3y539y50hwrdas";
-  };
-
-  patches = [
-    # Fix build with 0.61, can be removed on next update
-    # https://hydra.nixos.org/build/171052557/nixlog/1
-    (fetchpatch {
-      url = "https://github.com/vagnum08/cpupower-gui/commit/97f8ac02fe33e412b59d3f3968c16a217753e74b.patch";
-      sha256 = "XYnpm03kq8JLMjAT73BMCJWlzz40IAuHESm715VV6G0=";
-    })
-    # Fixes https://github.com/vagnum08/cpupower-gui/issues/86
-    (fetchpatch {
-      url = "https://github.com/vagnum08/cpupower-gui/commit/22ea668aa4ecf848149ea4c150aa840a25dc6ff8.patch";
-      sha256 = "sha256-Mri7Af1Y79lt2pvZl4DQSvrqSLIJLIjzyXwMPFEbGVI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    appstream-glib
-    desktop-file-utils # needed for update-desktop-database
-    gettext
-    glib # needed for glib-compile-schemas
-    gobject-introspection # need for gtk namespace to be available
-    hicolor-icon-theme # needed for postinstall script
-    meson
-    python3Packages.ninja # TODO: maybe swap out for the non-python package
-    pkg-config
-    wrapGAppsHook3
-    python3Packages.dbus-python
-    libappindicator
-    python3Packages.pygobject3
-    python3Packages.pyxdg
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libhandy
-  ];
-
-  propagatedBuildInputs = [
-    python3Packages.dbus-python
-    libappindicator
-    python3Packages.pygobject3
-    python3Packages.pyxdg
-  ];
-
-  mesonFlags = [
-    "-Dsystemddir=${placeholder "out"}/lib/systemd"
-  ];
-
-  preConfigure = ''
-    patchShebangs build-aux/meson/postinstall.py
-  '';
-
-  strictDeps = false;
-  dontWrapGApps = true;
-
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
-
-  postFixup = ''
-    wrapPythonProgramsIn $out/lib "$out $propagatedBuildInputs"
-  '';
-
-  meta = {
-    description = "Change the frequency limits of your cpu and its governor";
-    mainProgram = "cpupower-gui";
-    homepage = "https://github.com/vagnum08/cpupower-gui/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ unode ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41b19343bcb7..24b244f42b49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8136,8 +8136,6 @@ with pkgs;
     // config.conky or { }
   );
 
-  cpupower-gui = callPackage ../os-specific/linux/cpupower-gui { };
-
   # Darwin package set
   #
   # Even though this is a set of packages not single package, use `callPackage`
