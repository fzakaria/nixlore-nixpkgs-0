From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hypothesis-jsonschema: init at 0.23.1
Date: Wed, 15 Jul 2026 23:04:08 +0000
Message-ID: <542396.patch.13cea212eb51@nixpkgs.nixlore.dev>
In-Reply-To: <542396@nixpkgs.nixlore.dev>
References: <542396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542396/commits/13cea212eb51017743678f9b7b9ed55f2399c370
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hypothesis-jsonschema/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/hypothesis-jsonschema/default.nix

diff --git a/pkgs/development/python-modules/hypothesis-jsonschema/default.nix b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
new file mode 100644
index 000000000000..3e1d55b32a3b
--- /dev/null
+++ b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  hypothesis,
+  jsonschema,
+  lib,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hypothesis-jsonschema";
+  version = "0.23.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # no tags on GitHub
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9KwDICQ0KkFJoQJTmE9aVza4Kz/ir7CIjzg0oxFT8hU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    hypothesis
+    jsonschema
+  ];
+
+  pythonImportsCheck = [ "hypothesis_jsonschema" ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # imports gen_schemas.py, which is missing from sdist
+    "tests/test_canonicalise.py"
+    "tests/test_from_schema.py"
+    # reads CHANGELOD.md, which is missing from sdist
+    "tests/test_version.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Zac-HD/hypothesis-jsonschema/blob/master/CHANGELOG.md";
+    description = "Generate test data from JSON schemata with Hypothesis";
+    homepage = "https://github.com/Zac-HD/hypothesis-jsonschema";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a951003c2f95..4f9b09cf7784 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7806,6 +7806,8 @@ self: super: with self; {
 
   hypothesis-auto = callPackage ../development/python-modules/hypothesis-auto { };
 
+  hypothesis-jsonschema = callPackage ../development/python-modules/hypothesis-jsonschema { };
+
   hypothesis_6_136 = callPackage ../development/python-modules/hypothesis/hypothesis_6_136.nix { };
 
   hypothesmith = callPackage ../development/python-modules/hypothesmith { };
