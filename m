From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-override-check: init at 0.0.1
Date: Sat, 06 Sep 2025 13:44:31 +0000
Message-ID: <440670.patch.1b5b2cc64838@nixpkgs.nixlore.dev>
In-Reply-To: <440670@nixpkgs.nixlore.dev>
References: <440670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440670/commits/1b5b2cc64838988ffd85b9c3c8529d102b486c01
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-override-check/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-override-check/default.nix

diff --git a/pkgs/development/python-modules/colcon-override-check/default.nix b/pkgs/development/python-modules/colcon-override-check/default.nix
new file mode 100644
index 000000000000..b0a4380b2605
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-override-check/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  colcon,
+  colcon-installed-package-information,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pytest-cov-stub,
+  scspell,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "colcon-override-check";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-override-check";
+    tag = version;
+    hash = "sha256-5ypJjC11ypfh9p/s1RBYHQuSXVTFyZaZVyR/jj+r4zw=";
+  };
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    colcon-installed-package-information
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    "test/test_flake8.py"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_override_check"
+  ];
+
+  meta = {
+    description = "Extension for colcon-core to check for potential problems when overriding installed packages";
+    homepage = "http://colcon.readthedocs.io/";
+    downloadPage = "https://github.com/colcon/colcon-override-check";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93360c36724f..23375b7ae585 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3034,6 +3034,8 @@ self: super: with self; {
 
   colcon-output = callPackage ../development/python-modules/colcon-output { };
 
+  colcon-override-check = callPackage ../development/python-modules/colcon-override-check { };
+
   colcon-package-information =
     callPackage ../development/python-modules/colcon-package-information
       { };
