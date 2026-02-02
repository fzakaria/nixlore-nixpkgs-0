From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pytest-assume: init at 2.4.3
Date: Mon, 02 Feb 2026 01:36:26 +0000
Message-ID: <486120.patch.71be476e29ad@nixpkgs.nixlore.dev>
In-Reply-To: <486120@nixpkgs.nixlore.dev>
References: <486120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486120/commits/71be476e29adc41e3a555915f81bd7b51f973cd6
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-assume/default.nix  | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-assume/default.nix

diff --git a/pkgs/development/python-modules/pytest-assume/default.nix b/pkgs/development/python-modules/pytest-assume/default.nix
new file mode 100644
index 000000000000..511302b28483
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-assume/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytest,
+  pytestCheckHook,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-assume";
+  version = "2.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "astraw38";
+    repo = "pytest-assume";
+    tag = "v${version}";
+    sha256 = "sha256-QIwETun/n8SnBzK/axWiVTcuWiJ0ph3+2pQYVRMmVWI=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ pytest ];
+
+  dependencies = [ six ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pytest_assume" ];
+
+  meta = {
+    description = "Pytest plugin that allows multiple failures per test";
+    homepage = "https://github.com/astraw38/pytest-assume";
+    changelog = "https://github.com/astraw38/pytest-assume/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aff8d37062ab..5c63599d4223 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15271,6 +15271,8 @@ self: super: with self; {
 
   pytest-arraydiff = callPackage ../development/python-modules/pytest-arraydiff { };
 
+  pytest-assume = callPackage ../development/python-modules/pytest-assume { };
+
   pytest-astropy = callPackage ../development/python-modules/pytest-astropy { };
 
   pytest-astropy-header = callPackage ../development/python-modules/pytest-astropy-header { };
