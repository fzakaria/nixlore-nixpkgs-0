From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.sciline: init at 25.11.1
Date: Tue, 23 Jun 2026 03:04:59 +0000
Message-ID: <534449.patch.ef2a7804a1ca@nixpkgs.nixlore.dev>
In-Reply-To: <534449@nixpkgs.nixlore.dev>
References: <534449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534449/commits/ef2a7804a1ca56258f9f2917d4fb55857d20cbfd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sciline/default.nix        | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/sciline/default.nix

diff --git a/pkgs/development/python-modules/sciline/default.nix b/pkgs/development/python-modules/sciline/default.nix
new file mode 100644
index 000000000000..f9f58da4b938
--- /dev/null
+++ b/pkgs/development/python-modules/sciline/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  cyclebane,
+
+  # tests
+  pytestCheckHook,
+  pytest-randomly,
+  rich,
+  dask,
+  graphviz,
+  jsonschema,
+  numpy,
+  pandas,
+  pydantic,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sciline";
+  version = "25.11.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scipp";
+    repo = "sciline";
+    tag = finalAttrs.version;
+    hash = "sha256-BTdvPAeI7SWV8gNfXVC63YKghZOfJ9eFousOqycpTAw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    cyclebane
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-randomly
+    dask
+    graphviz
+    jsonschema
+    numpy
+    pandas
+    pydantic
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "sciline"
+  ];
+
+  meta = {
+    description = "Build scientific pipelines for your data";
+    homepage = "https://scipp.github.io/sciline/";
+    changelog = "https://github.com/scipp/sciline/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8555929304d9..ba5605e313da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17768,6 +17768,8 @@ self: super: with self; {
 
   scikits-odes-sundials = callPackage ../development/python-modules/scikits-odes-sundials { };
 
+  sciline = callPackage ../development/python-modules/sciline { };
+
   scim2-client = callPackage ../development/python-modules/scim2-client { };
 
   scim2-filter-parser = callPackage ../development/python-modules/scim2-filter-parser { };
