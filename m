From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dogtail: 0.9.11 -> 2.0.1
Date: Fri, 27 Mar 2026 11:11:35 +0000
Message-ID: <504020.patch.da0eb6f7450a@nixpkgs.nixlore.dev>
In-Reply-To: <504020@nixpkgs.nixlore.dev>
References: <504020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504020/commits/da0eb6f7450a41b8e281452649a93abcccee72ab
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../dogtail/0001-nixos-support.patch          |  56 +++++++++
 .../python-modules/dogtail/default.nix        | 107 +++++++++++-------
 .../python-modules/dogtail/nix-support.patch  |  35 ------
 3 files changed, 119 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/development/python-modules/dogtail/0001-nixos-support.patch
 delete mode 100644 pkgs/development/python-modules/dogtail/nix-support.patch

diff --git a/pkgs/development/python-modules/dogtail/0001-nixos-support.patch b/pkgs/development/python-modules/dogtail/0001-nixos-support.patch
new file mode 100644
index 000000000000..ee4b90291dcb
--- /dev/null
+++ b/pkgs/development/python-modules/dogtail/0001-nixos-support.patch
@@ -0,0 +1,56 @@
+From 9c9581aefeb8b1d8e1c664a588867d9e0df675c6 Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Thu, 26 Mar 2026 21:21:25 +0530
+Subject: [PATCH] nixos support
+
+Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
+---
+ dogtail/distro.py | 18 ++++++++++++++++++
+ 1 file changed, 18 insertions(+)
+
+diff --git a/dogtail/distro.py b/dogtail/distro.py
+index d5c09ad..c70932e 100644
+--- a/dogtail/distro.py
++++ b/dogtail/distro.py
+@@ -353,6 +353,15 @@ class _SolarisPackageDb(PackageDb):
+     # module.
+ 
+ 
++class _NixOSPackageDb(PackageDb):  # pragma: no cover
++    """
++    NixOS Package Database Implementation.
++    """
++
++    def __init__(self):
++        super().__init__()
++
++
+ class JhBuildPackageDb(PackageDb):
+     """
+     JH Build Package Database Implementation.
+@@ -570,6 +579,11 @@ class Solaris(Distro):  # pragma: no cover
+         self.package_database = _SolarisPackageDb()
+ 
+ 
++class NixOS(Distro):  # pragma: no cover
++    def __init__(self) -> None:
++        self.package_database = _NixOSPackageDb()
++
++
+ class JHBuild(Distro):  # pragma: no cover
+     """
+     Defining JHBuild Distribution.
+@@ -633,6 +647,10 @@ def detect_distribution():
+             re.match(".*Solaris", open("/etc/release", encoding="utf-8").readline()):
+         distribution_detection = Solaris()
+ 
++    elif os.path.exists("/etc/os-release") and \
++            re.match(".*NixOS", open("/etc/os-release", encoding="utf-8").readline()):
++        distribution_detection = NixOS()
++
+     elif os.path.exists("/etc/os-release") and \
+             re.match(".*GNOME-Continuous", open("/etc/os-release",  encoding="utf-8").readline()):
+         distribution_detection = GnomeContinuous()
+-- 
+2.53.0
+
diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 426399a703c1..4a5afb870f68 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -1,81 +1,100 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitLab,
+
   python,
-  pygobject3,
-  pyatspi,
-  pycairo,
+
   at-spi2-core,
   gobject-introspection,
   gtk3,
-  gsettings-desktop-schemas,
-  fetchurl,
+  pyatspi,
+  pycairo,
+  pygobject3,
+  setuptools,
+  setuptools-scm,
+
+  packaging,
+  psutil,
+
   dbus,
-  xvfb-run,
+  gsettings-desktop-schemas,
   wrapGAppsHook3,
-  # , fetchPypi
+  writableTmpDirAsHomeHook,
+  xvfb-run,
+
+  callPackage,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "dogtail";
-  version = "0.9.11";
-  format = "setuptools";
+  version = "2.0.1";
+  pyproject = true;
 
   outputs = [
     "out"
     "dev"
   ];
 
