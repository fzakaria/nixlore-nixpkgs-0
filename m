From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyflyby: move to python3Packages
Date: Fri, 30 Oct 2026 19:11:02 +0000
Message-ID: <581086.patch.fd9a58ff1ce1@nixpkgs.nixlore.dev>
In-Reply-To: <581086@nixpkgs.nixlore.dev>
References: <581086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581086/commits/fd9a58ff1ce1eb0148de04a852ebd49a8d7d0042
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyflyby/package.nix           |  86 +-------------
 .../python-modules/pyflyby/default.nix        | 107 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 111 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyflyby/default.nix

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
index 5170ac155634..fbed63cde353 100644
--- a/pkgs/by-name/py/pyflyby/package.nix
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -1,85 +1,3 @@
-{
-  python3Packages,
-  fetchFromGitHub,
-  lib,
-  pkg-config,
-  writableTmpDirAsHomeHook,
-}:
+{ python3Packages }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "pyflyby";
-  version = "1.11.3";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "deshaw";
-    repo = "pyflyby";
-    tag = finalAttrs.version;
-    hash = "sha256-Jv3QVLJV7Uio674DRcB1sbDHsUy0y/MG7dd+L1gmFSc=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  build-system = with python3Packages; [
-    meson-python
-    pybind11
-    setuptools-scm
-  ];
-
-  dependencies = with python3Packages; [
-    black
-    prompt-toolkit
-    platformdirs
-  ];
-
-  pythonImportsCheck = [ "pyflyby" ];
-
-  nativeCheckInputs = with python3Packages; [
-    beartype
-    comm
-    hypothesis
-    ipython
-    numpy
-    pexpect
-    pyte
-    pytest-xdist
-    pytestCheckHook
-    requests
-    writableTmpDirAsHomeHook
-  ];
-
-  preCheck = ''
-    # conftest.py insists on importing pyflyby from the source tree, which
-    # lacks the extension module that meson built into $out
-    ln -s $out/${python3Packages.python.sitePackages}/pyflyby/_fast_iter_modules*.so lib/python/pyflyby/
-    # the tests run `python $(which py)`, which needs the unwrapped Python script
-    mkdir "$TMPDIR/bin"
-    ln -s $out/bin/.py-wrapped "$TMPDIR/bin/py"
-    export PATH="$TMPDIR/bin:$PATH"
-  '';
-
-  disabledTestPaths = [
-    # expects ipython next to sys.executable, as in a virtualenv
-    "tests/test_interactive.py"
-  ];
-
-  disabledTests = [
-    # expects bin/py in the source tree
-    "test_find_py_commandline"
-    # replace PYTHONPATH, so the subprocess can't find pyflyby
-    "test_collect_exports_module_1"
-    "test_collect_exports_module_2"
-    "test_tidy_imports_forward_references"
-  ];
-
-  meta = {
-    description = "Set of productivity tools for Python";
-    homepage = "https://github.com/deshaw/pyflyby";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jfvillablanca ];
-    mainProgram = "py";
-  };
-})
+python3Packages.toPythonApplication python3Packages.pyflyby
diff --git a/pkgs/development/python-modules/pyflyby/default.nix b/pkgs/development/python-modules/pyflyby/default.nix
new file mode 100644
index 000000000000..a55520e3bac8
--- /dev/null
+++ b/pkgs/development/python-modules/pyflyby/default.nix
@@ -0,0 +1,107 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  writableTmpDirAsHomeHook,
+
+  # build system
+  meson-python,
+  pybind11,
+  setuptools-scm,
+
+  # dependencies
+  black,
+  prompt-toolkit,
+  platformdirs,
+
+  # test dependencies
+  beartype,
+  comm,
+  hypothesis,
+  ipython,
+  numpy,
+  pexpect,
+  pyte,
+  pytest-xdist,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyflyby";
+  version = "1.11.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "deshaw";
+    repo = "pyflyby";
+    tag = finalAttrs.version;
+    hash = "sha256-Jv3QVLJV7Uio674DRcB1sbDHsUy0y/MG7dd+L1gmFSc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  build-system = [
+    meson-python
+    pybind11
+    setuptools-scm
+  ];
+
+  dependencies = [
+    black
+    prompt-toolkit
+    platformdirs
+  ];
+
+  pythonImportsCheck = [ "pyflyby" ];
+
+  nativeCheckInputs = [
+    beartype
+    comm
+    hypothesis
+    ipython
+    numpy
+    pexpect
+    pyte
+    pytest-xdist
+    pytestCheckHook
+    requests
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    # conftest.py insists on importing pyflyby from the source tree, which
+    # lacks the extension module that meson built into $out
+    ln -s "$(toPythonPath "$out")"/pyflyby/_fast_iter_modules*.so lib/python/pyflyby/
+    # the tests run `python $(which py)`, which needs the unwrapped Python script
+    mkdir "$TMPDIR/bin"
+    ln -s $out/bin/.py-wrapped "$TMPDIR/bin/py"
+    export PATH="$TMPDIR/bin:$PATH"
+  '';
+
+  disabledTestPaths = [
+    # expects ipython next to sys.executable, as in a virtualenv
+    "tests/test_interactive.py"
+  ];
+
+  disabledTests = [
+    # expects bin/py in the source tree
+    "test_find_py_commandline"
+    # replace PYTHONPATH, so the subprocess can't find pyflyby
+    "test_collect_exports_module_1"
+    "test_collect_exports_module_2"
+    "test_tidy_imports_forward_references"
+  ];
+
+  meta = {
+    description = "Set of productivity tools for Python";
+    homepage = "https://github.com/deshaw/pyflyby";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfvillablanca ];
+    mainProgram = "py";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c5353b3f346..f0245334b7d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15137,6 +15137,8 @@ self: super: with self; {
 
   pyflume = callPackage ../development/python-modules/pyflume { };
 
+  pyflyby = callPackage ../development/python-modules/pyflyby { };
+
   pyfma = callPackage ../development/python-modules/pyfma { };
 
   pyfnip = callPackage ../development/python-modules/pyfnip { };
