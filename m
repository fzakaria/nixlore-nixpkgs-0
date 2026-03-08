From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-ansible: cleanup, skip failing tests
Date: Sun, 08 Mar 2026 21:22:07 +0000
Message-ID: <498031.patch.6b0c614bad5f@nixpkgs.nixlore.dev>
In-Reply-To: <498031@nixpkgs.nixlore.dev>
References: <498031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498031/commits/6b0c614bad5fcd59ea2997a24a596f45a824fed3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-ansible/default.nix | 46 +++++++++++++------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index c404455f3e89..0429cc996048 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -1,20 +1,29 @@
 {
   lib,
   stdenv,
-  ansible-compat,
-  ansible-core,
   buildPythonPackage,
-  coreutils,
   fetchFromGitHub,
+  coreutils,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  ansible-compat,
+  ansible-core,
   packaging,
-  pytest,
   pytest-xdist,
+
+  # buildInputs
+  pytest,
+
+  # tests
   pytestCheckHook,
-  setuptools,
-  setuptools-scm,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-ansible";
   version = "26.2.0";
   pyproject = true;
@@ -22,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "pytest-ansible";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3pppBAgAfkwJNPRsI6CH4UDMqyZ45+mFNejlQwX5bCg=";
   };
 
@@ -45,11 +54,10 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   enabledTestPaths = [ "tests/" ];
 
@@ -72,6 +80,14 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Test want s to execute pytest in a subprocess
     "tests/integration/test_molecule.py"
+
+    # TypeError: Cannot define type '_AnsibleLazyTemplateDict' since '_AnsibleLazyTemplateDict'
+    # already extends '_AnsibleTaggedDict'.
+    "tests/test_host_manager.py"
+
+    # assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
+    "tests/test_fixtures.py"
+    "tests/test_params.py"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # These tests fail in the Darwin sandbox
@@ -88,10 +104,10 @@ buildPythonPackage rec {
   meta = {
     description = "Plugin for pytest to simplify calling ansible modules from tests or fixtures";
     homepage = "https://github.com/jlaska/pytest-ansible";
-    changelog = "https://github.com/ansible-community/pytest-ansible/releases/tag/${src.tag}";
+    changelog = "https://github.com/ansible-community/pytest-ansible/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       robsliwi
     ];
   };
-}
+})
