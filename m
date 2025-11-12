From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-integration: init at 0.2.3
Date: Wed, 12 Nov 2025 13:57:08 +0000
Message-ID: <460933.patch.73c085e4aa4f@nixpkgs.nixlore.dev>
In-Reply-To: <460933@nixpkgs.nixlore.dev>
References: <460933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460933/commits/73c085e4aa4f09f0479b77f922ed5da137125884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-integration/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-integration/default.nix

diff --git a/pkgs/development/python-modules/pytest-integration/default.nix b/pkgs/development/python-modules/pytest-integration/default.nix
new file mode 100644
index 000000000000..b0caf78aeb3e
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-integration/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-integration";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jbwdevries";
+    repo = "pytest-integration";
+    tag = "v${version}";
+    hash = "sha256-Ziy+GEfljYDccx3mm63p7rhDUQVDXLbk7DxUW3npjiE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "pytest_integration" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests need to discover the mock `package` module located under `example/`
+  preCheck = ''
+    pushd example
+  '';
+
+  postCheck = ''
+    popd
+  '';
+
+  meta = {
+    description = "Organizing test by unit test, quick integration or slow integration";
+    homepage = "https://github.com/jbwdevries/pytest-integration";
+    changelog = "https://github.com/jbwdevries/pytest-integration/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ae6d7863b67..a609834da981 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14737,6 +14737,8 @@ self: super: with self; {
 
   pytest-instafail = callPackage ../development/python-modules/pytest-instafail { };
 
+  pytest-integration = callPackage ../development/python-modules/pytest-integration { };
+
   pytest-isort = callPackage ../development/python-modules/pytest-isort { };
 
   pytest-json-report = callPackage ../development/python-modules/pytest-json-report { };
