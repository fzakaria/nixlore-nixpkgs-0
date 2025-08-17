From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.pytest-fixture-classes: init at 1.0.3
Date: Sun, 17 Aug 2025 11:42:05 +0000
Message-ID: <434461.patch.19406b750c4f@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/19406b750c4fe71617174c73b284b83fe30486b3
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-fixture-classes/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-fixture-classes/default.nix

diff --git a/pkgs/development/python-modules/pytest-fixture-classes/default.nix b/pkgs/development/python-modules/pytest-fixture-classes/default.nix
new file mode 100644
index 000000000000..6765247d940f
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-fixture-classes/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  poetry-core,
+  pytest,
+  pytestCheckHook,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-fixture-classes";
+  version = "1.0.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "zmievsa";
+    repo = "pytest-fixture-classes";
+    tag = version;
+    hash = "sha256-A3HsDhCGxoJnkl841tZ/7lIn8UyGy5NRjVWODZV7aOQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "pytest_fixture_classes" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Fixtures as classes that work well with dependency injection, autocompletetion, type checkers, and language servers";
+    homepage = "https://github.com/zmievsa/pytest-fixture-classes";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da4f85fe560a..596879868cb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14965,6 +14965,8 @@ self: super: with self; {
 
   pytest-filter-subpackage = callPackage ../development/python-modules/pytest-filter-subpackage { };
 
+  pytest-fixture-classes = callPackage ../development/python-modules/pytest-fixture-classes { };
+
   pytest-fixture-config = callPackage ../development/python-modules/pytest-fixture-config { };
 
   pytest-flake8 = callPackage ../development/python-modules/pytest-flake8 { };
