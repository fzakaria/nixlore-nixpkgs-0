From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python2-packages: move into resholve
Date: Sun, 03 May 2026 21:30:25 +0000
Message-ID: <516241.patch.2c87389c6f0d@nixpkgs.nixlore.dev>
In-Reply-To: <516241@nixpkgs.nixlore.dev>
References: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241/commits/2c87389c6f0d2833697834ea1a2003161562f12d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/passthrufun.nix       |  2 +-
 .../misc/resholve/python2-modules/README.md   |  7 ++
 .../bootstrapped-pip/default.nix              | 86 ++++++++++++++++++
 .../resholve/python2-modules/pip/default.nix  | 48 ++++++++++
 .../python2-modules/setuptools/default.nix    | 91 +++++++++++++++++++
 .../python2-modules/setuptools/tag-date.patch | 12 +++
 .../0001-tests-Rename-a-a-o-_-.py-_-.py.patch | 37 ++++++++
 .../python2-modules/wheel/default.nix         | 58 ++++++++++++
 .../misc/resholve/python2-packages.nix        | 17 ++++
 pkgs/development/python2-modules/README.md    |  7 --
 .../bootstrapped-pip/default.nix              | 86 ------------------
 .../python2-modules/pip/default.nix           | 48 ----------
 .../python2-modules/setuptools/default.nix    | 91 -------------------
 .../python2-modules/setuptools/tag-date.patch | 12 ---
 .../0001-tests-Rename-a-a-o-_-.py-_-.py.patch | 37 --------
 .../python2-modules/wheel/default.nix         | 58 ------------
 pkgs/top-level/python2-packages.nix           | 17 ----
 17 files changed, 357 insertions(+), 357 deletions(-)
 create mode 100644 pkgs/development/misc/resholve/python2-modules/README.md
 create mode 100644 pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix
 create mode 100644 pkgs/development/misc/resholve/python2-modules/pip/default.nix
 create mode 100644 pkgs/development/misc/resholve/python2-modules/setuptools/default.nix
 create mode 100644 pkgs/development/misc/resholve/python2-modules/setuptools/tag-date.patch
 create mode 100644 pkgs/development/misc/resholve/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
 create mode 100644 pkgs/development/misc/resholve/python2-modules/wheel/default.nix
 create mode 100644 pkgs/development/misc/resholve/python2-packages.nix
 delete mode 100644 pkgs/development/python2-modules/README.md
 delete mode 100644 pkgs/development/python2-modules/bootstrapped-pip/default.nix
 delete mode 100644 pkgs/development/python2-modules/pip/default.nix
 delete mode 100644 pkgs/development/python2-modules/setuptools/default.nix
 delete mode 100644 pkgs/development/python2-modules/setuptools/tag-date.patch
 delete mode 100644 pkgs/development/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
 delete mode 100644 pkgs/development/python2-modules/wheel/default.nix
 delete mode 100644 pkgs/top-level/python2-packages.nix

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index e302e9b6bdc0..1bb120cb8165 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -79,7 +79,7 @@ let
             keep = self: hooks self { };
             optionalExtensions = cond: as: lib.optionals cond as;
             pythonExtension = import ../../../top-level/python-packages.nix;
