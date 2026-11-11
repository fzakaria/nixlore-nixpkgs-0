From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.arelle-release: rename from arelle, fix metadata check
Date: Wed, 11 Nov 2026 12:20:48 +0000
Message-ID: <586694.patch.c1a029ecc7ef@nixpkgs.nixlore.dev>
In-Reply-To: <586694@nixpkgs.nixlore.dev>
References: <586694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586694/commits/c1a029ecc7ef2331f75e93c780ebc4f6a0e36786
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arelle-release/default.nix | 174 ++++++++++++++++++
 .../arelle-release/test-cli.nix               | 118 ++++++++++++
 .../python-modules/arelle/default.nix         | 174 ------------------
 .../python-modules/arelle/test-cli.nix        | 118 ------------
 pkgs/top-level/all-packages.nix               |   2 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 7 files changed, 295 insertions(+), 294 deletions(-)
 create mode 100644 pkgs/development/python-modules/arelle-release/default.nix
 create mode 100644 pkgs/development/python-modules/arelle-release/test-cli.nix
 delete mode 100644 pkgs/development/python-modules/arelle/default.nix
 delete mode 100644 pkgs/development/python-modules/arelle/test-cli.nix

diff --git a/pkgs/development/python-modules/arelle-release/default.nix b/pkgs/development/python-modules/arelle-release/default.nix
new file mode 100644
index 000000000000..c0c44ac14b14
--- /dev/null
+++ b/pkgs/development/python-modules/arelle-release/default.nix
@@ -0,0 +1,174 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+
+  bottle,
+  certifi,
+  filelock,
+  isodate,
+  jaconv,
+  jsonschema,
+  lxml,
+  numpy,
+  openpyxl,
+  pillow,
+  pyparsing,
+  python-dateutil,
+  regex,
+  truststore,
+  typing-extensions,
+
+  gui ? true,
+  tkinter,
+
+  aniso8601,
+  cheroot,
+  graphviz,
+  holidays,
+  matplotlib,
+  pg8000,
+  pycryptodome,
+  pymysql,
+  pyodbc,
+  pytz,
+  rdflib,
+  tinycss2,
+  tornado,
+
+  sphinxHook,
+  sphinx-autodoc2,
+  myst-parser,
+  sphinx-copybutton,
+  furo,
+
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  boto3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "arelle-release";
+  version = "2.39.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Arelle";
+    repo = "Arelle";
+    tag = finalAttrs.version;
+    hash = "sha256-oMZZCmZyUfCP3qe3FMHmR9IbmtDcKLS5NHmnWQJ8TZQ=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail \
+        'requires = ["setuptools>=82,<83", "wheel>=0.46,<0.47", "setuptools_scm>=10.0,<11.0"]' \
+        'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
+  '';
+
+  pythonRelaxDeps = [
+    "pillow" # pillow's current version is above what arelle officially supports, but it should be fine
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    bottle
+    certifi
+    filelock
+    isodate
+    jaconv
+    jsonschema
+    lxml
+    numpy
+    openpyxl
+    pillow
+    pyparsing
+    python-dateutil
+    regex
+    truststore
+    typing-extensions
+  ]
+  ++ lib.optionals gui [ tkinter ];
+
+  optional-dependencies = {
+    crypto = [ pycryptodome ];
+    db = [
+      # cx-oracle # Unfree
+      pg8000
+      pymysql
+      pyodbc
+      rdflib
+    ];
+    efm = [
+      aniso8601
+      holidays
+      matplotlib
+      pytz
+    ];
+    esef = [ tinycss2 ];
+    objectmaker = [ graphviz ];
+    # viewer = [ ixbrl-viewer ]; # Not yet packaged
+    webserver = [
+      cheroot
+      tornado
+    ];
+    xule = [ aniso8601 ];
+  };
+
+  nativeBuildInputs = [
+    # deps for docs
+    sphinxHook
+    sphinx-autodoc2
+    myst-parser
+    sphinx-copybutton
+    furo
+  ];
+
+  # the arelleGUI executable doesn't work when the gui option is false
+  postInstall = lib.optionalString (!gui) ''
+    find $out/bin -name "*arelleGUI*" -delete
+  '';
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    boto3
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  disabledTestPaths = [
+    "tests/integration_tests"
+  ]
+  ++ lib.optionals (!gui) [
+    # these tests import tkinter
+    "tests/unit_tests/arelle/test_updater.py"
+    "tests/unit_tests/arelle/test_import.py"
+  ];
+
+  meta = {
+    description = "Open source XBRL platform";
+    longDescription = ''
+      An open source facility for XBRL, the eXtensible Business Reporting
+      Language supporting various standards, exposed through a Python or
+      REST API ${lib.optionalString gui " and a graphical user interface"}.
+    '';
+    mainProgram = "arelle";
+    homepage = "http://arelle.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      tomasajt
+      roberth
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/arelle-release/test-cli.nix b/pkgs/development/python-modules/arelle-release/test-cli.nix
new file mode 100644
index 000000000000..2b8c0187ecc5
--- /dev/null
+++ b/pkgs/development/python-modules/arelle-release/test-cli.nix
@@ -0,0 +1,118 @@
+# Run with:
+#   cd nixpkgs
+#   nix-build -A python3Packages.arelle.passthru.tests.cli
+#
+# Note: These are uninteresting generated smoke tests to verify basic functionality
+{
+  lib,
+  runCommand,
+  arelle,
+  python,
+}:
+
+runCommand "arelle-test-cli${lib.optionalString (!arelle.hasGUI) "-headless"}"
+  {
+    nativeBuildInputs = [ arelle ];
+  }
+  ''
+    # Set up temporary home directory
+    export HOME=$(mktemp -d)
+
+    # Test basic CLI commands work with proper assertions
+    arelleCmdLine --version --disablePersistentConfig 2>&1 | grep "Arelle(r) ${arelle.version}" > /dev/null
+    arelleCmdLine --help --disablePersistentConfig 2>&1 | grep "Usage: arelleCmdLine \[options\]" > /dev/null
+    arelleCmdLine --about --disablePersistentConfig 2>&1 | grep "An open source XBRL platform" > /dev/null
+
+    ${lib.optionalString arelle.hasGUI ''
+      # check if the arelleGUI command is available
+      command -v arelleGUI
+    ''}
+
+    # Create a simple but valid XBRL instance for testing validation functionality
+    cat > test-instance.xbrl << 'EOF'
+    <?xml version="1.0" encoding="UTF-8"?>
+    <xbrl xmlns="http://www.xbrl.org/2003/instance"
+          xmlns:link="http://www.xbrl.org/2003/linkbase"
+          xmlns:xlink="http://www.w3.org/1999/xlink">
+
+      <link:schemaRef xlink:href="http://www.xbrl.org/2003/xbrl-instance-2003-12-31.xsd" xlink:type="simple"/>
+
+      <context id="test_context">
+        <entity>
+          <identifier scheme="http://example.com/entities">TEST_ENTITY</identifier>
+        </entity>
+        <period>
+          <instant>2023-12-31</instant>
+        </period>
+      </context>
+
+    </xbrl>
+    EOF
+
+    # Also create a minimal test schema for more comprehensive testing
+    cat > test-schema.xsd << 'EOF'
+    <?xml version="1.0" encoding="UTF-8"?>
+    <schema xmlns="http://www.w3.org/2001/XMLSchema"
+            xmlns:xbrli="http://www.xbrl.org/2003/instance"
+            xmlns:link="http://www.xbrl.org/2003/linkbase"
+            xmlns:xlink="http://www.w3.org/1999/xlink"
+            xmlns:test="http://example.com/test"
+            targetNamespace="http://example.com/test"
+            elementFormDefault="qualified">
+
+      <import namespace="http://www.xbrl.org/2003/instance"
+              schemaLocation="http://www.xbrl.org/2003/xbrl-instance-2003-12-31.xsd"/>
+
+      <element name="TestElement" type="xbrli:stringItemType"
+                substitutionGroup="xbrli:item" xbrli:periodType="instant"/>
+
+    </schema>
+    EOF
+
+    # Test XBRL validation functionality
+    arelleCmdLine \
+      --file test-instance.xbrl \
+      --validate \
+      --disablePersistentConfig \
+      --internetConnectivity=offline \
+      --logLevel=info 2>&1 | grep "\[info\] validated in .* secs - .*test-instance.xbrl" > /dev/null
+
+    # Test with the built-in empty instance from arelle config
+    arelleCmdLine \
+      --file "${arelle}/${python.sitePackages}/arelle/config/empty-instance.xml" \
+      --validate \
+      --disablePersistentConfig \
+      --internetConnectivity=offline \
+      --logLevel=info 2>&1 | grep "\[info\] validated in .* secs - .*empty-instance.xml" > /dev/null
+
+    # Test formula functionality (without running - just checking it loads)
+    arelleCmdLine \
+      --file test-instance.xbrl \
+      --formula=none \
+      --disablePersistentConfig \
+      --internetConnectivity=offline 2>&1 | grep "\[info\] loaded in .* secs.*test-instance.xbrl" > /dev/null
+
+    # Test facts output functionality
+    TEMP_DIR=$(mktemp -d)
+    arelleCmdLine \
+      --file test-instance.xbrl \
+      --facts="$TEMP_DIR/test-facts.csv" \
+      --disablePersistentConfig \
+      --internetConnectivity=offline 2>&1 | grep "\[info\] loaded in .* secs.*test-instance.xbrl" > /dev/null
+
+    # Test schema validation
+    arelleCmdLine \
+      --file test-schema.xsd \
+      --validate \
+      --disablePersistentConfig \
+      --internetConnectivity=offline \
+      --logLevel=info 2>&1 | grep "\[info\] validated in .* secs - .*test-schema.xsd" > /dev/null
+
+    # Test disclosure system validation option
+    arelleCmdLine \
+      --disclosureSystem=help \
+      --disablePersistentConfig 2>&1 | grep "Disclosure system choices:" > /dev/null
+
+    # Create success marker
+    touch $out
+  ''
diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
deleted file mode 100644
index 9160be10e17e..000000000000
--- a/pkgs/development/python-modules/arelle/default.nix
+++ /dev/null
@@ -1,174 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  setuptools,
-  setuptools-scm,
-
-  bottle,
-  certifi,
-  filelock,
-  isodate,
-  jaconv,
-  jsonschema,
-  lxml,
-  numpy,
-  openpyxl,
-  pillow,
-  pyparsing,
-  python-dateutil,
-  regex,
-  truststore,
-  typing-extensions,
-
-  gui ? true,
-  tkinter,
-
-  aniso8601,
-  cheroot,
-  graphviz,
-  holidays,
-  matplotlib,
-  pg8000,
-  pycryptodome,
-  pymysql,
-  pyodbc,
-  pytz,
-  rdflib,
-  tinycss2,
-  tornado,
-
-  sphinxHook,
-  sphinx-autodoc2,
-  myst-parser,
-  sphinx-copybutton,
-  furo,
-
-  writableTmpDirAsHomeHook,
-  pytestCheckHook,
-  boto3,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "arelle${lib.optionalString (!gui) "-headless"}";
-  version = "2.39.10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Arelle";
-    repo = "Arelle";
-    tag = finalAttrs.version;
-    hash = "sha256-oMZZCmZyUfCP3qe3FMHmR9IbmtDcKLS5NHmnWQJ8TZQ=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail \
-        'requires = ["setuptools>=82,<83", "wheel>=0.46,<0.47", "setuptools_scm>=10.0,<11.0"]' \
-        'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
-  '';
-
-  pythonRelaxDeps = [
-    "pillow" # pillow's current version is above what arelle officially supports, but it should be fine
-  ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    bottle
-    certifi
-    filelock
-    isodate
-    jaconv
-    jsonschema
-    lxml
-    numpy
-    openpyxl
-    pillow
-    pyparsing
-    python-dateutil
-    regex
-    truststore
-    typing-extensions
-  ]
-  ++ lib.optionals gui [ tkinter ];
-
-  optional-dependencies = {
-    crypto = [ pycryptodome ];
-    db = [
-      # cx-oracle # Unfree
-      pg8000
-      pymysql
-      pyodbc
-      rdflib
-    ];
-    efm = [
-      aniso8601
-      holidays
-      matplotlib
-      pytz
-    ];
-    esef = [ tinycss2 ];
-    objectmaker = [ graphviz ];
-    # viewer = [ ixbrl-viewer ]; # Not yet packaged
-    webserver = [
-      cheroot
-      tornado
-    ];
-    xule = [ aniso8601 ];
-  };
-
-  nativeBuildInputs = [
-    # deps for docs
-    sphinxHook
-    sphinx-autodoc2
-    myst-parser
-    sphinx-copybutton
-    furo
-  ];
-
-  # the arelleGUI executable doesn't work when the gui option is false
-  postInstall = lib.optionalString (!gui) ''
-    find $out/bin -name "*arelleGUI*" -delete
-  '';
-
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-    pytestCheckHook
-    boto3
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  disabledTestPaths = [
-    "tests/integration_tests"
-  ]
-  ++ lib.optionals (!gui) [
-    # these tests import tkinter
-    "tests/unit_tests/arelle/test_updater.py"
-    "tests/unit_tests/arelle/test_import.py"
-  ];
-
-  meta = {
-    description = "Open source XBRL platform";
-    longDescription = ''
-      An open source facility for XBRL, the eXtensible Business Reporting
-      Language supporting various standards, exposed through a Python or
-      REST API ${lib.optionalString gui " and a graphical user interface"}.
-    '';
-    mainProgram = "arelle";
-    homepage = "http://arelle.org/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      tomasajt
-      roberth
-    ];
-  };
-})
diff --git a/pkgs/development/python-modules/arelle/test-cli.nix b/pkgs/development/python-modules/arelle/test-cli.nix
deleted file mode 100644
index 2b8c0187ecc5..000000000000
--- a/pkgs/development/python-modules/arelle/test-cli.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-# Run with:
-#   cd nixpkgs
-#   nix-build -A python3Packages.arelle.passthru.tests.cli
-#
-# Note: These are uninteresting generated smoke tests to verify basic functionality
-{
-  lib,
-  runCommand,
-  arelle,
-  python,
-}:
-
-runCommand "arelle-test-cli${lib.optionalString (!arelle.hasGUI) "-headless"}"
-  {
-    nativeBuildInputs = [ arelle ];
-  }
-  ''
-    # Set up temporary home directory
-    export HOME=$(mktemp -d)
-
-    # Test basic CLI commands work with proper assertions
-    arelleCmdLine --version --disablePersistentConfig 2>&1 | grep "Arelle(r) ${arelle.version}" > /dev/null
-    arelleCmdLine --help --disablePersistentConfig 2>&1 | grep "Usage: arelleCmdLine \[options\]" > /dev/null
-    arelleCmdLine --about --disablePersistentConfig 2>&1 | grep "An open source XBRL platform" > /dev/null
-
-    ${lib.optionalString arelle.hasGUI ''
-      # check if the arelleGUI command is available
-      command -v arelleGUI
-    ''}
-
-    # Create a simple but valid XBRL instance for testing validation functionality
-    cat > test-instance.xbrl << 'EOF'
-    <?xml version="1.0" encoding="UTF-8"?>
-    <xbrl xmlns="http://www.xbrl.org/2003/instance"
-          xmlns:link="http://www.xbrl.org/2003/linkbase"
-          xmlns:xlink="http://www.w3.org/1999/xlink">
-
-      <link:schemaRef xlink:href="http://www.xbrl.org/2003/xbrl-instance-2003-12-31.xsd" xlink:type="simple"/>
-
-      <context id="test_context">
-        <entity>
-          <identifier scheme="http://example.com/entities">TEST_ENTITY</identifier>
-        </entity>
-        <period>
-          <instant>2023-12-31</instant>
-        </period>
-      </context>
-
-    </xbrl>
-    EOF
-
-    # Also create a minimal test schema for more comprehensive testing
-    cat > test-schema.xsd << 'EOF'
-    <?xml version="1.0" encoding="UTF-8"?>
-    <schema xmlns="http://www.w3.org/2001/XMLSchema"
-            xmlns:xbrli="http://www.xbrl.org/2003/instance"
-            xmlns:link="http://www.xbrl.org/2003/linkbase"
-            xmlns:xlink="http://www.w3.org/1999/xlink"
-            xmlns:test="http://example.com/test"
-            targetNamespace="http://example.com/test"
-            elementFormDefault="qualified">
-
-      <import namespace="http://www.xbrl.org/2003/instance"
-              schemaLocation="http://www.xbrl.org/2003/xbrl-instance-2003-12-31.xsd"/>
-
-      <element name="TestElement" type="xbrli:stringItemType"
-                substitutionGroup="xbrli:item" xbrli:periodType="instant"/>
-
-    </schema>
-    EOF
-
-    # Test XBRL validation functionality
-    arelleCmdLine \
-      --file test-instance.xbrl \
-      --validate \
-      --disablePersistentConfig \
-      --internetConnectivity=offline \
-      --logLevel=info 2>&1 | grep "\[info\] validated in .* secs - .*test-instance.xbrl" > /dev/null
-
-    # Test with the built-in empty instance from arelle config
-    arelleCmdLine \
-      --file "${arelle}/${python.sitePackages}/arelle/config/empty-instance.xml" \
-      --validate \
-      --disablePersistentConfig \
-      --internetConnectivity=offline \
-      --logLevel=info 2>&1 | grep "\[info\] validated in .* secs - .*empty-instance.xml" > /dev/null
-
-    # Test formula functionality (without running - just checking it loads)
-    arelleCmdLine \
-      --file test-instance.xbrl \
-      --formula=none \
-      --disablePersistentConfig \
-      --internetConnectivity=offline 2>&1 | grep "\[info\] loaded in .* secs.*test-instance.xbrl" > /dev/null
-
-    # Test facts output functionality
-    TEMP_DIR=$(mktemp -d)
-    arelleCmdLine \
-      --file test-instance.xbrl \
-      --facts="$TEMP_DIR/test-facts.csv" \
-      --disablePersistentConfig \
-      --internetConnectivity=offline 2>&1 | grep "\[info\] loaded in .* secs.*test-instance.xbrl" > /dev/null
-
-    # Test schema validation
-    arelleCmdLine \
-      --file test-schema.xsd \
-      --validate \
-      --disablePersistentConfig \
-      --internetConnectivity=offline \
-      --logLevel=info 2>&1 | grep "\[info\] validated in .* secs - .*test-schema.xsd" > /dev/null
-
-    # Test disclosure system validation option
-    arelleCmdLine \
-      --disclosureSystem=help \
-      --disablePersistentConfig 2>&1 | grep "Disclosure system choices:" > /dev/null
-
-    # Create success marker
-    touch $out
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8692c69ce2c..165d13af0ce4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7915,7 +7915,7 @@ with pkgs;
   );
   android-studio-for-platform = androidStudioForPlatformPackages.stable;
 
-  arelle = with python3Packages; toPythonApplication arelle;
+  arelle = with python3Packages; toPythonApplication arelle-release;
 
   audacious = audacious-bare.override { withPlugins = true; };
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d56157d9ab67..35a82961fe0d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -98,6 +98,7 @@ mapAliases {
   aocd = throw "'aocd' has been renamed to 'advent-of-code-data'"; # Added 2026-10-10
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
+  arelle = arelle-release; # added 2026-11-11
   arelle-headless = throw "'arelle-headless' has been removed. Please use `.override { gui = false; }` to disable the GUI instead."; # added 2026-11-11
   argon2_cffi = throw "'argon2_cffi' has been renamed to/replaced by 'argon2-cffi'"; # Converted to throw 2025-10-29
   asmog = throw "'asmog' has been removed because the service it polled is offline and the library has been unmaintained since 2019"; # Added 2026-06-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28ae3c1c94bf..2121b336349c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1317,7 +1317,7 @@ self: super: with self; {
 
   area = callPackage ../development/python-modules/area { };
 
-  arelle = callPackage ../development/python-modules/arelle { gui = true; };
+  arelle-release = callPackage ../development/python-modules/arelle-release { };
 
   aresponses = callPackage ../development/python-modules/aresponses { };
 
