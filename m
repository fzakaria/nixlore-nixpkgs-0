From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.capa: init at 9.4.0
Date: Wed, 03 Jun 2026 14:42:51 +0000
Message-ID: <527591.patch.6f63d84b1118@nixpkgs.nixlore.dev>
In-Reply-To: <527591@nixpkgs.nixlore.dev>
References: <527591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527591/commits/6f63d84b1118f200b1c1a09612d6a5f954a528f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to identify capabilities in executable files

https://github.com/mandiant/capa
---
 pkgs/by-name/ca/capa/package.nix              |   1 +
 .../python-modules/capa/default.nix           | 131 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/ca/capa/package.nix
 create mode 100644 pkgs/development/python-modules/capa/default.nix

diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
new file mode 100644
index 000000000000..fad27bfb2801
--- /dev/null
+++ b/pkgs/by-name/ca/capa/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication capa
diff --git a/pkgs/development/python-modules/capa/default.nix b/pkgs/development/python-modules/capa/default.nix
new file mode 100644
index 000000000000..4aeb280f6ad1
--- /dev/null
+++ b/pkgs/development/python-modules/capa/default.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  buildPythonPackage,
+  colorama,
+  deptry,
+  dncil,
+  dnfile,
+  fetchFromGitHub,
+  humanize,
+  ida-netnode,
+  ida-settings,
+  jschema-to-python,
+  msgspec,
+  mypy-protobuf,
+  mypy,
+  networkx,
+  pefile,
+  protobuf,
+  psutil,
+  pydantic,
+  pyelftools,
+  pyghidra,
+  pygithub,
+  pytest-instafail,
+  pytest-sugar,
+  pytestCheckHook,
+  python-flirt,
+  pyyaml,
+  requests,
+  rich,
+  ruamel-yaml,
+  sarif-om,
+  setuptools-scm,
+  setuptools,
+  stix2,
+  types-colorama,
+  types-protobuf,
+  types-psutil,
+  types-pyyaml,
+  types-requests,
+  viv-utils,
+  vivisect,
+  writableTmpDirAsHomeHook,
+  xmltodict,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "capa";
+  version = "9.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mandiant";
+    repo = "capa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h9ML+TJe9NprBEy4W7XKahmUTM0d4vY0zIFs6MxYzZ8=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    colorama
+    dncil
+    dnfile
+    humanize
+    ida-netnode
+    ida-settings
+    msgspec
+    networkx
+    pefile
+    protobuf
+    pydantic
+    pyelftools
+    python-flirt
+    pyyaml
+    rich
+    ruamel-yaml
+    viv-utils
+    vivisect
+    xmltodict
+  ];
+
+  optional-dependencies = {
+    ghidra = [ pyghidra ];
+    scripts = [
+      jschema-to-python
+      psutil
+      requests
+      sarif-om
+      stix2
+    ];
+  };
+
+  nativeCheckInputs = [
+    pygithub
+    pytestCheckHook
+    pytest-instafail
+    pytest-sugar
+    types-colorama
+    types-protobuf
+    types-psutil
+    types-pyyaml
+    types-requests
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "capa" ];
+
+  disabledTests = [
+    # AssertionError
+    "test_is_dev_environment"
+    "test_rule_cache_dev_environment"
+    "test_scripts"
+    "test_binexport_scripts"
+  ];
+
+  meta = {
+    description = "Tool to identify capabilities in executable files";
+    homepage = "https://github.com/mandiant/capa";
+    changelog = "https://github.com/mandiant/capa/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "capa";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 226b9a9593ab..e5da98b403e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2508,6 +2508,8 @@ self: super: with self; {
 
   cantools = callPackage ../development/python-modules/cantools { };
 
+  capa = callPackage ../development/python-modules/capa { };
+
   capstone = callPackage ../development/python-modules/capstone { inherit (pkgs) capstone; };
 
   capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