-  # https://gitlab.com/dogtail/dogtail/issues/1
-  # src = fetchPypi {
-  #   inherit pname version;
-  #   sha256 = "0p5wfssvzr9w0bvhllzbbd8fnp4cca2qxcpcsc33dchrmh5n552x";
-  # };
-  src = fetchurl {
-    url = "https://gitlab.com/dogtail/dogtail/raw/released/dogtail-0.9.10.tar.gz";
-    hash = "sha256-EGyxYopupfXPYtTL9mm9ujZorvh8AGaNXVKBPWsGy3c=";
+  src = fetchFromGitLab {
+    owner = "dogtail";
+    repo = "dogtail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+mtof4KFhybLjoQ2pMindZJt2rNxSbtgGl9wJQahMYI=";
   };
 
-  patches = [ ./nix-support.patch ];
+  patches = [ ./0001-nixos-support.patch ];
+
+  postPatch = ''
+    # some custom configure command, not helpful for nix build
+    rm -f configure
+    # logs say `Not loading module "atk-bridge": The functionality is provided by GTK natively. Please try to not load it`
+    sed -i 's/"gail:atk-bridge"/""/g' dogtail/utils.py
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    pyatspi
+    pycairo
+    pygobject3
+  ];
 
   nativeBuildInputs = [
     gobject-introspection
-    dbus
-    xvfb-run
     wrapGAppsHook3
-  ]; # for setup hooks
+  ];
+
   propagatedBuildInputs = [
+    packaging
+    psutil
+
     at-spi2-core
     gtk3
-    pygobject3
-    pyatspi
-    pycairo
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS
-    # export NO_AT_BRIDGE=1
-    gsettings set org.gnome.desktop.interface toolkit-accessibility true
-    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      ${python.interpreter} nix_run_setup test
-    runHook postCheck
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
+  makeWrapperArgs = [
+    "--prefix"
+    "GI_TYPELIB_PATH"
+    ":"
+    "${lib.makeSearchPath "lib/girepository-1.0" finalAttrs.propagatedBuildInputs}"
+  ];
 
-  # TODO: Tests require accessibility
+  # Tests require accessibility etc.
+  # do it in a vm
   doCheck = false;
 
+  passthru.tests = callPackage ./tests { };
+
   meta = {
     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
     homepage = "https://gitlab.com/dogtail/dogtail";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "dogtail-headless";
     maintainers = [ ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/development/python-modules/dogtail/nix-support.patch b/pkgs/development/python-modules/dogtail/nix-support.patch
deleted file mode 100644
index e8a65bbc87be..000000000000
--- a/pkgs/development/python-modules/dogtail/nix-support.patch
+++ /dev/null
@@ -1,35 +0,0 @@
---- a/dogtail/distro.py
-+++ b/dogtail/distro.py
-@@ -233,6 +233,11 @@
-         PackageDb.__init__(self)
- 
- 
-+class _NixPackageDb(PackageDb):  # pragma: no cover
-+    def __init__(self):
-+        PackageDb.__init__(self)
-+
-+
- class JhBuildPackageDb(PackageDb):  # pragma: no cover
-     def __init__(self):
-         PackageDb.__init__(self)
-@@ -324,6 +329,11 @@
-         self.packageDb = _SolarisPackageDb()
- 
- 
-+class Nix(Distro):  # pragma: no cover
-+    def __init__(self):
-+        self.packageDb = _NixPackageDb()
-+
-+
- class JHBuild(Distro):  # pragma: no cover
-     def __init__(self):
-         self.packageDb = JhBuildPackageDb()
-@@ -358,6 +368,8 @@
-     elif os.path.exists("/etc/release") and \
-             re.match(".*Solaris", open("/etc/release").readline()):  # pragma: no cover
-         distro = Solaris()  # pragma: no cover
-+    elif os.path.exists("/nix/store"):  # pragma: no cover
-+        distro = Nix()  # pragma: no cover
-     elif os.path.exists("/etc/os-release") and \
-             re.match(".*GNOME-Continuous", open("/etc/os-release").readline()):  # pragma: no cover
-         distro = GnomeContinuous()  # pragma: no cover
