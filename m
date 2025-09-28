From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] wip
Date: Sun, 28 Sep 2025 16:08:00 +0000
Message-ID: <446934.patch.969bde00440a@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/969bde00440a9be122722b1dba8185f351665c60
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogtail/default.nix        | 46 ++++++++++++-------
 .../python-modules/dogtail/nix-support.patch  | 42 ++++++++---------
 2 files changed, 50 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index e747ae8aa262..f3921fb7b62d 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  python3,
+  python,
   pygobject3,
   pyatspi,
   pycairo,
@@ -14,15 +14,12 @@
   xvfb-run,
   wrapGAppsHook3,
   fetchPypi,
-  gnome-ponytail-daemon,
-  glib,
-  setuptools
 }:
 
 buildPythonPackage rec {
   pname = "dogtail";
   version = "1.0.7";
-  pyproject = true;
+  format = "setuptools";
 
   outputs = [
     "out"
@@ -34,24 +31,41 @@ buildPythonPackage rec {
     sha256 = "sha256-VURwc8li710YRdEZcuIayVeSQEkN6CtON3C5qMOk+zs=";
   };
 
+  patches = [ ./nix-support.patch ];
+
   nativeBuildInputs = [
     gobject-introspection
+    dbus
+    xvfb-run
     wrapGAppsHook3
-    setuptools
-  ];
-
-  buildInputs = [
+  ]; # for setup hooks
+  propagatedBuildInputs = [
+    at-spi2-core
     gtk3
-    glib
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
     pygobject3
+    pyatspi
+    pycairo
   ];
 
-  strictDeps = false; # broken with gobject-introspection setup hook https://github.com/NixOS/nixpkgs/issues/56943
-  doCheck = false; # why?
-  
+  checkPhase = ''
+    runHook preCheck
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS
+    # export NO_AT_BRIDGE=1
+    gsettings set org.gnome.desktop.interface toolkit-accessibility true
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus}/share/dbus-1/session.conf \
+      ${python.interpreter} nix_run_setup test
+    runHook postCheck
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  # TODO: Tests require accessibility
+  doCheck = false;
 
   meta = {
     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
diff --git a/pkgs/development/python-modules/dogtail/nix-support.patch b/pkgs/development/python-modules/dogtail/nix-support.patch
index e8a65bbc87be..63270485378e 100644
--- a/pkgs/development/python-modules/dogtail/nix-support.patch
+++ b/pkgs/development/python-modules/dogtail/nix-support.patch
@@ -1,35 +1,33 @@
+diff --git a/dogtail/distro.py b/dogtail/distro.py
+index 9533ed8..d931ab7 100644
 --- a/dogtail/distro.py
 +++ b/dogtail/distro.py
-@@ -233,6 +233,11 @@
-         PackageDb.__init__(self)
- 
+@@ -340,6 +340,9 @@ class _ArchPackageDb(PackageDb):
+         deps = self._pacman("d", packageName)
+         return [d for d in deps.split() if d != "None"]
  
 +class _NixPackageDb(PackageDb):  # pragma: no cover
 +    def __init__(self):
 +        PackageDb.__init__(self)
-+
-+
- class JhBuildPackageDb(PackageDb):  # pragma: no cover
-     def __init__(self):
-         PackageDb.__init__(self)
-@@ -324,6 +329,11 @@
-         self.packageDb = _SolarisPackageDb()
  
+ class Distro:
+     """
+@@ -409,6 +412,9 @@ class Arch(Distro):  # pragma: no cover
+     def __init__(self):
+         self.packageDb = _ArchPackageDb()
  
 +class Nix(Distro):  # pragma: no cover
 +    def __init__(self):
 +        self.packageDb = _NixPackageDb()
-+
-+
- class JHBuild(Distro):  # pragma: no cover
-     def __init__(self):
-         self.packageDb = JhBuildPackageDb()
-@@ -358,6 +368,8 @@
-     elif os.path.exists("/etc/release") and \
-             re.match(".*Solaris", open("/etc/release").readline()):  # pragma: no cover
-         distro = Solaris()  # pragma: no cover
+ 
+ def detectDistro():  # pragma: no cover
+     logger.log("Detecting distribution:", newline=False)
+@@ -440,6 +446,8 @@ def detectDistro():  # pragma: no cover
+     elif os.path.exists("/etc/os-release") and \
+             re.match(".*GNOME-Continuous", open("/etc/os-release").readline()):
+         distro = GnomeContinuous()
 +    elif os.path.exists("/nix/store"):  # pragma: no cover
 +        distro = Nix()  # pragma: no cover
-     elif os.path.exists("/etc/os-release") and \
-             re.match(".*GNOME-Continuous", open("/etc/os-release").readline()):  # pragma: no cover
-         distro = GnomeContinuous()  # pragma: no cover
+     else:
+         raise DistributionNotSupportedError("Unknown")
+     
\ No newline at end of file
