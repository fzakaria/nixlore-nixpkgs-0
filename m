From: "Liam DeVoe" <orionldevoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypothesis-jsonschema: init at 0.23.1
Date: Thu, 08 Jan 2026 16:55:03 +0000
Message-ID: <478136.patch.6476fcee9432@nixpkgs.nixlore.dev>
In-Reply-To: <478136@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136/commits/6476fcee9432dde7ab2655ada92612cc2df00579
X-GitHub-Login: Liam-DeVoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hypothesis-jsonschema/default.nix         | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/hypothesis-jsonschema/default.nix

diff --git a/pkgs/development/python-modules/hypothesis-jsonschema/default.nix b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
new file mode 100644
index 000000000000..68355d09e684
--- /dev/null
+++ b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  hypothesis,
+  jsonschema,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hypothesis-jsonschema";
+  version = "0.23.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9KwDICQ0KkFJoQJTmE9aVza4Kz/ir7CIjzg0oxFT8hU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    hypothesis
+    jsonschema
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  # tox.ini has pytest coverage flags that require pytest-cov; remove it
+  preCheck = ''
+    rm tox.ini
+  '';
+
+  pytestFlags = [
+    # some hypothesis-jsonschema tests depend on -Werror turning warnings into
+    # errors. In the repo itself, this is set by tox.ini, which we removed above.
+    "-Werror"
+  ];
+
+  disabledTestPaths = [
+    # The pypi sdist does not include CHANGELOG.md or the schema json files
+    # required by these tests.
+    "tests/test_version.py"
+    "tests/test_canonicalise.py"
+    "tests/test_from_schema.py"
+  ];
+
+  pythonImportsCheck = [ "hypothesis_jsonschema" ];
+
+  meta = {
+    description = "Generate test data from JSON schemata with Hypothesis";
+    homepage = "https://github.com/python-jsonschema/hypothesis-jsonschema";
+    license = lib.licenses.mpl20;
+    maintainers = [
+      lib.maintainers.liamdevoe
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cc9852d57ac..7e2146813940 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7137,6 +7137,8 @@ self: super: with self; {
 
   hypothesis-auto = callPackage ../development/python-modules/hypothesis-auto { };
 
+  hypothesis-jsonschema = callPackage ../development/python-modules/hypothesis-jsonschema { };
+
   hypothesmith = callPackage ../development/python-modules/hypothesmith { };
 
   hyppo = callPackage ../development/python-modules/hyppo { };
