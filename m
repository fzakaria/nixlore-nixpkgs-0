From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.pyshacl: init at 0.40.1
Date: Sun, 16 Aug 2026 22:53:48 +0000
Message-ID: <553463.patch.ba05b890200e@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/ba05b890200e5bca8f1228f249f938a573743d83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python validator for SHACL

https://github.com/rdflib/pyshacl
---
 .../python-modules/pyshacl/default.nix        | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyshacl/default.nix

diff --git a/pkgs/development/python-modules/pyshacl/default.nix b/pkgs/development/python-modules/pyshacl/default.nix
new file mode 100644
index 000000000000..df2325fbaef9
--- /dev/null
+++ b/pkgs/development/python-modules/pyshacl/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  importlib-metadata,
+  nix-update-script,
+  owlrl,
+  packaging,
+  poetry-core,
+  prettytable,
+  pyduktape2,
+  pyoxigraph,
+  pytest-cov-stub,
+  pytestCheckHook,
+  rdflib,
+  sanic-cors,
+  sanic-ext,
+  sanic,
+  types-setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyshacl";
+  version = "0.40.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rdflib";
+    repo = "pyshacl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wShpDfxHAW057NnWZSo74QjJh8xXEVgZxPqrdqoX08w=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    importlib-metadata
+    owlrl
+    packaging
+    prettytable
+    rdflib
+  ];
+
+  optional-dependencies = {
+    http = [
+      sanic
+      sanic-cors
+      sanic-ext
+    ];
+    js = [ pyduktape2 ];
+    oxigraph = [ pyoxigraph ];
+  };
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  disabledTests = [
+    # Tests require network access
+    "test_154"
+    "test_cmdline_web"
+    "test_cmdline_jsonld"
+    "test_web_retrieve"
+    "test_web_retrieve_fail"
+    "test_owl_imports"
+    "test_owl_imports_fail"
+  ];
+
+  pythonImportsCheck = [ "pyshacl" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python validator for SHACL";
+    homepage = "https://github.com/rdflib/pyshacl";
+    changelog = "https://github.com/rdflib/pyshacl/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4e9750da5a4..16e793e8372e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16084,6 +16084,8 @@ self: super: with self; {
 
   pysftp = callPackage ../development/python-modules/pysftp { };
 
+  pyshacl = callPackage ../development/python-modules/pyshacl { };
+
   pyshark = callPackage ../development/python-modules/pyshark { };
 
   pyshp = callPackage ../development/python-modules/pyshp { };
