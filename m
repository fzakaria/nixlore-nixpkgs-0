From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ansible-vault: 2.1.0 -> 4.1.0
Date: Wed, 15 Jul 2026 09:58:07 +0000
Message-ID: <542178.patch.f7b42cafc617@nixpkgs.nixlore.dev>
In-Reply-To: <542178@nixpkgs.nixlore.dev>
References: <542178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542178/commits/f7b42cafc617a6a20794d0030b027f2fbc935694
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-vault/default.nix  | 56 +++++++++++++------
 1 file changed, 39 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-vault/default.nix b/pkgs/development/python-modules/ansible-vault/default.nix
index a4f8912c02ce..ac8a5d39e70d 100644
--- a/pkgs/development/python-modules/ansible-vault/default.nix
+++ b/pkgs/development/python-modules/ansible-vault/default.nix
@@ -1,49 +1,71 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
 
   # dependencies
   ansible-core,
+  pyyaml,
 
   # tests
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ansible-vault";
   version = "4.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "ansible-vault";
-    inherit version;
-    hash = "sha256-XOj9tUcPFEm3a/B64qvFZIDa1INWrkBchbaG77ZNvV4";
+  # Fetched from GitHub because PyPI doesn't ship the test suite.
+  src = fetchFromGitHub {
+    owner = "tomoh1r";
+    repo = "ansible-vault";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JSFZavafUByn4u+WkPo01lPCzjv/ekCM8nvWSy4QrAs=";
   };
 
+  # The test helper resolves the ansible-vault CLI as a sibling of sys.executable,
+  # which holds in a venv but not under nix's split store; point it at ansible-core.
+  postPatch = ''
+    substituteInPlace test/lib/testing/__init__.py \
+      --replace-fail 'os.path.join(os.path.dirname(sys.executable), "ansible-vault")' \
+                     '"${lib.getExe' ansible-core "ansible-vault"}"'
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
-  propagatedBuildInputs = [ ansible-core ];
+  propagatedBuildInputs = [
+    ansible-core
+    pyyaml
+  ];
 
-  # Otherwise tests will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    # importing ansible writes to HOME, without this import check and checkPhase would both fail
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    # dev-only lint suite (black/flake8/isort/pylint), not useful for nixpkgs
+    "test/linter"
+  ];
 
-  # no tests in sdist, no 2.1.0 tag on git
-  doCheck = false;
+  disabledTests = [
+    # This fails on a benign reformatting of ansible-core's error message
+    "TestCannotLoadWithInvalidPassword"
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "ansible_vault" ];
 
   meta = {
-    description = "This project aim to R/W an ansible-vault yaml file";
+    description = "R/W an ansible-vault yaml file";
     homepage = "https://github.com/tomoh1r/ansible-vault";
     changelog = "https://github.com/tomoh1r/ansible-vault/blob/master/CHANGES.txt";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ StillerHarpo ];
   };
-}
+})
