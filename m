From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pyflyby: enable tests
Date: Fri, 30 Oct 2026 19:11:01 +0000
Message-ID: <581086.patch.c22bd7d0c0ab@nixpkgs.nixlore.dev>
In-Reply-To: <581086@nixpkgs.nixlore.dev>
References: <581086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581086/commits/c22bd7d0c0abb8a1efcf2eed2a69ea8052b0d05b
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/py/pyflyby/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
index a1879cf6eafd..5170ac155634 100644
--- a/pkgs/by-name/py/pyflyby/package.nix
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   pkg-config,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -36,6 +37,44 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "pyflyby" ];
 
+  nativeCheckInputs = with python3Packages; [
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
+    ln -s $out/${python3Packages.python.sitePackages}/pyflyby/_fast_iter_modules*.so lib/python/pyflyby/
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
   meta = {
     description = "Set of productivity tools for Python";
     homepage = "https://github.com/deshaw/pyflyby";
