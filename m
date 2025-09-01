From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-python-setup-py: init at 0.2.9
Date: Mon, 01 Sep 2025 17:47:29 +0000
Message-ID: <439269.patch.8efd565fbea5@nixpkgs.nixlore.dev>
In-Reply-To: <439269@nixpkgs.nixlore.dev>
References: <439269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439269/commits/8efd565fbea5e5382796a93d1bbe11ba3c47718d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-python-setup-py/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-python-setup-py/default.nix

diff --git a/pkgs/development/python-modules/colcon-python-setup-py/default.nix b/pkgs/development/python-modules/colcon-python-setup-py/default.nix
new file mode 100644
index 000000000000..47ccc011342b
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-python-setup-py/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  colcon,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "colcon-python-setup-py";
+  version = "0.2.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-python-setup-py";
+    tag = version;
+    hash = "sha256-N+OL0rSoWwZZioMV9JRvrQHdahE3fY7kKjfflUiRVL8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "colcon_python_setup_py"
+  ];
+
+  disabledTestPaths = [
+    "test/test_flake8.py"
+  ];
+
+  meta = {
+    description = "Extension for colcon-core to support Python packages with the metadata in the setup.py file";
+    homepage = "https://colcon.readthedocs.io/";
+    downloadPage = "https://github.com/colcon/colcon-python-setup-py";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b141422199a..2c42ce34bb13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2829,6 +2829,8 @@ self: super: with self; {
 
   colcon-parallel-executor = callPackage ../development/python-modules/colcon-parallel-executor { };
 
+  colcon-python-setup-py = callPackage ../development/python-modules/colcon-python-setup-py { };
+
   colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
 
   colcon-ros-domain-id-coordinator =
