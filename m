From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/43] cpupower-gui: migrate to by-name
Date: Mon, 11 May 2026 22:15:57 +0000
Message-ID: <519173.patch.dc894ee13904@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/dc894ee139044c75e77d9de7f64afab0753a1292
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpupower-gui/package.nix      | 104 +++++++++++++++++
 .../linux/cpupower-gui/default.nix            | 108 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 104 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/cp/cpupower-gui/package.nix
 delete mode 100644 pkgs/os-specific/linux/cpupower-gui/default.nix

diff --git a/pkgs/by-name/cp/cpupower-gui/package.nix b/pkgs/by-name/cp/cpupower-gui/package.nix
new file mode 100644
index 000000000000..d2a377f1e7a6
--- /dev/null
+++ b/pkgs/by-name/cp/cpupower-gui/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  python3Packages,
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
+    python3Packages.ninja
+    pkg-config
+    wrapGAppsHook3
+
+    # Python packages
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
index 243bae936cf9..000000000000
--- a/pkgs/os-specific/linux/cpupower-gui/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  buildPythonApplication,
-  appstream-glib,
-  dbus-python,
-  desktop-file-utils,
-  gettext,
-  glib,
-  gobject-introspection,
-  gtk3,
-  hicolor-icon-theme,
-  libappindicator,
-  libhandy,
-  meson,
-  ninja,
-  pkg-config,
-  pygobject3,
-  pyxdg,
-  wrapGAppsHook3,
-}:
-
-buildPythonApplication rec {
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
-    ninja
-    pkg-config
-    wrapGAppsHook3
-
-    # Python packages
-    dbus-python
-    libappindicator
-    pygobject3
-    pyxdg
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libhandy
-  ];
-
-  propagatedBuildInputs = [
-    dbus-python
-    libappindicator
-    pygobject3
-    pyxdg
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
index 001f6d749e26..204a5f6e6393 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8213,10 +8213,6 @@ with pkgs;
     // config.conky or { }
   );
 
-  cpupower-gui = python3Packages.callPackage ../os-specific/linux/cpupower-gui {
-    inherit (pkgs) meson;
-  };
-
   # Darwin package set
   #
   # Even though this is a set of packages not single package, use `callPackage`