-            python2Extension = import ../../../top-level/python2-packages.nix;
+            python2Extension = import ../../misc/resholve/python2-packages.nix;
             extensions = lib.composeManyExtensions (
               [
                 hooks
diff --git a/pkgs/development/misc/resholve/python2-modules/README.md b/pkgs/development/misc/resholve/python2-modules/README.md
new file mode 100644
index 000000000000..97252d996691
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/README.md
@@ -0,0 +1,7 @@
+# Python 2 is Not Supported
+
+Packages, applications, and services based on Python 2 are no longer supported and are being removed. If you require a Python 2-based package, you can include that package in your own local repository.
+
+Some packages may continue to be maintained for internal use by Nixpkgs, but they should not be used by new public packages.
+
+For more details, see [Issue #201859](https://github.com/NixOS/nixpkgs/pull/201859).
diff --git a/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix b/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix
new file mode 100644
index 000000000000..112ec66578bb
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  python,
+  makeWrapper,
+  unzip,
+  pipInstallHook,
+  setuptoolsBuildHook,
+  wheel,
+  pip,
+  setuptools,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pip";
+  inherit (pip) version;
+  name = "${python.libPrefix}-bootstrapped-${pname}-${version}";
+
+  srcs = [
+    wheel.src
+    pip.src
+    setuptools.src
+  ];
+  sourceRoot = ".";
+
+  dontUseSetuptoolsBuild = true;
+  dontUsePipInstall = true;
+
+  # Should be propagatedNativeBuildInputs
+  propagatedBuildInputs = [
+    # Override to remove dependencies to prevent infinite recursion.
+    (pipInstallHook.override { pip = null; })
+    (setuptoolsBuildHook.override {
+      setuptools = null;
+      wheel = null;
+    })
+  ];
+
+  postPatch = ''
+    mkdir -p $out/bin
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+  buildInputs = [ python ];
+
+  dontBuild = true;
+
+  installPhase =
+    lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+      export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
+    ''
+    + ''
+      # Give folders a known name
+      mv pip* pip
+      mv setuptools* setuptools
+      mv wheel* wheel
+      # Set up PYTHONPATH:
+      # - pip and setuptools need to be in PYTHONPATH to install setuptools, wheel, and pip.
+      # - $out is where we are installing to and takes precedence, and is where wheel will end so we can install pip.
+      export PYTHONPATH="$out/${python.sitePackages}:$(pwd)/pip/src:$(pwd)/setuptools:$(pwd)/setuptools/pkg_resources:$PYTHONPATH"
+
+      echo "Building setuptools wheel..."
+      pushd setuptools
+      ${python.pythonOnBuildForHost.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
+      popd
+
+      echo "Building wheel wheel..."
+      pushd wheel
+      ${python.pythonOnBuildForHost.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
+      popd
+
+      echo "Building pip wheel..."
+      pushd pip
+      ${python.pythonOnBuildForHost.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
+      popd
+    '';
+
+  meta = {
+    description = "Version of pip used for bootstrapping";
+    license = lib.unique (pip.meta.license ++ setuptools.meta.license ++ wheel.meta.license);
+    homepage = pip.meta.homepage;
+  };
+}
diff --git a/pkgs/development/misc/resholve/python2-modules/pip/default.nix b/pkgs/development/misc/resholve/python2-modules/pip/default.nix
new file mode 100644
index 000000000000..31383a035c0f
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/pip/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  bootstrapped-pip,
+  fetchFromGitHub,
+  scripttest,
+  virtualenv,
+  pretend,
+}:
+
+buildPythonPackage rec {
+  pname = "pip";
+  version = "20.3.4";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = pname;
+    rev = version;
+    sha256 = "0hkhs9yc1cjdj1gn9wkycd3sy65c05q8k8rhqgsm5jbpksfssiwn";
+    name = "${pname}-${version}-source";
+  };
+
+  nativeBuildInputs = [ bootstrapped-pip ];
+
+  # pip detects that we already have bootstrapped_pip "installed", so we need
+  # to force it a little.
+  pipInstallFlags = [ "--ignore-installed" ];
+
+  nativeCheckInputs = [
+    scripttest
+    virtualenv
+    pretend
+  ];
+
+  # Pip wants pytest, but tests are not distributed
+  doCheck = false;
+
+  meta = {
+    description = "PyPA recommended tool for installing Python packages";
+    license = with lib.licenses; [ mit ];
+    homepage = "https://pip.pypa.io/";
+    knownVulnerabilities = [
+      "CVE-2021-28363"
+    ];
+    priority = 10;
+  };
+}
diff --git a/pkgs/development/misc/resholve/python2-modules/setuptools/default.nix b/pkgs/development/misc/resholve/python2-modules/setuptools/default.nix
new file mode 100644
index 000000000000..ec9ef6cd29d3
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/setuptools/default.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+  bootstrapped-pip,
+  lib,
+  pipInstallHook,
+  setuptoolsBuildHook,
+}:
+
+let
+  pname = "setuptools";
+  version = "44.0.0";
+
+  # Create an sdist of setuptools
+  sdist = stdenv.mkDerivation rec {
+    name = "${pname}-${version}-sdist.tar.gz";
+
+    src = fetchFromGitHub {
+      owner = "pypa";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "0z3q0qinyp1rmnxkw3y5f6nbsxhqlfq5k7skfrqa6ymb3zr009y1";
+      name = "${pname}-${version}-source";
+    };
+
+    patches = [
+      ./tag-date.patch
+    ];
+
+    buildPhase = ''
+      ${python.pythonOnBuildForHost.interpreter} bootstrap.py
+      ${python.pythonOnBuildForHost.interpreter} setup.py sdist --formats=gztar
+
+      # Here we untar the sdist and retar it in order to control the timestamps
+      # of all the files included
+      tar -xzf dist/${pname}-${version}.post0.tar.gz -C dist/
+      tar -czf dist/${name} -C dist/ --mtime="@$SOURCE_DATE_EPOCH" ${pname}-${version}.post0
+    '';
+
+    installPhase = ''
+      echo "Moving sdist..."
+      mv dist/${name} $out
+    '';
+  };
+in
+buildPythonPackage {
+  inherit pname version;
+  # Because of bootstrapping we don't use the setuptoolsBuildHook that comes with format="setuptools" directly.
+  # Instead, we override it to remove setuptools to avoid a circular dependency.
+  # The same is done for pip and the pipInstallHook.
+  format = "other";
+
+  src = sdist;
+
+  nativeBuildInputs = [
+    bootstrapped-pip
+    (pipInstallHook.override { pip = null; })
+    (setuptoolsBuildHook.override {
+      setuptools = null;
+      wheel = null;
+    })
+  ];
+
+  preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+    export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
+  '';
+
+  pipInstallFlags = [ "--ignore-installed" ];
+
+  # Adds setuptools to nativeBuildInputs causing infinite recursion.
+  catchConflicts = false;
+
+  # Requires pytest, causing infinite recursion.
+  doCheck = false;
+
+  meta = {
+    description = "Utilities to facilitate the installation of Python packages";
+    homepage = "https://pypi.org/project/setuptools/";
+    license = with lib.licenses; [
+      psfl
+      zpl20
+    ];
+    knownVulnerabilities = [
+      "CVE-2025-47273"
+    ];
+    platforms = python.meta.platforms;
+    priority = 10;
+  };
+}
diff --git a/pkgs/development/misc/resholve/python2-modules/setuptools/tag-date.patch b/pkgs/development/misc/resholve/python2-modules/setuptools/tag-date.patch
new file mode 100644
index 000000000000..441177a5d17e
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/setuptools/tag-date.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.cfg b/setup.cfg
+index f23714b6..8aaeb330 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -1,6 +1,6 @@
+ [egg_info]
+ tag_build = .post
+-tag_date = 1
++tag_date = 0
+
+ [aliases]
+ clean_egg_info = egg_info -Db ''
diff --git a/pkgs/development/misc/resholve/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch b/pkgs/development/misc/resholve/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
new file mode 100644
index 000000000000..93db54b0c6e6
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
@@ -0,0 +1,37 @@
+From 5879a4bbc34d1eb25e160b15b2f5a4f10eac6bd2 Mon Sep 17 00:00:00 2001
+From: toonn <toonn@toonn.io>
+Date: Mon, 13 Sep 2021 18:07:26 +0200
+Subject: [PATCH] =?UTF-8?q?tests:=20Rename=20a=CC=8Aa=CC=88o=CC=88=5F?=
+ =?UTF-8?q?=E6=97=A5=E6=9C=AC=E8=AA=9E.py=20=3D>=20=C3=A6=C9=90=C3=B8=5F?=
+ =?UTF-8?q?=E6=97=A5=E6=9C=AC=E5=83=B9.py?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+`åäö_日本語.py` normalizes differently in NFC and NFD normal forms. This
+means a hash generated for the source directory can differ depending on
+whether or not the filesystem is normalizing and which normal form it
+uses.
+
+By renaming the file to `æɐø_日本價.py` we avoid this issue by using a
+name that has the same encoding in each normal form.
+---
+ tests/test_bdist_wheel.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tests/test_bdist_wheel.py b/tests/test_bdist_wheel.py
+index 651c034..9b94ac8 100644
+--- a/tests/test_bdist_wheel.py
++++ b/tests/test_bdist_wheel.py
+@@ -58,7 +58,7 @@ def test_unicode_record(wheel_paths):
+     with ZipFile(path) as zf:
+         record = zf.read('unicode.dist-0.1.dist-info/RECORD')
+ 
+-    assert u'åäö_日本語.py'.encode('utf-8') in record
++    assert u'æɐø_日本價.py'.encode('utf-8') in record
+ 
+ 
+ def test_licenses_default(dummy_dist, monkeypatch, tmpdir):
+-- 
+2.17.2 (Apple Git-113)
+
diff --git a/pkgs/development/misc/resholve/python2-modules/wheel/default.nix b/pkgs/development/misc/resholve/python2-modules/wheel/default.nix
new file mode 100644
index 000000000000..de2fa27e9489
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-modules/wheel/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  bootstrapped-pip,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "wheel";
+  version = "0.37.1";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-JlTmUPY3yo/uROyd3nW1dJa23zbLhgQTwcmqZkPOrHs=";
+    name = "${pname}-${version}-source";
+    postFetch = ''
+      cd $out
+      mv tests/testdata/unicode.dist/unicodedist/åäö_日本語.py \
+        tests/testdata/unicode.dist/unicodedist/æɐø_日本價.py
+      patch -p1 < ${./0001-tests-Rename-a-a-o-_-.py-_-.py.patch}
+    '';
+  };
+
+  nativeBuildInputs = [
+    bootstrapped-pip
+    setuptools
+  ];
+
+  # No tests in archive
+  doCheck = false;
+  pythonImportsCheck = [ "wheel" ];
+
+  # We add this flag to ignore the copy installed by bootstrapped-pip
+  pipInstallFlags = [ "--ignore-installed" ];
+
+  meta = {
+    homepage = "https://github.com/pypa/wheel";
+    description = "Built-package format for Python";
+    longDescription = ''
+      This library is the reference implementation of the Python wheel packaging standard,
+      as defined in PEP 427.
+
+      It has two different roles:
+
+      - A setuptools extension for building wheels that provides the bdist_wheel setuptools command
+      - A command line tool for working with wheel files
+
+      It should be noted that wheel is not intended to be used as a library,
+      and as such there is no stable, public API.
+    '';
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/development/misc/resholve/python2-packages.nix b/pkgs/development/misc/resholve/python2-packages.nix
new file mode 100644
index 000000000000..733e6cadd7c3
--- /dev/null
+++ b/pkgs/development/misc/resholve/python2-packages.nix
@@ -0,0 +1,17 @@
+# Extension with Python 2 packages that is overlaid on top
+# of the Python 3 packages set. This way, Python 2+3 compatible
+# packages can still be used.
+
+self: super:
+
+with self;
+with super;
+{
+  bootstrapped-pip = toPythonModule (callPackage ./python2-modules/bootstrapped-pip { });
+
+  pip = callPackage ./python2-modules/pip { };
+
+  setuptools = callPackage ./python2-modules/setuptools { };
+
+  wheel = callPackage ./python2-modules/wheel { };
+}
diff --git a/pkgs/development/python2-modules/README.md b/pkgs/development/python2-modules/README.md
deleted file mode 100644
index 97252d996691..000000000000
--- a/pkgs/development/python2-modules/README.md
+++ /dev/null
@@ -1,7 +0,0 @@
-# Python 2 is Not Supported
-
-Packages, applications, and services based on Python 2 are no longer supported and are being removed. If you require a Python 2-based package, you can include that package in your own local repository.
-
-Some packages may continue to be maintained for internal use by Nixpkgs, but they should not be used by new public packages.
-
-For more details, see [Issue #201859](https://github.com/NixOS/nixpkgs/pull/201859).
diff --git a/pkgs/development/python2-modules/bootstrapped-pip/default.nix b/pkgs/development/python2-modules/bootstrapped-pip/default.nix
deleted file mode 100644
index 112ec66578bb..000000000000
--- a/pkgs/development/python2-modules/bootstrapped-pip/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  python,
-  makeWrapper,
-  unzip,
-  pipInstallHook,
-  setuptoolsBuildHook,
-  wheel,
-  pip,
-  setuptools,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pip";
-  inherit (pip) version;
-  name = "${python.libPrefix}-bootstrapped-${pname}-${version}";
-
-  srcs = [
-    wheel.src
-    pip.src
-    setuptools.src
-  ];
-  sourceRoot = ".";
-
-  dontUseSetuptoolsBuild = true;
-  dontUsePipInstall = true;
-
-  # Should be propagatedNativeBuildInputs
-  propagatedBuildInputs = [
-    # Override to remove dependencies to prevent infinite recursion.
-    (pipInstallHook.override { pip = null; })
-    (setuptoolsBuildHook.override {
-      setuptools = null;
-      wheel = null;
-    })
-  ];
-
-  postPatch = ''
-    mkdir -p $out/bin
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-  buildInputs = [ python ];
-
-  dontBuild = true;
-
-  installPhase =
-    lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-      export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
-    ''
-    + ''
-      # Give folders a known name
-      mv pip* pip
-      mv setuptools* setuptools
-      mv wheel* wheel
-      # Set up PYTHONPATH:
-      # - pip and setuptools need to be in PYTHONPATH to install setuptools, wheel, and pip.
-      # - $out is where we are installing to and takes precedence, and is where wheel will end so we can install pip.
-      export PYTHONPATH="$out/${python.sitePackages}:$(pwd)/pip/src:$(pwd)/setuptools:$(pwd)/setuptools/pkg_resources:$PYTHONPATH"
-
-      echo "Building setuptools wheel..."
-      pushd setuptools
-      ${python.pythonOnBuildForHost.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
-      popd
-
-      echo "Building wheel wheel..."
-      pushd wheel
-      ${python.pythonOnBuildForHost.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
-      popd
-
-      echo "Building pip wheel..."
-      pushd pip
-      ${python.pythonOnBuildForHost.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
-      popd
-    '';
-
-  meta = {
-    description = "Version of pip used for bootstrapping";
-    license = lib.unique (pip.meta.license ++ setuptools.meta.license ++ wheel.meta.license);
-    homepage = pip.meta.homepage;
-  };
-}
diff --git a/pkgs/development/python2-modules/pip/default.nix b/pkgs/development/python2-modules/pip/default.nix
deleted file mode 100644
index 31383a035c0f..000000000000
--- a/pkgs/development/python2-modules/pip/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  bootstrapped-pip,
-  fetchFromGitHub,
-  scripttest,
-  virtualenv,
-  pretend,
-}:
-
-buildPythonPackage rec {
-  pname = "pip";
-  version = "20.3.4";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "pypa";
-    repo = pname;
-    rev = version;
-    sha256 = "0hkhs9yc1cjdj1gn9wkycd3sy65c05q8k8rhqgsm5jbpksfssiwn";
-    name = "${pname}-${version}-source";
-  };
-
-  nativeBuildInputs = [ bootstrapped-pip ];
-
-  # pip detects that we already have bootstrapped_pip "installed", so we need
-  # to force it a little.
-  pipInstallFlags = [ "--ignore-installed" ];
-
-  nativeCheckInputs = [
-    scripttest
-    virtualenv
-    pretend
-  ];
-
-  # Pip wants pytest, but tests are not distributed
-  doCheck = false;
-
-  meta = {
-    description = "PyPA recommended tool for installing Python packages";
-    license = with lib.licenses; [ mit ];
-    homepage = "https://pip.pypa.io/";
-    knownVulnerabilities = [
-      "CVE-2021-28363"
-    ];
-    priority = 10;
-  };
-}
diff --git a/pkgs/development/python2-modules/setuptools/default.nix b/pkgs/development/python2-modules/setuptools/default.nix
deleted file mode 100644
index ec9ef6cd29d3..000000000000
--- a/pkgs/development/python2-modules/setuptools/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  python,
-  bootstrapped-pip,
-  lib,
-  pipInstallHook,
-  setuptoolsBuildHook,
-}:
-
-let
-  pname = "setuptools";
-  version = "44.0.0";
-
-  # Create an sdist of setuptools
-  sdist = stdenv.mkDerivation rec {
-    name = "${pname}-${version}-sdist.tar.gz";
-
-    src = fetchFromGitHub {
-      owner = "pypa";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "0z3q0qinyp1rmnxkw3y5f6nbsxhqlfq5k7skfrqa6ymb3zr009y1";
-      name = "${pname}-${version}-source";
-    };
-
-    patches = [
-      ./tag-date.patch
-    ];
-
-    buildPhase = ''
-      ${python.pythonOnBuildForHost.interpreter} bootstrap.py
-      ${python.pythonOnBuildForHost.interpreter} setup.py sdist --formats=gztar
-
-      # Here we untar the sdist and retar it in order to control the timestamps
-      # of all the files included
-      tar -xzf dist/${pname}-${version}.post0.tar.gz -C dist/
-      tar -czf dist/${name} -C dist/ --mtime="@$SOURCE_DATE_EPOCH" ${pname}-${version}.post0
-    '';
-
-    installPhase = ''
-      echo "Moving sdist..."
-      mv dist/${name} $out
-    '';
-  };
-in
-buildPythonPackage {
-  inherit pname version;
-  # Because of bootstrapping we don't use the setuptoolsBuildHook that comes with format="setuptools" directly.
-  # Instead, we override it to remove setuptools to avoid a circular dependency.
-  # The same is done for pip and the pipInstallHook.
-  format = "other";
-
-  src = sdist;
-
-  nativeBuildInputs = [
-    bootstrapped-pip
-    (pipInstallHook.override { pip = null; })
-    (setuptoolsBuildHook.override {
-      setuptools = null;
-      wheel = null;
-    })
-  ];
-
-  preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-    export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
-  '';
-
-  pipInstallFlags = [ "--ignore-installed" ];
-
-  # Adds setuptools to nativeBuildInputs causing infinite recursion.
-  catchConflicts = false;
-
-  # Requires pytest, causing infinite recursion.
-  doCheck = false;
-
-  meta = {
-    description = "Utilities to facilitate the installation of Python packages";
-    homepage = "https://pypi.org/project/setuptools/";
-    license = with lib.licenses; [
-      psfl
-      zpl20
-    ];
-    knownVulnerabilities = [
-      "CVE-2025-47273"
-    ];
-    platforms = python.meta.platforms;
-    priority = 10;
-  };
-}
diff --git a/pkgs/development/python2-modules/setuptools/tag-date.patch b/pkgs/development/python2-modules/setuptools/tag-date.patch
deleted file mode 100644
index 441177a5d17e..000000000000
--- a/pkgs/development/python2-modules/setuptools/tag-date.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/setup.cfg b/setup.cfg
-index f23714b6..8aaeb330 100644
---- a/setup.cfg
-+++ b/setup.cfg
-@@ -1,6 +1,6 @@
- [egg_info]
- tag_build = .post
--tag_date = 1
-+tag_date = 0
-
- [aliases]
- clean_egg_info = egg_info -Db ''
diff --git a/pkgs/development/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch b/pkgs/development/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
deleted file mode 100644
index 93db54b0c6e6..000000000000
--- a/pkgs/development/python2-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 5879a4bbc34d1eb25e160b15b2f5a4f10eac6bd2 Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Mon, 13 Sep 2021 18:07:26 +0200
-Subject: [PATCH] =?UTF-8?q?tests:=20Rename=20a=CC=8Aa=CC=88o=CC=88=5F?=
- =?UTF-8?q?=E6=97=A5=E6=9C=AC=E8=AA=9E.py=20=3D>=20=C3=A6=C9=90=C3=B8=5F?=
- =?UTF-8?q?=E6=97=A5=E6=9C=AC=E5=83=B9.py?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-`åäö_日本語.py` normalizes differently in NFC and NFD normal forms. This
-means a hash generated for the source directory can differ depending on
-whether or not the filesystem is normalizing and which normal form it
-uses.
-
-By renaming the file to `æɐø_日本價.py` we avoid this issue by using a
-name that has the same encoding in each normal form.
----
- tests/test_bdist_wheel.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/test_bdist_wheel.py b/tests/test_bdist_wheel.py
-index 651c034..9b94ac8 100644
---- a/tests/test_bdist_wheel.py
-+++ b/tests/test_bdist_wheel.py
-@@ -58,7 +58,7 @@ def test_unicode_record(wheel_paths):
-     with ZipFile(path) as zf:
-         record = zf.read('unicode.dist-0.1.dist-info/RECORD')
- 
--    assert u'åäö_日本語.py'.encode('utf-8') in record
-+    assert u'æɐø_日本價.py'.encode('utf-8') in record
- 
- 
- def test_licenses_default(dummy_dist, monkeypatch, tmpdir):
--- 
-2.17.2 (Apple Git-113)
-
diff --git a/pkgs/development/python2-modules/wheel/default.nix b/pkgs/development/python2-modules/wheel/default.nix
deleted file mode 100644
index de2fa27e9489..000000000000
--- a/pkgs/development/python2-modules/wheel/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  bootstrapped-pip,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "wheel";
-  version = "0.37.1";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "pypa";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-JlTmUPY3yo/uROyd3nW1dJa23zbLhgQTwcmqZkPOrHs=";
-    name = "${pname}-${version}-source";
-    postFetch = ''
-      cd $out
-      mv tests/testdata/unicode.dist/unicodedist/åäö_日本語.py \
-        tests/testdata/unicode.dist/unicodedist/æɐø_日本價.py
-      patch -p1 < ${./0001-tests-Rename-a-a-o-_-.py-_-.py.patch}
-    '';
-  };
-
-  nativeBuildInputs = [
-    bootstrapped-pip
-    setuptools
-  ];
-
-  # No tests in archive
-  doCheck = false;
-  pythonImportsCheck = [ "wheel" ];
-
-  # We add this flag to ignore the copy installed by bootstrapped-pip
-  pipInstallFlags = [ "--ignore-installed" ];
-
-  meta = {
-    homepage = "https://github.com/pypa/wheel";
-    description = "Built-package format for Python";
-    longDescription = ''
-      This library is the reference implementation of the Python wheel packaging standard,
-      as defined in PEP 427.
-
-      It has two different roles:
-
-      - A setuptools extension for building wheels that provides the bdist_wheel setuptools command
-      - A command line tool for working with wheel files
-
-      It should be noted that wheel is not intended to be used as a library,
-      and as such there is no stable, public API.
-    '';
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ siriobalmelli ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
deleted file mode 100644
index 36b6823a2d73..000000000000
--- a/pkgs/top-level/python2-packages.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-# Extension with Python 2 packages that is overlaid on top
-# of the Python 3 packages set. This way, Python 2+3 compatible
-# packages can still be used.
-
-self: super:
-
-with self;
-with super;
-{
-  bootstrapped-pip = toPythonModule (callPackage ../development/python2-modules/bootstrapped-pip { });
-
-  pip = callPackage ../development/python2-modules/pip { };
-
-  setuptools = callPackage ../development/python2-modules/setuptools { };
-
-  wheel = callPackage ../development/python2-modules/wheel { };
-}
