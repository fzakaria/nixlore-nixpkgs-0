From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.shacl2code: init at 1.2.0
Date: Sun, 16 Aug 2026 22:53:50 +0000
Message-ID: <553463.patch.ea902f8e6f77@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/ea902f8e6f77a1130dd4501d57fb89d6180cb592
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert SHACL model to code bindings

https://github.com/JPEWdev/shacl2code
---
 .../python-modules/shacl2code/default.nix     | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/shacl2code/default.nix

diff --git a/pkgs/development/python-modules/shacl2code/default.nix b/pkgs/development/python-modules/shacl2code/default.nix
new file mode 100644
index 000000000000..748be754897e
--- /dev/null
+++ b/pkgs/development/python-modules/shacl2code/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  jinja2,
+  jsonschema,
+  nix-update-script,
+  pyrefly,
+  pyright,
+  pyshacl,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytestCheckHook,
+  rdflib,
+  types-jsonschema,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "shacl2code";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JPEWdev";
+    repo = "shacl2code";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YGZLvJRoA0sMjTvYYChZMWtERjXLWgHe1WgzNEG9xGc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    jinja2
+    rdflib
+  ];
+
+  nativeCheckInputs = [
+    jsonschema
+    pyrefly
+    pyright
+    pyshacl
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
+    types-jsonschema
+  ];
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  pythonImportsCheck = [ "shacl2code" ];
+
+  disabledTestPaths = [
+    # Tests want to generate and run code
+    "tests/test_context.py"
+    "tests/test_cpp.py"
+    "tests/test_golang.py"
+    "tests/test_jsonschema.py"
+    "tests/test_lint.py"
+    "tests/test_python.py"
+    "tests/test_rust.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert SHACL model to code bindings";
+    homepage = "https://github.com/JPEWdev/shacl2code";
+    changelog = "https://github.com/JPEWdev/shacl2code/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7dfc0fdf56a..5ac8f6f4033f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18798,6 +18798,8 @@ self: super: with self; {
 
   sh = callPackage ../development/python-modules/sh { };
 
+  shacl2code = callPackage ../development/python-modules/shacl2code { };
+
   shamir-mnemonic = callPackage ../development/python-modules/shamir-mnemonic { };
 
   shap = callPackage ../development/python-modules/shap { };
