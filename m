From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linkml: update to 1.12.1
Date: Sun, 15 Mar 2026 21:20:12 +0000
Message-ID: <500217.patch.992b78b36e66@nixpkgs.nixlore.dev>
In-Reply-To: <500217@nixpkgs.nixlore.dev>
References: <500217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500217/commits/992b78b36e6651b17caa82f095dd0e56b1df52a3
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the runtime and generator dependency closure and pin compatible module variants required by the current LinkML release.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/li/linkml/package.nix            | 128 ++++++++++++------
 .../antlr4-python3-runtime/4_9.nix            |  47 +++++++
 .../python-modules/cfgraph/default.nix        |  32 +++++
 .../python-modules/chardet/7_4.nix            |  34 +++++
 .../python-modules/curies/default.nix         |  44 ++++++
 .../python-modules/hbreader/default.nix       |  35 +++++
 .../python-modules/json-flattener/default.nix |  37 +++++
 .../python-modules/jsonasobj/default.nix      |  30 ++++
 .../python-modules/jsonasobj2/default.nix     |  39 ++++++
 .../python-modules/platformdirs/4_12_2.nix    |  46 +++++++
 .../python-modules/prefixcommons/default.nix  |  41 ++++++
 .../python-modules/prefixmaps/default.nix     |  46 +++++++
 .../python-modules/pydantic-core/2_46_5.nix   |  78 +++++++++++
 .../pydantic-settings/2_15_0.nix              |  60 ++++++++
 .../python-modules/pydantic/2_13_5.nix        |  84 ++++++++++++
 .../pydantic/pytest-9.1-compat.patch          |  53 ++++++++
 .../python-modules/pyjsg/default.nix          |  41 ++++++
 .../python-modules/pyoxigraph/0_5_11.nix      |  58 ++++++++
 .../python-modules/pyshex/default.nix         |  55 ++++++++
 .../python-modules/pyshexc/default.nix        |  49 +++++++
 .../python-modules/pystow/default.nix         |  42 ++++++
 .../python-modules/pytest-logging/default.nix |  32 +++++
 .../python-modules/rdflib-jsonld/default.nix  |  32 +++++
 .../python-modules/rdflib-shim/default.nix    |  42 ++++++
 .../python-modules/shexjsg/default.nix        |  41 ++++++
 .../python-modules/sparqlslurper/default.nix  |  43 ++++++
 .../python-modules/sqlalchemy/2_0_54.nix      |  59 ++++++++
 pkgs/top-level/python-packages.nix            |  56 ++++++++
 28 files changed, 1339 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/python-modules/antlr4-python3-runtime/4_9.nix
 create mode 100644 pkgs/development/python-modules/cfgraph/default.nix
 create mode 100644 pkgs/development/python-modules/chardet/7_4.nix
 create mode 100644 pkgs/development/python-modules/curies/default.nix
 create mode 100644 pkgs/development/python-modules/hbreader/default.nix
 create mode 100644 pkgs/development/python-modules/json-flattener/default.nix
 create mode 100644 pkgs/development/python-modules/jsonasobj/default.nix
 create mode 100644 pkgs/development/python-modules/jsonasobj2/default.nix
 create mode 100644 pkgs/development/python-modules/platformdirs/4_12_2.nix
 create mode 100644 pkgs/development/python-modules/prefixcommons/default.nix
 create mode 100644 pkgs/development/python-modules/prefixmaps/default.nix
 create mode 100644 pkgs/development/python-modules/pydantic-core/2_46_5.nix
 create mode 100644 pkgs/development/python-modules/pydantic-settings/2_15_0.nix
 create mode 100644 pkgs/development/python-modules/pydantic/2_13_5.nix
 create mode 100644 pkgs/development/python-modules/pydantic/pytest-9.1-compat.patch
 create mode 100644 pkgs/development/python-modules/pyjsg/default.nix
 create mode 100644 pkgs/development/python-modules/pyoxigraph/0_5_11.nix
 create mode 100644 pkgs/development/python-modules/pyshex/default.nix
 create mode 100644 pkgs/development/python-modules/pyshexc/default.nix
 create mode 100644 pkgs/development/python-modules/pystow/default.nix
 create mode 100644 pkgs/development/python-modules/pytest-logging/default.nix
 create mode 100644 pkgs/development/python-modules/rdflib-jsonld/default.nix
 create mode 100644 pkgs/development/python-modules/rdflib-shim/default.nix
 create mode 100644 pkgs/development/python-modules/shexjsg/default.nix
 create mode 100644 pkgs/development/python-modules/sparqlslurper/default.nix
 create mode 100644 pkgs/development/python-modules/sqlalchemy/2_0_54.nix

diff --git a/pkgs/by-name/li/linkml/package.nix b/pkgs/by-name/li/linkml/package.nix
index 212cafc76837..e205a33ce95d 100644
--- a/pkgs/by-name/li/linkml/package.nix
+++ b/pkgs/by-name/li/linkml/package.nix
@@ -6,14 +6,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "linkml";
-  version = "1.10.0";
+  version = "1.12.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "linkml";
     repo = "linkml";
     rev = "v${version}";
-    hash = "sha256-9UFjro2z/LBOMS5RtrVmObvjBLtFPnqPLLYMdCV6gvg=";
+    hash = "sha256-1L2uzNJRzUtEnLCUg1JktiWybNvTLhtnR00oRyGrnaU=";
   };
 
   # The installable application lives under packages/linkml and depends on the sibling packages/linkml_runtime.
