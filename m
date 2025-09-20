From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] squashme!
Date: Sat, 20 Sep 2025 11:46:11 +0000
Message-ID: <444607.patch.b3a2805da041@nixpkgs.nixlore.dev>
In-Reply-To: <444607@nixpkgs.nixlore.dev>
References: <444607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444607/commits/b3a2805da0411136692cc91d7df5809d956bd8b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arelle/default.nix         | 251 +++++++++---------
 .../python-modules/arelle/test-cli.nix        |   6 +-
 pkgs/top-level/python-packages.nix            |   5 +-
 3 files changed, 126 insertions(+), 136 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 89e8449a973e..b7d147c411a8 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -46,138 +46,133 @@
 
   pytestCheckHook,
   boto3,
-
-  # self-reference; TODO: use finalAttrs when available for buildPythonPackage
-  arelle,
-
-  # make default package refer to headless tests, so that ofborg builds them
-  arelle-headless,
 }:
 
-buildPythonPackage rec {
-  pname = "arelle${lib.optionalString (!gui) "-headless"}";
-  version = "2.37.59";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Arelle";
-    repo = "Arelle";
-    tag = version;
-    hash = "sha256-ao4OKe3e1V3Df7396gVn4nqmpKNAbs5ny2y/GsxQwcE=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail \
-        'requires = ["setuptools>=80.9,<81", "wheel>=0.45,<1", "setuptools_scm[toml]>=9.2,<10"]' \
-        'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
-  '';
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
-      pg8000
-      pymysql
-      pyodbc
-      rdflib
+# ideally we'd use finalAttrs.finalPackage instead of lib.fix for self-reference,
+# but buildPythonPackage doesn't support it yet
+lib.fix (
+  self:
+  buildPythonPackage rec {
+    pname = "arelle${lib.optionalString (!gui) "-headless"}";
+    version = "2.37.59";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "Arelle";
+      repo = "Arelle";
+      tag = version;
+      hash = "sha256-ao4OKe3e1V3Df7396gVn4nqmpKNAbs5ny2y/GsxQwcE=";
+    };
+
+    outputs = [
+      "out"
+      "doc"
     ];
-    efm = [
-      holidays
-      pytz
+
+    postPatch = ''
+      substituteInPlace pyproject.toml --replace-fail \
+          'requires = ["setuptools>=80.9,<81", "wheel>=0.45,<1", "setuptools_scm[toml]>=9.2,<10"]' \
+          'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
+    '';
+
+    build-system = [
+      setuptools
+      setuptools-scm
     ];
-    esef = [ tinycss2 ];
-    objectmaker = [ graphviz ];
-    webserver = [
-      cheroot
-      cherrypy
-      tornado
+
+    dependencies = [
+      bottle
+      certifi
+      filelock
+      isodate
+      jsonschema
+      lxml
+      numpy
+      openpyxl
+      pillow
+      pyparsing
+      python-dateutil
+      regex
+      truststore
+      typing-extensions
+    ]
+    ++ lib.optionals gui [ tkinter ];
+
+    optional-dependencies = {
+      crypto = [ pycryptodome ];
+      db = [
+        pg8000
+        pymysql
+        pyodbc
+        rdflib
+      ];
+      efm = [
+        holidays
+        pytz
+      ];
+      esef = [ tinycss2 ];
+      objectmaker = [ graphviz ];
+      webserver = [
+        cheroot
+        cherrypy
+        tornado
+      ];
+    };
+
+    nativeBuildInputs = [
+      # deps for docs
+      sphinxHook
+      sphinx-autodoc2
+      myst-parser
+      sphinx-copybutton
+      furo
     ];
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
-    pytestCheckHook
-    boto3
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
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
-  passthru.hasGUI = gui;
-
-  passthru.tests = {
-    cli = callPackage ./test-cli.nix { inherit arelle; };
-  }
-  # ofborg will find the arelle tests, but not necessarily the headless ones; include those too.
-  // lib.optionalAttrs gui {
-    headless = lib.recurseIntoAttrs arelle-headless.tests;
-  };
-
-  meta = {
-    changelog = "https://github.com/Arelle/Arelle/releases/tag/${src.tag}";
-    description = "Open source XBRL platform";
-    longDescription = ''
-      An open source facility for XBRL, the eXtensible Business Reporting
-      Language supporting various standards, exposed through a Python or
-      REST API ${lib.optionalString gui " and a graphical user interface"}.
+
+    # the arelleGUI executable doesn't work when the gui option is false
+    postInstall = lib.optionalString (!gui) ''
+      find $out/bin -name "*arelleGUI*" -delete
+    '';
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      boto3
+    ]
+    ++ lib.flatten (lib.attrValues optional-dependencies);
+
+    preCheck = ''
+      export HOME=$(mktemp -d)
     '';
-    mainProgram = "arelle";
-    homepage = "http://arelle.org/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      tomasajt
-      roberth
+
+    disabledTestPaths = [
+      "tests/integration_tests"
+    ]
+    ++ lib.optionals (!gui) [
+      # these tests import tkinter
+      "tests/unit_tests/arelle/test_updater.py"
+      "tests/unit_tests/arelle/test_import.py"
     ];
-  };
-}
+
+    passthru.hasGUI = gui;
+
+    passthru.tests = {
+      cli = callPackage ./test-cli.nix { arelle = self; };
+    };
+
+    meta = {
+      changelog = "https://github.com/Arelle/Arelle/releases/tag/${src.tag}";
+      description = "Open source XBRL platform";
+      longDescription = ''
+        An open source facility for XBRL, the eXtensible Business Reporting
+        Language supporting various standards, exposed through a Python or
+        REST API ${lib.optionalString gui " and a graphical user interface"}.
+      '';
+      mainProgram = "arelle";
+      homepage = "http://arelle.org/";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        tomasajt
+        roberth
+      ];
+    };
+  }
+)
diff --git a/pkgs/development/python-modules/arelle/test-cli.nix b/pkgs/development/python-modules/arelle/test-cli.nix
index e15e4cc54c67..17a0ebc0b6ce 100644
--- a/pkgs/development/python-modules/arelle/test-cli.nix
+++ b/pkgs/development/python-modules/arelle/test-cli.nix
@@ -23,10 +23,8 @@ runCommand "arelle-test-cli${lib.optionalString (!arelle.hasGUI) "-headless"}"
     arelleCmdLine --about --disablePersistentConfig 2>&1 | grep "An open source XBRL platform" > /dev/null
 
     ${lib.optionalString arelle.hasGUI ''
-      # Test executables exist and are accessible
-      if [ -f "${lib.getBin arelle}/bin/arelleGUI" ]; then
-        test -x "${lib.getBin arelle}/bin/arelleGUI"
-      fi
+      # check if the arelleGUI command is available
+      command -v arelleGUI
     ''}
 
     # Create a simple but valid XBRL instance for testing validation functionality
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98d00bd923a7..67ea46a1ca01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -859,10 +859,7 @@ self: super: with self; {
 
   arelle = callPackage ../development/python-modules/arelle { gui = true; };
 
-  arelle-headless = callPackage ../development/python-modules/arelle {
-    gui = false;
-    arelle = arelle-headless;
-  };
+  arelle-headless = callPackage ../development/python-modules/arelle { gui = false; };
 
   aresponses = callPackage ../development/python-modules/aresponses { };
 
