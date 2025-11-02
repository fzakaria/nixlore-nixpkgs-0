From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.paramz: remove at 0.9.6
Date: Sun, 02 Nov 2025 21:04:57 +0000
Message-ID: <457904.patch.1b7add75354d@nixpkgs.nixlore.dev>
In-Reply-To: <457904@nixpkgs.nixlore.dev>
References: <457904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457904/commits/1b7add75354d4a7f7e47657e8f3e62a180a12b1e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is not compatible with Numpy 2.x.
---
 .../python-modules/paramz/default.nix         | 73 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 75 deletions(-)
 delete mode 100644 pkgs/development/python-modules/paramz/default.nix

diff --git a/pkgs/development/python-modules/paramz/default.nix b/pkgs/development/python-modules/paramz/default.nix
deleted file mode 100644
index 7f2bd1a38fad..000000000000
--- a/pkgs/development/python-modules/paramz/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  decorator,
-  fetchFromGitHub,
-  numpy,
-  pytestCheckHook,
-  pythonOlder,
-  scipy,
-  setuptools,
-  six,
-}:
-
-buildPythonPackage rec {
-  pname = "paramz";
-  version = "0.9.6";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "sods";
-    repo = "paramz";
-    tag = "v${version}";
-    hash = "sha256-SWmx70G5mm3eUmH2UIEmg5C7u9VDHiFw5aYCIr8UjPs=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    decorator
-    numpy
-    scipy
-    six
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    substituteInPlace paramz/tests/parameterized_tests.py \
-      --replace-fail "assertRaisesRegexp" "assertRaisesRegex"
-  '';
-
-  enabledTestPaths = [
-    "paramz/tests/array_core_tests.py"
-    "paramz/tests/cacher_tests.py"
-    "paramz/tests/examples_tests.py"
-    "paramz/tests/index_operations_tests.py"
-    "paramz/tests/init_tests.py"
-    "paramz/tests/lists_and_dicts_tests.py"
-    "paramz/tests/model_tests.py"
-    "paramz/tests/observable_tests.py"
-    "paramz/tests/parameterized_tests.py"
-    "paramz/tests/pickle_tests.py"
-    "paramz/tests/verbose_optimize_tests.py"
-  ];
-
-  disabledTests = [
-    # TypeError: arrays to stack must be passed as a "sequence" type such as list...
-    "test_raveled_index"
-    "test_regular_expression_misc"
-  ];
-
-  pythonImportsCheck = [ "paramz" ];
-
-  meta = with lib; {
-    description = "Parameterization framework for parameterized model creation and handling";
-    homepage = "https://github.com/sods/paramz";
-    changelog = "https://github.com/sods/paramz/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8d1816aa5418..60a24283044d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -285,6 +285,7 @@ mapAliases {
   orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
   paho-mqtt_2 = throw "'paho-mqtt_2' has been renamed to/replaced by 'paho-mqtt'"; # Converted to throw 2025-10-29
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
+  paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
   pathpy = throw "'pathpy' has been renamed to/replaced by 'path'"; # Converted to throw 2025-10-29
   pcbnew-transition = throw "'pcbnew-transition' has been renamed to/replaced by 'pcbnewtransition'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bde77dda5bc1..34ed3f19e912 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11553,8 +11553,6 @@ self: super: with self; {
 
   paramiko = callPackage ../development/python-modules/paramiko { };
 
-  paramz = callPackage ../development/python-modules/paramz { };
-
   paranoid-crypto = callPackage ../development/python-modules/paranoid-crypto { };
 
   parfive = callPackage ../development/python-modules/parfive { };
