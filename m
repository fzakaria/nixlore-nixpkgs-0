From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqt3d: drop
Date: Mon, 12 Oct 2026 10:21:27 +0000
Message-ID: <573142.patch.1aa4a029410b@nixpkgs.nixlore.dev>
In-Reply-To: <573142@nixpkgs.nixlore.dev>
References: <573142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573142/commits/1aa4a029410be84084ace712a377eb62da9dabff
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqt3d/default.nix         | 71 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyqt3d/default.nix

diff --git a/pkgs/development/python-modules/pyqt3d/default.nix b/pkgs/development/python-modules/pyqt3d/default.nix
deleted file mode 100644
index 0d49d1e6d6b6..000000000000
--- a/pkgs/development/python-modules/pyqt3d/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pyqt5,
-  pyqt-builder,
-  python,
-  qt5,
-  setuptools,
-  sip,
-}:
-
-buildPythonPackage rec {
-  pname = "pyqt3d";
-  version = "5.15.7";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "PyQt3D";
-    inherit version;
-    hash = "sha256-6ng+tUbH2tLV6q+C6lBQ3eRSVamELgoddYSIHp4lqVE=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt5}/${python.sitePackages}/PyQt5/bindings\"]"
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  enableParallelBuilding = true;
-  # HACK: parallelize compilation of make calls within pyqt's setup.py
-  # pkgs/stdenv/generic/setup.sh doesn't set this for us because
-  # make gets called by python code and not its build phase
-  # format=pyproject means the pip-build-hook hook gets used to build this project
-  # pkgs/development/interpreters/python/hooks/pip-build-hook.sh
-  # does not use the enableParallelBuilding flag
-  preBuild = ''
-    export MAKEFLAGS+="''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
-  '';
-
-  dontWrapQtApps = true;
-
-  nativeBuildInputs = [
-    sip
-    qt5.qt3d
-    setuptools
-    pyqt-builder
-  ];
-
-  buildInputs = [ qt5.qt3d ];
-
-  propagatedBuildInputs = [ pyqt5 ];
-
-  dontConfigure = true;
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "PyQt5.Qt3DCore" ];
-
-  meta = {
-    description = "Python bindings for the Qt 3D framework";
-    homepage = "https://riverbankcomputing.com/";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ panicgh ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a9ecc5c495e1..59e70e943c80 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -571,6 +571,7 @@ mapAliases {
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
   pyqldb = throw "pyqldb has been removed, because the underlying service is reaching end of support"; # added 2025-07-30
+  pyqt3d = throw "'pyqt3d' has been removed because it was unmaintained upstream and broken"; # added 2026-10-12
   pyqt5-stubs = throw "'pyqt5-stubs' has been removed as it was unused and depended on vulnerable qt5 webengine"; # Added 2026-01-15
   pyqt5-webkit = throw "'pyqt5-webkit' has been removed as it depended on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   pyqt5_sip = throw "'pyqt5_sip' has been renamed to/replaced by 'pyqt5-sip'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..ff6878e87c71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15971,8 +15971,6 @@ self: super: with self; {
 
   pyqt-builder = callPackage ../development/python-modules/pyqt-builder { };
 
-  pyqt3d = callPackage ../development/python-modules/pyqt3d { };
-
   pyqt5 = callPackage ../development/python-modules/pyqt/5.x.nix { inherit (pkgs) mesa; };
 
   pyqt5-multimedia = self.pyqt5.override { withMultimedia = true; };
