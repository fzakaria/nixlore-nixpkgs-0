From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flare-capa: rename
Date: Tue, 29 Sep 2026 07:37:50 +0000
Message-ID: <568169.patch.1e5202adb8db@nixpkgs.nixlore.dev>
In-Reply-To: <568169@nixpkgs.nixlore.dev>
References: <568169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568169/commits/1e5202adb8db0c1253f6551a4674d77c82d5b784
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capa/package.nix              |   2 +-
 .../python-modules/capa/default.nix           | 131 ------------------
 .../python-modules/flare-capa/default.nix     | 131 ++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   4 +-
 5 files changed, 135 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/development/python-modules/capa/default.nix
 create mode 100644 pkgs/development/python-modules/flare-capa/default.nix

diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
index fad27bfb2801..f9b436fcaf4b 100644
--- a/pkgs/by-name/ca/capa/package.nix
+++ b/pkgs/by-name/ca/capa/package.nix
@@ -1 +1 @@
-{ python3Packages }: with python3Packages; toPythonApplication capa
+{ python3Packages }: with python3Packages; toPythonApplication flare-capa
diff --git a/pkgs/development/python-modules/capa/default.nix b/pkgs/development/python-modules/capa/default.nix
deleted file mode 100644
index 4aeb280f6ad1..000000000000
--- a/pkgs/development/python-modules/capa/default.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  colorama,
-  deptry,
-  dncil,
-  dnfile,
-  fetchFromGitHub,
-  humanize,
-  ida-netnode,
-  ida-settings,
-  jschema-to-python,
-  msgspec,
-  mypy-protobuf,
-  mypy,
-  networkx,
-  pefile,
-  protobuf,
-  psutil,
-  pydantic,
-  pyelftools,
-  pyghidra,
-  pygithub,
-  pytest-instafail,
-  pytest-sugar,
-  pytestCheckHook,
-  python-flirt,
-  pyyaml,
-  requests,
-  rich,
-  ruamel-yaml,
-  sarif-om,
-  setuptools-scm,
-  setuptools,
-  stix2,
-  types-colorama,
-  types-protobuf,
-  types-psutil,
-  types-pyyaml,
-  types-requests,
-  viv-utils,
-  vivisect,
-  writableTmpDirAsHomeHook,
-  xmltodict,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "capa";
-  version = "9.4.0";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "mandiant";
-    repo = "capa";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-h9ML+TJe9NprBEy4W7XKahmUTM0d4vY0zIFs6MxYzZ8=";
-    fetchSubmodules = true;
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    colorama
-    dncil
-    dnfile
-    humanize
-    ida-netnode
-    ida-settings
-    msgspec
-    networkx
-    pefile
-    protobuf
-    pydantic
-    pyelftools
-    python-flirt
-    pyyaml
-    rich
-    ruamel-yaml
-    viv-utils
-    vivisect
-    xmltodict
-  ];
-
-  optional-dependencies = {
-    ghidra = [ pyghidra ];
-    scripts = [
-      jschema-to-python
-      psutil
-      requests
-      sarif-om
-      stix2
-    ];
-  };
-
-  nativeCheckInputs = [
-    pygithub
-    pytestCheckHook
-    pytest-instafail
-    pytest-sugar
-    types-colorama
-    types-protobuf
-    types-psutil
-    types-pyyaml
-    types-requests
-    writableTmpDirAsHomeHook
-  ];
-
-  pythonImportsCheck = [ "capa" ];
-
-  disabledTests = [
-    # AssertionError
-    "test_is_dev_environment"
-    "test_rule_cache_dev_environment"
-    "test_scripts"
-    "test_binexport_scripts"
-  ];
-
-  meta = {
-    description = "Tool to identify capabilities in executable files";
-    homepage = "https://github.com/mandiant/capa";
-    changelog = "https://github.com/mandiant/capa/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "capa";
-  };
-})
diff --git a/pkgs/development/python-modules/flare-capa/default.nix b/pkgs/development/python-modules/flare-capa/default.nix
new file mode 100644
index 000000000000..0b7016668c6a
--- /dev/null
+++ b/pkgs/development/python-modules/flare-capa/default.nix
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
+  pname = "flare-capa";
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
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3c5c2369bcd8..857bf22e50a7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -156,6 +156,7 @@ mapAliases {
   bz2file = throw "'bz2file' has beem removed, as it was not longed maintained upstream since 2020"; # added 2025-08-26
   calysto-scheme = throw "'calysto-scheme' has been removed as it is no longer maintained upstream"; # Added 2026-01-31
   can = throw "'can' has been renamed to/replaced by 'python-can'"; # Converted to throw 2025-10-29
+  capa = flare-capa; # added 2026-09-29
   casbin = pycasbin; # added 2025-06-12
   cchardet = throw "'cchardet' has been renamed to/replaced by 'faust-cchardet'"; # Converted to throw 2025-10-29
   chai = throw "'chai' has been removed as it is no longer maintained upstream and the repository was archived"; # Added 2026-06-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef18a7b2f4d5..33a47ed0c3b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2877,8 +2877,6 @@ self: super: with self; {
 
   cantools = callPackage ../development/python-modules/cantools { };
 
-  capa = callPackage ../development/python-modules/capa { };
-
   capstone = callPackage ../development/python-modules/capstone { inherit (pkgs) capstone; };
 
   capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
@@ -6201,6 +6199,8 @@ self: super: with self; {
 
   flammkuchen = callPackage ../development/python-modules/flammkuchen { };
 
+  flare-capa = callPackage ../development/python-modules/flare-capa { };
+
   flasgger = callPackage ../development/python-modules/flasgger { };
 
   flash-attn = callPackage ../development/python-modules/flash-attn { };
