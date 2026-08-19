From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.ini2toml: init at 0.16
Date: Wed, 19 Aug 2026 10:14:47 +0000
Message-ID: <554240.patch.9e2af09c3cbb@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/9e2af09c3cbb3cfcbe1f331c82c1d0da1ab3bbf5
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatically conversion of .ini/.cfg files to TOML equivalents

https://github.com/abravalheri/ini2toml
---
 pkgs/by-name/cw/cwltool/package.nix           |   1 +
 .../python-modules/ini2toml/default.nix       | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/ini2toml/default.nix

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index e8fe0e113510..b15df0425b57 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -57,6 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with python3Packages; [
+    distutils
     mock
     nodejs
     pytest-mock
diff --git a/pkgs/development/python-modules/ini2toml/default.nix b/pkgs/development/python-modules/ini2toml/default.nix
new file mode 100644
index 000000000000..eb2bcfae6ac5
--- /dev/null
+++ b/pkgs/development/python-modules/ini2toml/default.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  buildPythonPackage,
+  configupdater,
+  distutils,
+  fetchFromGitHub,
+  nix-update-script,
+  packaging,
+  pytest-cov-stub,
+  pytest-randomly,
+  pytest-xdist,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+  tomli-w,
+  tomli,
+  tomlkit,
+  validate-pyproject,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ini2toml";
+  version = "0.16";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "abravalheri";
+    repo = "ini2toml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z3Lnq0O6FeG0n/YwPbCVrMQOJYTDuNN4UO1WBGJkb9k=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    distutils
+    packaging
+    setuptools
+  ];
+
+  optional-dependencies = {
+    all = [
+      configupdater
+      tomli-w
+      tomlkit
+    ];
+    full = [
+      configupdater
+      tomlkit
+    ];
+    lite = [ tomli-w ];
+  };
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-randomly
+    pytest-xdist
+    pytestCheckHook
+    setuptools
+    tomli
+    validate-pyproject
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "ini2toml" ];
+
+  disabledTests =
+    let
+      examples = [
+        "tests/examples/setuptools_docs/setup.cfg-tests/examples/setuptools_docs/pyproject.toml"
+        "tests/examples/flask/setup.cfg-tests/examples/flask/pyproject.toml"
+        "tests/examples/django/setup.cfg-tests/examples/django/pyproject.toml"
+        "tests/examples/setuptools_scm/setup.cfg-tests/examples/setuptools_scm/pyproject.toml"
+        "tests/examples/pluggy/setup.cfg-tests/examples/pluggy/pyproject.toml"
+        "tests/examples/virtualenv/setup.cfg-tests/examples/virtualenv/pyproject.toml"
+        "tests/examples/pyscaffold/setup.cfg-tests/examples/pyscaffold/pyproject.toml"
+        "tests/examples/plumbum/setup.cfg-tests/examples/plumbum/pyproject.toml"
+        "tests/examples/pandas/setup.cfg-tests/examples/pandas/pyproject.toml"
+      ];
+    in
+    [
+      "test_handle_license"
+      "test_handle_license_and_files"
+    ]
+    ++ lib.concatMap (example: [
+      "test_examples_api[${example}]"
+      "test_examples_cli[${example}]"
+    ]) examples;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automatically conversion of .ini/.cfg files to TOML equivalents";
+    homepage = "https://github.com/abravalheri/ini2toml";
+    changelog = "https://github.com/abravalheri/ini2toml/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 720bef1271e8..d3547e3cf74c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8310,6 +8310,8 @@ self: super: with self; {
 
   ingredient-parser-nlp = callPackage ../development/python-modules/ingredient-parser-nlp { };
 
+  ini2toml = callPackage ../development/python-modules/ini2toml { };
+
   iniconfig = callPackage ../development/python-modules/iniconfig { };
 
   inifile = callPackage ../development/python-modules/inifile { };
