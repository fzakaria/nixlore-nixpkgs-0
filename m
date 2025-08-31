From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.databackend: init at 0.0.3
Date: Sun, 31 Aug 2025 15:34:54 +0000
Message-ID: <438949.patch.185611390cb9@nixpkgs.nixlore.dev>
In-Reply-To: <438949@nixpkgs.nixlore.dev>
References: <438949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438949/commits/185611390cb96448197c79a60964048ce1820218
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to register a subclass, without needing to import the subclass itself

https://github.com/machow/databackend
---
 .../python-modules/databackend/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/databackend/default.nix

diff --git a/pkgs/development/python-modules/databackend/default.nix b/pkgs/development/python-modules/databackend/default.nix
new file mode 100644
index 000000000000..411ede055742
--- /dev/null
+++ b/pkgs/development/python-modules/databackend/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pip-tools,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "databackend";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "machow";
+    repo = "databackend";
+    tag = "v${version}";
+    hash = "sha256-M5Nm33Vae6FDy4aurru4CeHjeNxyZZnqzpdkqNEvrm0=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pip-tools
+  ];
+
+  pythonImportsCheck = [ "databackend" ];
+
+  meta = {
+    description = "Module to register a subclass, without needing to import the subclass itself";
+    homepage = "https://github.com/machow/databackend";
+    changelog = "https://github.com/machow/databackend/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e49a820de7b6..ff8a80968608 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3323,6 +3323,8 @@ self: super: with self; {
 
   dask-yarn = callPackage ../development/python-modules/dask-yarn { };
 
+  databackend = callPackage ../development/python-modules/databackend { };
+
   databases = callPackage ../development/python-modules/databases { };
 
   databricks-cli = callPackage ../development/python-modules/databricks-cli { };