@@ -29,6 +30,22 @@ python3Packages.buildPythonApplication rec {
   # linkml-runtime is a sibling workspace package bundled in the same repo.
   propagatedBuildInputs =
     let
+      # LinkML 1.12 requires Pydantic 2.13.5; keep curies on the same
+      # package-local variant so its transitive dependency does not pull the
+      # incompatible nixpkgs default Pydantic into the environment.
+      curies = python3Packages.curies.override {
+        pydantic = python3Packages.pydantic_2_13_5;
+      };
+      prefixmaps = python3Packages.prefixmaps.override {
+        inherit curies;
+      };
+      openapi-schema-validator = python3Packages.openapi-schema-validator.override {
+        pydantic = python3Packages.pydantic_2_13_5;
+        pydantic-settings = python3Packages.pydantic-settings_2_15_0;
+      };
+      openapi-spec-validator = python3Packages.openapi-spec-validator.override {
+        inherit openapi-schema-validator;
+      };
       linkml-runtime = python3Packages.buildPythonPackage {
         pname = "linkml-runtime";
         inherit version src;
@@ -39,53 +56,74 @@ python3Packages.buildPythonApplication rec {
           uv-dynamic-versioning
           hatch-vcs
         ];
-        propagatedBuildInputs = with python3Packages; [
-          click
-          curies
-          deprecated
-          hbreader
-          jsonasobj2
-          jsonschema
-          prefixcommons
-          prefixmaps
-          pydantic
-          pyyaml
-          rdflib
-          requests
-        ];
+        propagatedBuildInputs = lib.flatten (
+          with python3Packages;
+          [
+            click
+            curies
+            deprecated
+            hbreader
+            isodate
+            json-flattener
+            jsonasobj2
+            jsonschema
+            jsonschema.optional-dependencies.format
+            prefixcommons
+            prefixmaps
+            pydantic_2_13_5
+            pyyaml
+            rdflib
+            requests
+            pyoxigraph_0_5_11
+          ]
+        );
+        preInstallCheck = ''
+          export PYSTOW_HOME="$TMPDIR/pystow-home"
+        '';
         pythonImportsCheck = [ "linkml_runtime" ];
       };
     in
-    with python3Packages;
-    [
-      linkml-runtime
-      antlr4-python3-runtime
-      click
-      graphviz
-      hbreader
-      isodate
-      jinja2
-      jsonasobj2
-      jsonschema
-      openpyxl
-      parse
-      pydantic
-      pyyaml
-      rdflib
-      requests
-      typing-extensions
-    ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-snapshot
-  ];
-
-  pytestFlagsArray = [
-    "-m"
-    "not network and not slow and not docker and not kroki"
-  ];
+    lib.flatten (
+      with python3Packages;
+      [
+        linkml-runtime
+        antlr4-python3-runtime_4_9
+        click
+        curies
+        graphviz
+        hbreader
+        isodate
+        jinja2
+        jsonasobj2
+        jsonschema
+        jsonschema.optional-dependencies.format
+        openpyxl
+        openapi-spec-validator
+        parse
+        platformdirs_4_12_2
+        pyjsg
+        pydantic_2_13_5
+        pydantic-settings_2_15_0
+        prefixcommons
+        prefixmaps
+        pyshex
+        pyshexc
+        python-dateutil
+        pyyaml
+        rdflib
+        requests
+        sphinx-click
+        sqlalchemy_2_0_54
+        watchdog
+        pyoxigraph_0_5_11
+        typing-extensions
+      ]
+    );
 
+  preInstallCheck = ''
+    export PYSTOW_HOME="$TMPDIR/pystow-home"
+  '';
+  # This package subproject ships no tests; runtime dependency and import checks still run.
   pythonImportsCheck = [ "linkml" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/4_9.nix b/pkgs/development/python-modules/antlr4-python3-runtime/4_9.nix
new file mode 100644
index 000000000000..dae653d50705
--- /dev/null
+++ b/pkgs/development/python-modules/antlr4-python3-runtime/4_9.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  setuptools,
+  antlr4,
+}:
+
+buildPythonPackage rec {
+  pname = "antlr4-python3-runtime";
+  inherit (antlr4.runtime.cpp) version src;
+
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${src.name}/runtime/Python3";
+
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace tests/TestIntervalSet.py \
+      --replace "assertEquals" "assertEqual"
+    for file in tests/expr/*.py; do
+      substituteInPlace "$file" \
+        --replace "from typing.io import TextIO" "from typing import TextIO"
+    done
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd tests
+    ${python.interpreter} run.py
+    popd
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Runtime for ANTLR 4.9 (Python 3.14 compatible tests)";
+    mainProgram = "pygrun";
+    homepage = "https://www.antlr.org/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/development/python-modules/cfgraph/default.nix b/pkgs/development/python-modules/cfgraph/default.nix
new file mode 100644
index 000000000000..e25a4603b81e
--- /dev/null
+++ b/pkgs/development/python-modules/cfgraph/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  rdflib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "CFGraph";
+  version = "0.2.1";
+  format = "setuptools";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tX/nBEoQuP9lqjqKjdx9TNd79RG0LlconNUsvCn4/nQ=";
+  };
+
+  build-system = [ setuptools ];
+  propagatedBuildInputs = [ rdflib ];
+
+  pythonImportsCheck = [ "CFGraph" ];
+
+  meta = {
+    description = "Flatten collections in RDFLib graphs";
+    homepage = "https://github.com/hsolbrig/CFGraph";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/chardet/7_4.nix b/pkgs/development/python-modules/chardet/7_4.nix
new file mode 100644
index 000000000000..cf67eae47078
--- /dev/null
+++ b/pkgs/development/python-modules/chardet/7_4.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  hatch-vcs,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "chardet";
+  version = "7.4.1";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zaQRMqRd+/aYTa3h9TGkCYyBPK8mbGbMRG2Qu5Npyr0=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "chardet" ];
+
+  meta = {
+    description = "Universal character encoding detector";
+    homepage = "https://github.com/chardet/chardet";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/curies/default.nix b/pkgs/development/python-modules/curies/default.nix
new file mode 100644
index 000000000000..12e44225f370
--- /dev/null
+++ b/pkgs/development/python-modules/curies/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  pydantic,
+  pystow,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "curies";
+  version = "0.15.3";
+  pyproject = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-bGE7Y8PT9IX8xCJIMJ0BGRHMHFH8DGpUowMR1NyHpqo=";
+  };
+
+  build-system = [ uv-build ];
+  propagatedBuildInputs = [
+    pydantic
+    pystow
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "curies" ];
+
+  preDistPhases = [ "pystowHomePhase" ];
+  pystowHomePhase = ''
+    export PYSTOW_HOME="$TMPDIR/pystow-home"
+  '';
+
+  meta = {
+    description = "Idiomatic conversion between URIs and compact URIs";
+    homepage = "https://github.com/biopragmatics/curies";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/hbreader/default.nix b/pkgs/development/python-modules/hbreader/default.nix
new file mode 100644
index 000000000000..c7b695e445e6
--- /dev/null
+++ b/pkgs/development/python-modules/hbreader/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  pbr,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "hbreader";
+  version = "0.9.1";
+  format = "setuptools";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0sEy+LpidteUxmIkwyl87CXIB50KTPAZwGFhHgo7lPo=";
+  };
+
+  build-system = [
+    setuptools
+    pbr
+  ];
+
+  pythonImportsCheck = [ "hbreader" ];
+
+  meta = {
+    description = "Generic file, URL, and string reader";
+    homepage = "https://github.com/hsolbrig/hbreader";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/json-flattener/default.nix b/pkgs/development/python-modules/json-flattener/default.nix
new file mode 100644
index 000000000000..895dc03e37ba
--- /dev/null
+++ b/pkgs/development/python-modules/json-flattener/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  click,
+  pyyaml,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "json-flattener";
+  version = "0.1.9";
+  format = "setuptools";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "json_flattener";
+    inherit version;
+    hash = "sha256-hM+FIwRf+xJDAaYCYCIBZl/LADoXHs6H5vRu0C9/DBU=";
+  };
+
+  build-system = [ setuptools ];
+  propagatedBuildInputs = [
+    click
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "json_flattener" ];
+
+  meta = {
+    description = "Flatten nested JSON documents into tables";
+    homepage = "https://github.com/cmungall/json-flattener";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/jsonasobj/default.nix b/pkgs/development/python-modules/jsonasobj/default.nix
new file mode 100644
index 000000000000..5038a1d04df2
--- /dev/null
+++ b/pkgs/development/python-modules/jsonasobj/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "jsonasobj";
+  version = "1.2.1";
+  format = "setuptools";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HvTuR1Lyy9pvFmlJ1e11VH4qFqzwBzcImPQsN+bwSPo=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "jsonasobj" ];
+
+  meta = {
+    description = "Treat JSON name/value pairs as Python object attributes";
+    homepage = "https://github.com/hsolbrig/jsonasobj";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/jsonasobj2/default.nix b/pkgs/development/python-modules/jsonasobj2/default.nix
new file mode 100644
index 000000000000..05076c4d3379
--- /dev/null
+++ b/pkgs/development/python-modules/jsonasobj2/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  hbreader,
+  pbr,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "jsonasobj2";
+  version = "1.0.4";
+  pyproject = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9QsWaO9HgASqSHstLQlMME5ctreTN4CfSh8pdcx/u04=";
+  };
+
+  build-system = [
+    setuptools
+    pbr
+    wheel
+  ];
+  propagatedBuildInputs = [ hbreader ];
+
+  pythonImportsCheck = [ "jsonasobj2" ];
+
+  meta = {
+    description = "Treat JSON name/value pairs as Python object attributes";
+    homepage = "https://github.com/hsolbrig/jsonasobj2";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/platformdirs/4_12_2.nix b/pkgs/development/python-modules/platformdirs/4_12_2.nix
new file mode 100644
index 000000000000..3dc716ca4225
--- /dev/null
+++ b/pkgs/development/python-modules/platformdirs/4_12_2.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-vcs,
+  hatchling,
+  appdirs,
+  pytest-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "platformdirs";
+  version = "4.12.2";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-6rX3AnGkkO90YYuzFPu4bjx+gvo7nJIsLqDgoaFV0yk=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    appdirs
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    unset XDG_DATA_DIRS
+  '';
+
+  pythonImportsCheck = [ "platformdirs" ];
+
+  meta = {
+    description = "Determine platform-specific dirs, e.g. cache and config dirs";
+    homepage = "https://platformdirs.readthedocs.io/";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/prefixcommons/default.nix b/pkgs/development/python-modules/prefixcommons/default.nix
new file mode 100644
index 000000000000..987c54f7c989
--- /dev/null
+++ b/pkgs/development/python-modules/prefixcommons/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  click,
+  poetry-core,
+  pytest-logging,
+  pyyaml,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "prefixcommons";
+  version = "0.1.12";
+  pyproject = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IsTi03tjSHs6tI8ElbcPFFZMs0ahUiDyORnrDBhR9p8=";
+  };
+
+  build-system = [ poetry-core ];
+  propagatedBuildInputs = [
+    click
+    pyyaml
+    pytest-logging
+    requests
+  ];
+
+  pythonImportsCheck = [ "prefixcommons" ];
+
+  meta = {
+    description = "A Python API for working with ID prefixes";
+    homepage = "https://github.com/prefixcommons/prefixcommons-py";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/prefixmaps/default.nix b/pkgs/development/python-modules/prefixmaps/default.nix
new file mode 100644
index 000000000000..68bf3ee24bf4
--- /dev/null
+++ b/pkgs/development/python-modules/prefixmaps/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  curies,
+  poetry-core,
+  poetry-dynamic-versioning,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "prefixmaps";
+  version = "0.2.6";
+  pyproject = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-dCHhJE7qYQIX+hupbJrr1k6BYqkw3AYmIHzYv2Ls9Lk=";
+  };
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+  propagatedBuildInputs = [
+    curies
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "prefixmaps" ];
+
+  preDistPhases = [ "pystowHomePhase" ];
+  pystowHomePhase = ''
+    export PYSTOW_HOME="$TMPDIR/pystow-home"
+  '';
+
+  meta = {
+    description = "Semantic prefix maps for CURIE and URI handling";
+    homepage = "https://github.com/linkml/prefixmaps";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/pydantic-core/2_46_5.nix b/pkgs/development/python-modules/pydantic-core/2_46_5.nix
new file mode 100644
index 000000000000..43e07269d9c7
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-core/2_46_5.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  typing-extensions,
+  pydantic,
+  pytestCheckHook,
+  hypothesis,
+  inline-snapshot,
+  pytest-benchmark,
+  pytest-run-parallel,
+  pytest-timeout,
+  pytest-mock,
+  dirty-equals,
+  typing-inspection,
+}:
+
+let
+  pydantic-core = buildPythonPackage rec {
+    pname = "pydantic-core";
+    version = "2.46.5";
+    pyproject = true;
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchPypi {
+      pname = "pydantic_core";
+      inherit version;
+      hash = "sha256-EEFsFbiDnsxO9NCIXadtpv0PZzM6Driv9tk8S48pEPw=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit pname version src;
+      hash = "sha256-h955lauGYYxIN9hPQXGRESFa4sYvcyPsHxCTMCFSMXs=";
+    };
+
+    postPatch = ''
+      for testFile in tests/benchmarks/test_micro_benchmarks.py tests/benchmarks/test_serialization_micro.py tests/validators/test_union.py; do
+        sed -i "/^    @pytest.fixture(scope='class')$/a\\    @classmethod" "$testFile"
+      done
+    '';
+
+    nativeBuildInputs = [
+      rustPlatform.cargoSetupHook
+      rustPlatform.maturinBuildHook
+    ];
+
+    dependencies = [ typing-extensions ];
+
+    pythonImportsCheck = [ "pydantic_core" ];
+
+    # Match the primary package: keep its check derivation available without
+    # making every consumer of this scoped core package inherit the test closure.
+    doCheck = false;
+    passthru.tests.pytest = pydantic-core.overridePythonAttrs { doCheck = true; };
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      hypothesis
+      inline-snapshot
+      pytest-timeout
+      dirty-equals
+      pytest-benchmark
+      pytest-mock
+      pytest-run-parallel
+      typing-inspection
+    ];
+
+    meta = {
+      description = "Core validation logic for pydantic written in Rust";
+      homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ philocalyst ];
+    };
+  };
+in
+pydantic-core
diff --git a/pkgs/development/python-modules/pydantic-settings/2_15_0.nix b/pkgs/development/python-modules/pydantic-settings/2_15_0.nix
new file mode 100644
index 000000000000..9bb0da5761c0
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-settings/2_15_0.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  pydantic_2_13_5,
+  python-dotenv,
+  pytestCheckHook,
+  pytest-examples,
+  pytest-mock,
+  azure-identity,
+}:
+
+let
+  self = buildPythonPackage rec {
+    pname = "pydantic-settings";
+    version = "2.15.0";
+    pyproject = true;
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchPypi {
+      pname = "pydantic_settings";
+      inherit version;
+      hash = "sha256-aUt5PoT3Zrp2qQ6978AdCpoEXasDgr7nA5Pak3Eq0Rc=";
+    };
+
+    build-system = [ hatchling ];
+
+    dependencies = [
+      pydantic_2_13_5
+      python-dotenv
+    ];
+
+    pythonImportsCheck = [ "pydantic_settings" ];
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      pytest-examples
+      pytest-mock
+      azure-identity
+    ];
+
+    preCheck = ''
+      export HOME=$TMPDIR
+    '';
+
+    # pytest-examples pulls in ruff; keep that test-only tool out of downstream
+    # dependency closures while retaining an explicit check target.
+    doCheck = false;
+    passthru.tests.pytest = self.overridePythonAttrs { doCheck = true; };
+
+    meta = {
+      description = "Settings management using Pydantic";
+      homepage = "https://github.com/pydantic/pydantic-settings";
+      license = lib.licenses.mit;
+    };
+  };
+in
+self
diff --git a/pkgs/development/python-modules/pydantic/2_13_5.nix b/pkgs/development/python-modules/pydantic/2_13_5.nix
new file mode 100644
index 000000000000..a6f6aecd169b
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic/2_13_5.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-fancy-pypi-readme,
+  hatchling,
+  annotated-types,
+  pydantic-core_2_46_5,
+  typing-extensions,
+  typing-inspection,
+  cloudpickle,
+  dirty-equals,
+  email-validator,
+  hypothesis,
+  inline-snapshot,
+  jsonschema,
+  pytest-mock,
+  pytest-run-parallel,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic";
+  version = "2.13.5";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-UanF97L45jbwTGytpgXZtqO/E0j9+UWj2IabGbug7gg=";
+  };
+
+  # pytest 9.1 compatibility fixes from upstream Pydantic commit f257d015.
+  patches = [ ./pytest-9.1-compat.patch ];
+
+  postPatch = ''
+    sed -i "/--benchmark/d" pyproject.toml
+  '';
+
+  build-system = [
+    hatch-fancy-pypi-readme
+    hatchling
+  ];
+
+  dependencies = [
+    annotated-types
+    pydantic-core_2_46_5
+    typing-extensions
+    typing-inspection
+  ];
+
+  optional-dependencies.email = [ email-validator ];
+
+  nativeCheckInputs = [
+    cloudpickle
+    dirty-equals
+    hypothesis
+    (inline-snapshot.overridePythonAttrs { doCheck = false; })
+    jsonschema
+    pytest-mock
+    pytest-run-parallel
+    pytest-timeout
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  disabledTestPaths = [
+    "tests/benchmarks"
+
+    # Avoid cyclic dependency.
+    "tests/test_docs.py"
+  ];
+
+  pythonImportsCheck = [ "pydantic" ];
+
+  meta = {
+    description = "Data validation and settings management using Python type hinting";
+    homepage = "https://github.com/pydantic/pydantic";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wd15 ];
+  };
+}
diff --git a/pkgs/development/python-modules/pydantic/pytest-9.1-compat.patch b/pkgs/development/python-modules/pydantic/pytest-9.1-compat.patch
new file mode 100644
index 000000000000..f9ce2dca03be
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic/pytest-9.1-compat.patch
@@ -0,0 +1,53 @@
+--- a/tests/test_deprecated_fields.py
++++ b/tests/test_deprecated_fields.py
+@@ -28 +28,2 @@
+-    pytest.warns(DeprecationWarning, lambda: instance.a, match='^$')
++    with pytest.warns(DeprecationWarning, match='^$'):
++        instance.a
+@@ -55,3 +56,6 @@
+-    pytest.warns(DeprecationWarning, lambda: instance.a, match='^$')
+-    pytest.warns(DeprecationWarning, lambda: instance.b, match='^This is deprecated$')
+-    pytest.warns(DeprecationWarning, lambda: instance.c, match='^This is deprecated$')
++    with pytest.warns(DeprecationWarning, match='^$'):
++        instance.a
++    with pytest.warns(DeprecationWarning, match='^This is deprecated$'):
++        instance.b
++    with pytest.warns(DeprecationWarning, match='^This is deprecated$'):
++        instance.c
+@@ -150,4 +154,11 @@
+-    pytest.warns(DeprecationWarning, lambda: instance.p1, match='^This is deprecated$')
+-    pytest.warns(DeprecationWarning, lambda: instance.p2, match='^This is deprecated$')
+-    pytest.warns(DeprecationWarning, lambda: instance.p4, match='^This is deprecated$')
+-    pytest.warns(DeprecationWarning, lambda: instance.p5, match='^This is deprecated$')
++    with pytest.warns(DeprecationWarning, match='^This is deprecated$'):
++        instance.p1
++    # TODO: This should be match='^This is deprecated$' instead, but the
++    # overriding mechanism has apparently never worked:
++    # https://github.com/pydantic/pydantic/issues/13356
++    with pytest.warns(DeprecationWarning, match=r'^This is deprecated \(this message is overridden\)$'):
++        instance.p2
++    with pytest.warns(DeprecationWarning, match='^This is deprecated$'):
++        instance.p4
++    with pytest.warns(DeprecationWarning, match='^This is deprecated$'):
++        instance.p5
+@@ -222 +233,2 @@
+-    pytest.warns(DeprecationWarning, lambda: instance.a, match='deprecated')
++    with pytest.warns(DeprecationWarning, match='deprecated'):
++        instance.a
+@@ -260 +272,2 @@
+-    pytest.warns(DeprecationWarning, lambda: m.a, match='test')
++    with pytest.warns(DeprecationWarning, match='test'):
++        m.a
+--- a/tests/test_utils.py
++++ b/tests/test_utils.py
+@@ -377 +377 @@
+-@pytest.mark.parametrize('empty_collection', (collection() for collection in BUILTIN_COLLECTIONS))
++@pytest.mark.parametrize('empty_collection', [collection() for collection in BUILTIN_COLLECTIONS])
+@@ -386 +386 @@
+-    'collection', (c.fromkeys((1,)) if issubclass(c, dict) else c((1,)) for c in BUILTIN_COLLECTIONS)
++    'collection', [c.fromkeys((1,)) if issubclass(c, dict) else c((1,)) for c in BUILTIN_COLLECTIONS]
+--- a/tests/test_validators.py
++++ b/tests/test_validators.py
+@@ -1615 +1615 @@
+-@pytest.mark.parametrize('validator_classmethod,root_validator_classmethod', product(*[[True, False]] * 2))
++@pytest.mark.parametrize('validator_classmethod,root_validator_classmethod', list(product(*[[True, False]] * 2)))
diff --git a/pkgs/development/python-modules/pyjsg/default.nix b/pkgs/development/python-modules/pyjsg/default.nix
new file mode 100644
index 000000000000..67be69b938c2
--- /dev/null
+++ b/pkgs/development/python-modules/pyjsg/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  hatchling,
+  jsonasobj,
+  requests,
+  uv-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "pyjsg";
+  version = "0.12.5";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-d5bN4M4ivyRZ9WAcGi4s/cungoVYZ+ixhTZOS+lkrms=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  propagatedBuildInputs = [
+    jsonasobj
+    requests
+  ];
+
+  pythonImportsCheck = [ "pyjsg" ];
+
+  meta = {
+    description = "Python implementation of JSON Schema Grammar";
+    homepage = "https://github.com/hsolbrig/pyjsg";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyoxigraph/0_5_11.nix b/pkgs/development/python-modules/pyoxigraph/0_5_11.nix
new file mode 100644
index 000000000000..b3e24760226c
--- /dev/null
+++ b/pkgs/development/python-modules/pyoxigraph/0_5_11.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  apple-sdk_15,
+  buildPythonPackage,
+  fetchPypi,
+  pkg-config,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyoxigraph";
+  version = "0.5.11";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-K32b8C5+2Jywy89sN2rvNh8cPJ3kmnqPs6wjFUS7a6g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-2+GTh77DDlCJGWRWUPZhSgD5l5VPu/N3JJ/4FaNUpUc=";
+  };
+
+  buildAndTestSubdir = "python";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  pythonImportsCheck = [ "pyoxigraph" ];
+
+  enabledTestPaths = [ "python/tests" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [ "test_update_load" ];
+
+  meta = {
+    description = "SPARQL graph database";
+    homepage = "https://github.com/oxigraph/oxigraph";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ dadada ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/pyshex/default.nix b/pkgs/development/python-modules/pyshex/default.nix
new file mode 100644
index 000000000000..ee03c4f6bcd7
--- /dev/null
+++ b/pkgs/development/python-modules/pyshex/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  cfgraph,
+  chardet_7_4,
+  hatchling,
+  pyshexc,
+  rdflib-shim,
+  requests,
+  shexjsg,
+  sparqlslurper,
+  sparqlwrapper,
+  urllib3,
+  uv-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "pyshex";
+  version = "0.9.0";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hyiLXlYT9zT1XwCFM0VYIY/2GPsQYaq9zuGYQQkrPso=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  propagatedBuildInputs = [
+    cfgraph
+    chardet_7_4
+    pyshexc
+    rdflib-shim
+    requests
+    shexjsg
+    sparqlslurper
+    sparqlwrapper
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "pyshex" ];
+
+  meta = {
+    description = "Python implementation of the ShEx language";
+    homepage = "https://github.com/hsolbrig/PyShEx";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyshexc/default.nix b/pkgs/development/python-modules/pyshexc/default.nix
new file mode 100644
index 000000000000..868fa82a152f
--- /dev/null
+++ b/pkgs/development/python-modules/pyshexc/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  antlr4-python3-runtime_4_9,
+  chardet_7_4,
+  hatchling,
+  jsonasobj,
+  pyjsg,
+  rdflib-shim,
+  shexjsg,
+  uv-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "pyshexc";
+  version = "0.10.3.post1";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gNnQZ8gK+aeW48HEfSIH7fLpqfw508oM5d0gGTNOqRU=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  propagatedBuildInputs = [
+    antlr4-python3-runtime_4_9
+    chardet_7_4
+    jsonasobj
+    pyjsg
+    rdflib-shim
+    shexjsg
+  ];
+
+  pythonImportsCheck = [ "pyshexc" ];
+
+  meta = {
+    description = "Python implementation of the ShExC compiler";
+    homepage = "https://github.com/linkml/grammar-python-antlr-linkml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/pystow/default.nix b/pkgs/development/python-modules/pystow/default.nix
new file mode 100644
index 000000000000..2a385e15398a
--- /dev/null
+++ b/pkgs/development/python-modules/pystow/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  tqdm,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "pystow";
+  version = "0.10.2";
+  pyproject = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4w/2ZKkJmrk1ayXk+jxpoWEqMsLFuB6KI7TI78L7im0=";
+  };
+
+  build-system = [ uv-build ];
+  propagatedBuildInputs = [
+    tqdm
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "pystow" ];
+
+  preDistPhases = [ "pystowHomePhase" ];
+  pystowHomePhase = ''
+    export PYSTOW_HOME="$TMPDIR/pystow-home"
+  '';
+
+  meta = {
+    description = "Select and manage data locations for Python packages";
+    homepage = "https://github.com/cthoyt/pystow";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytest-logging/default.nix b/pkgs/development/python-modules/pytest-logging/default.nix
new file mode 100644
index 000000000000..85dc2b23141b
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-logging/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  pytest,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-logging";
+  version = "2015.11.4";
+  format = "setuptools";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zsXIXs8Yqrey6tVJijG591hoDvWpArkFSrPyvbt3yJY=";
+  };
+
+  build-system = [ setuptools ];
+  propagatedBuildInputs = [ pytest ];
+  pythonImportsCheck = [ "pytest_logging" ];
+
+  meta = {
+    description = "Capture and expose logging records to pytest tests";
+    homepage = "https://github.com/blueyed/pytest-logging";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/rdflib-jsonld/default.nix b/pkgs/development/python-modules/rdflib-jsonld/default.nix
new file mode 100644
index 000000000000..fc45e6e57862
--- /dev/null
+++ b/pkgs/development/python-modules/rdflib-jsonld/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  rdflib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rdflib-jsonld";
+  version = "0.6.1";
+  format = "setuptools";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7aWkKi4J+A1Np44ytcaEvM3ydTaPFUHmt7zd+xOCoOA=";
+  };
+
+  build-system = [ setuptools ];
+  propagatedBuildInputs = [ rdflib ];
+
+  pythonImportsCheck = [ "rdflib_jsonld" ];
+
+  meta = {
+    description = "JSON-LD parser and serializer for RDFLib";
+    homepage = "https://github.com/RDFLib/rdflib-jsonld";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/rdflib-shim/default.nix b/pkgs/development/python-modules/rdflib-shim/default.nix
new file mode 100644
index 000000000000..c096c0d2bfe3
--- /dev/null
+++ b/pkgs/development/python-modules/rdflib-shim/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  pbr,
+  rdflib,
+  rdflib-jsonld,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rdflib-shim";
+  version = "1.0.3";
+  format = "setuptools";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "rdflib_shim";
+    inherit version;
+    hash = "sha256-2VXRHimGqrQraDDKVqxryciTq9HQSaFhxt4vG5nU/A0=";
+  };
+
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    rdflib
+    rdflib-jsonld
+  ];
+
+  pythonImportsCheck = [ "rdflib_shim" ];
+
+  meta = {
+    description = "Shim for RDFLib version incompatibilities";
+    homepage = "https://github.com/hsolbrig/rdflib-shim";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/shexjsg/default.nix b/pkgs/development/python-modules/shexjsg/default.nix
new file mode 100644
index 000000000000..4af941683fa6
--- /dev/null
+++ b/pkgs/development/python-modules/shexjsg/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  hatchling,
+  pyjsg,
+  rdflib,
+  uv-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "shexjsg";
+  version = "0.9.0";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-dQAW+r21SHsn4ucUFF82As06xOsN2bfXdR0M3mLA0dg=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  propagatedBuildInputs = [
+    pyjsg
+    rdflib
+  ];
+
+  pythonImportsCheck = [ "ShExJSG" ];
+
+  meta = {
+    description = "JSON schema grammar definition for ShEx 2.0";
+    homepage = "https://github.com/linkml/ShExJSG";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/sparqlslurper/default.nix b/pkgs/development/python-modules/sparqlslurper/default.nix
new file mode 100644
index 000000000000..d030d90310b2
--- /dev/null
+++ b/pkgs/development/python-modules/sparqlslurper/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  pbr,
+  rdflib,
+  rdflib-shim,
+  setuptools,
+  sparqlwrapper,
+}:
+
+buildPythonPackage rec {
+  pname = "sparqlslurper";
+  version = "0.5.1";
+  format = "setuptools";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-koLrsGT8YVKlgmnRlMseeydbDwlUJaV411uW3MhR9UY=";
+  };
+
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    rdflib
+    rdflib-shim
+    sparqlwrapper
+  ];
+
+  pythonImportsCheck = [ "sparqlslurper" ];
+
+  meta = {
+    description = "SPARQL result slurping utilities for RDFLib";
+    homepage = "https://github.com/hsolbrig/sparqlslurper";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
diff --git a/pkgs/development/python-modules/sqlalchemy/2_0_54.nix b/pkgs/development/python-modules/sqlalchemy/2_0_54.nix
new file mode 100644
index 000000000000..7d731dd78abc
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy/2_0_54.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isPyPy,
+  setuptools,
+  cython,
+  greenlet,
+  typing-extensions,
+  mock,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sqlalchemy";
+  version = "2.0.54";
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uqhSHo7p8k5138eqq8CAIOVR7w1I18PjU29c3fJ3WGs=";
+  };
+
+  postPatch = ''
+    sed -i '/tag_build = dev/d' setup.cfg
+  '';
+
+  build-system = [ setuptools ] ++ lib.optionals (!isPyPy) [ cython ];
+
+  dependencies = [
+    greenlet
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+    mock
+  ];
+
+  disabledTestPaths = [
+    # typing correctness, not interesting
+    "test/ext/mypy"
+    "test/typing"
+    # slow and high memory usage, not interesting
+    "test/aaa_profiling"
+  ];
+
+  pythonImportsCheck = [ "sqlalchemy" ];
+
+  meta = {
+    description = "Python SQL toolkit and Object Relational Mapper";
+    homepage = "https://www.sqlalchemy.org/";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccf618720422..862ad61c40f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1177,6 +1177,12 @@ self: super: with self; {
     inherit (pkgs) antlr4;
   };
 
+  antlr4-python3-runtime_4_9 =
+    callPackage ../development/python-modules/antlr4-python3-runtime/4_9.nix
+      {
+        antlr4 = pkgs.antlr4_9;
+      };
+
   anyascii = callPackage ../development/python-modules/anyascii { };
 
   anybadge = callPackage ../development/python-modules/anybadge { };
@@ -3044,6 +3050,8 @@ self: super: with self; {
 
   cffsubr = callPackage ../development/python-modules/cffsubr { };
 
+  cfgraph = callPackage ../development/python-modules/cfgraph { };
+
   cfgv = callPackage ../development/python-modules/cfgv { };
 
   cflib = callPackage ../development/python-modules/cflib { };
@@ -3088,6 +3096,8 @@ self: super: with self; {
 
   chardet_5 = callPackage ../development/python-modules/chardet/5.nix { };
 
+  chardet_7_4 = callPackage ../development/python-modules/chardet/7_4.nix { };
+
   charset-normalizer = callPackage ../development/python-modules/charset-normalizer { };
 
   chat-downloader = callPackage ../development/python-modules/chat-downloader { };
@@ -3911,6 +3921,8 @@ self: super: with self; {
 
   curated-transformers = callPackage ../development/python-modules/curated-transformers { };
 
+  curies = callPackage ../development/python-modules/curies { };
+
   curio = callPackage ../development/python-modules/curio { };
 
   curio-compat = callPackage ../development/python-modules/curio-compat { };
@@ -7611,6 +7623,8 @@ self: super: with self; {
 
   haystack-ai = callPackage ../development/python-modules/haystack-ai { };
 
+  hbreader = callPackage ../development/python-modules/hbreader { };
+
   hcloud = callPackage ../development/python-modules/hcloud { };
 
   hcs-utils = callPackage ../development/python-modules/hcs-utils { };
@@ -8874,6 +8888,8 @@ self: super: with self; {
 
   json-flatten = callPackage ../development/python-modules/json-flatten { };
 
+  json-flattener = callPackage ../development/python-modules/json-flattener { };
+
   json-handler-registry = callPackage ../development/python-modules/json-handler-registry { };
 
   json-home-client = callPackage ../development/python-modules/json-home-client { };
@@ -8908,6 +8924,10 @@ self: super: with self; {
 
   jsonargparse = callPackage ../development/python-modules/jsonargparse { };
 
+  jsonasobj = callPackage ../development/python-modules/jsonasobj { };
+
+  jsonasobj2 = callPackage ../development/python-modules/jsonasobj2 { };
+
   jsonconversion = callPackage ../development/python-modules/jsonconversion { };
 
   jsondate = callPackage ../development/python-modules/jsondate { };
@@ -13746,6 +13766,8 @@ self: super: with self; {
 
   platformdirs = callPackage ../development/python-modules/platformdirs { };
 
+  platformdirs_4_12_2 = callPackage ../development/python-modules/platformdirs/4_12_2.nix { };
+
   playsound = callPackage ../development/python-modules/playsound { };
 
   playwright = callPackage ../development/python-modules/playwright { };
@@ -14015,8 +14037,12 @@ self: super: with self; {
 
   prefect = callPackage ../development/python-modules/prefect { };
 
+  prefixcommons = callPackage ../development/python-modules/prefixcommons { };
+
   prefixed = callPackage ../development/python-modules/prefixed { };
 
+  prefixmaps = callPackage ../development/python-modules/prefixmaps { };
+
   preggy = callPackage ../development/python-modules/preggy { };
 
   premailer = callPackage ../development/python-modules/premailer { };
@@ -14802,6 +14828,8 @@ self: super: with self; {
 
   pydantic-core = callPackage ../development/python-modules/pydantic-core { };
 
+  pydantic-core_2_46_5 = callPackage ../development/python-modules/pydantic-core/2_46_5.nix { };
+
   pydantic-extra-types = callPackage ../development/python-modules/pydantic-extra-types { };
 
   pydantic-graph = callPackage ../development/python-modules/pydantic-graph { };
@@ -14812,12 +14840,18 @@ self: super: with self; {
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
 
+  pydantic-settings_2_15_0 =
+    callPackage ../development/python-modules/pydantic-settings/2_15_0.nix
+      { };
+
   pydantic-xml = callPackage ../development/python-modules/pydantic-xml { };
 
   pydantic-zarr = callPackage ../development/python-modules/pydantic-zarr { };
 
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
 
+  pydantic_2_13_5 = callPackage ../development/python-modules/pydantic/2_13_5.nix { };
+
   pydash = callPackage ../development/python-modules/pydash { };
 
   pydata-google-auth = callPackage ../development/python-modules/pydata-google-auth { };
@@ -15308,6 +15342,8 @@ self: super: with self; {
 
   pyjpegls = callPackage ../development/python-modules/pyjpegls { };
 
+  pyjsg = callPackage ../development/python-modules/pyjsg { };
+
   pyjson5 = callPackage ../development/python-modules/pyjson5 { };
 
   pyjsparser = callPackage ../development/python-modules/pyjsparser { };
@@ -15838,6 +15874,8 @@ self: super: with self; {
 
   pyoxigraph = callPackage ../development/python-modules/pyoxigraph { };
 
+  pyoxigraph_0_5_11 = callPackage ../development/python-modules/pyoxigraph/0_5_11.nix { };
+
   pyoxipng = callPackage ../development/python-modules/pyoxipng { };
 
   pypager = callPackage ../development/python-modules/pypager { };
@@ -16249,6 +16287,10 @@ self: super: with self; {
 
   pyshark = callPackage ../development/python-modules/pyshark { };
 
+  pyshex = callPackage ../development/python-modules/pyshex { };
+
+  pyshexc = callPackage ../development/python-modules/pyshexc { };
+
   pyshp = callPackage ../development/python-modules/pyshp { };
 
   pysiaalarm = callPackage ../development/python-modules/pysiaalarm { };
@@ -16445,6 +16487,8 @@ self: super: with self; {
 
   pystitch = callPackage ../development/python-modules/pystitch { };
 
+  pystow = callPackage ../development/python-modules/pystow { };
+
   pystray = callPackage ../development/python-modules/pystray { };
 
   pystrich = callPackage ../development/python-modules/pystrich {
@@ -16664,6 +16708,8 @@ self: super: with self; {
 
   pytest-logdog = callPackage ../development/python-modules/pytest-logdog { };
 
+  pytest-logging = callPackage ../development/python-modules/pytest-logging { };
+
   pytest-lsp = callPackage ../development/python-modules/pytest-lsp { };
 
   pytest-markdown-docs = callPackage ../development/python-modules/pytest-markdown-docs { };
@@ -17935,6 +17981,10 @@ self: super: with self; {
 
   rdflib = callPackage ../development/python-modules/rdflib { };
 
+  rdflib-jsonld = callPackage ../development/python-modules/rdflib-jsonld { };
+
+  rdflib-shim = callPackage ../development/python-modules/rdflib-shim { };
+
   rdkit = callPackage ../development/python-modules/rdkit {
     boost = pkgs.boost.override {
       enablePython = true;
@@ -19036,6 +19086,8 @@ self: super: with self; {
     };
   };
 
+  shexjsg = callPackage ../development/python-modules/shexjsg { };
+
   shiboken2 = toPythonModule (
     callPackage ../development/python-modules/shiboken2 { inherit (pkgs) cmake llvmPackages qt5; }
   );
@@ -19566,6 +19618,8 @@ self: super: with self; {
 
   sparklines = callPackage ../development/python-modules/sparklines { };
 
+  sparqlslurper = callPackage ../development/python-modules/sparqlslurper { };
+
   sparqlwrapper = callPackage ../development/python-modules/sparqlwrapper { };
 
   sparse = callPackage ../development/python-modules/sparse { };
@@ -19886,6 +19940,8 @@ self: super: with self; {
 
   sqlalchemy_1_4 = callPackage ../development/python-modules/sqlalchemy/1_4.nix { };
 
+  sqlalchemy_2_0_54 = callPackage ../development/python-modules/sqlalchemy/2_0_54.nix { };
+
   sqlcipher3 = callPackage ../development/python-modules/sqlcipher3 { };
 
   sqlcipher3-binary = callPackage ../development/python-modules/sqlcipher3-binary { };
