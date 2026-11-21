From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.progressbar2: 4.6.0 -> 4.7.0
Date: Sat, 21 Nov 2026 22:08:25 +0000
Message-ID: <591501.patch.5ce30f4eac46@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/5ce30f4eac46eebb3da1010385161a54aa21cbef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wolph/python-progressbar/releases/tag/v4.7.0
---
 .../python-modules/progressbar2/default.nix   | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
index 26ecb766a153..19614fb6a323 100644
--- a/pkgs/development/python-modules/progressbar2/default.nix
+++ b/pkgs/development/python-modules/progressbar2/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   dill,
   fetchPypi,
+  freezegun,
+  markupsafe,
   pytest-freezegun,
   pytestCheckHook,
   python-utils,
@@ -12,16 +14,20 @@
 
 buildPythonPackage rec {
   pname = "progressbar2";
-  version = "4.6.0";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/kjIlVqEQor3e/8mQrpHBB4bj3yGelt8yU+LwlWo8M8=";
+    hash = "sha256-9BIkObANykFCT3h+pRSEeGhdJldCB4wcfD7eMfBr0AE=";
   };
 
   postPatch = ''
     sed -i "/-cov/d" pytest.ini
+
+    # replace unwrapped interpreter call with wrapped entrypoint
+    substituteInPlace tests/test_progressbar_command.py \
+      --replace-fail "sys.executable, '-m', 'progressbar'" "'progressbar'"
   '';
 
   build-system = [
@@ -29,16 +35,27 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [ python-utils ];
+  dependencies = [ python-utils ];
 
   nativeCheckInputs = [
     dill
+    markupsafe
+    freezegun
     pytest-freezegun
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "progressbar" ];
 
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  disabledTests = [
+    # overhead isn't always low on build infra
+    "test_iterator_overhead_is_low"
+  ];
+
   disabledTestPaths = [
     # Doesn't work in the sandbox
     "tests/test_readme_demos.py"
