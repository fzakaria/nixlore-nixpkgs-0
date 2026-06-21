From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-subunit: rename from subunit
Date: Sun, 21 Jun 2026 21:50:00 +0000
Message-ID: <534049.patch.e2ab375760b2@nixpkgs.nixlore.dev>
In-Reply-To: <534049@nixpkgs.nixlore.dev>
References: <534049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534049/commits/e2ab375760b26b09064ae8f4cf4a835e97a09dbd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is python-subunit.
---
 .../os-client-config/default.nix              |  4 +-
 .../python-modules/oslotest/default.nix       |  4 +-
 .../python-octaviaclient/tests.nix            |  4 +-
 .../python-modules/python-subunit/default.nix | 65 +++++++++++++++++++
 .../python-modules/stestr/default.nix         |  4 +-
 .../python-modules/subunit/default.nix        | 65 -------------------
 .../python-modules/tempest/default.nix        |  4 +-
 .../python-modules/testrepository/default.nix |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  8 +--
 10 files changed, 82 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-subunit/default.nix
 delete mode 100644 pkgs/development/python-modules/subunit/default.nix

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
index 6b95f5bb3462..9e64f72bd64f 100644
--- a/pkgs/development/python-modules/os-client-config/default.nix
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -10,7 +10,7 @@
   python-glanceclient,
   setuptools,
   stestr,
-  subunit,
+  python-subunit,
   testscenarios,
   testtools,
 }:
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     fixtures
     jsonschema
-    subunit
+    python-subunit
     oslotest
     stestr
     testscenarios
diff --git a/pkgs/development/python-modules/oslotest/default.nix b/pkgs/development/python-modules/oslotest/default.nix
index 66c6b5741d45..292ff2c8a383 100644
--- a/pkgs/development/python-modules/oslotest/default.nix
+++ b/pkgs/development/python-modules/oslotest/default.nix
@@ -5,7 +5,7 @@
   fixtures,
   pbr,
   six,
-  subunit,
+  python-subunit,
   callPackage,
 }:
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     fixtures
     six
-    subunit
+    python-subunit
   ];
 
   # check in passthru.tests.pytest to escape infinite recursion with other oslo components
diff --git a/pkgs/development/python-modules/python-octaviaclient/tests.nix b/pkgs/development/python-modules/python-octaviaclient/tests.nix
index 34a5d74de468..10499d53e417 100644
--- a/pkgs/development/python-modules/python-octaviaclient/tests.nix
+++ b/pkgs/development/python-modules/python-octaviaclient/tests.nix
@@ -7,7 +7,7 @@
   doc8,
   docutils,
   pygments,
-  subunit,
+  python-subunit,
   oslotest,
   stestr,
   testscenarios,
@@ -29,7 +29,7 @@ buildPythonPackage {
     doc8
     docutils
     pygments
-    subunit
+    python-subunit
     oslotest
     stestr
     testscenarios
diff --git a/pkgs/development/python-modules/python-subunit/default.nix b/pkgs/development/python-modules/python-subunit/default.nix
new file mode 100644
index 000000000000..feb1644030f3
--- /dev/null
+++ b/pkgs/development/python-modules/python-subunit/default.nix
@@ -0,0 +1,65 @@
+{
+  buildPythonPackage,
+  # pkgs dependencies
+  check,
+  cppunit,
+  pkg-config,
+  subunit,
+
+  # python dependencies
+  fixtures,
+  hypothesis,
+  iso8601,
+  pytestCheckHook,
+  pyyaml,
+  setuptools,
+  testscenarios,
+  testtools,
+}:
+
+buildPythonPackage {
+  pname = "python-subunit";
+  inherit (subunit)
+    version
+    src
+    meta
+    ;
+  pyproject = true;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "version=VERSION" 'version="${subunit.version}"'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    setuptools
+  ];
+
+  buildInputs = [
+    check
+    cppunit
+  ];
+
+  propagatedBuildInputs = [
+    iso8601
+    testtools
+  ];
+
+  nativeCheckInputs = [
+    testscenarios
+    hypothesis
+    fixtures
+    pytestCheckHook
+    pyyaml
+  ];
+
+  enabledTestPaths = [ "python/tests" ];
+
+  disabledTestPaths = [
+    # these tests require testtools and don't work with pytest
+    "python/tests/test_output_filter.py"
+    "python/tests/test_test_protocol.py"
+    "python/tests/test_test_protocol2.py"
+  ];
+}
diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
index 7af5331c3a99..14f79e2ada20 100644
--- a/pkgs/development/python-modules/stestr/default.nix
+++ b/pkgs/development/python-modules/stestr/default.nix
@@ -5,7 +5,7 @@
   cliff,
   fixtures,
   flit-core,
-  subunit,
+  python-subunit,
   testtools,
   tomlkit,
   voluptuous,
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   dependencies = [
     cliff
     fixtures
-    subunit
+    python-subunit
     testtools
     tomlkit
     voluptuous
diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
deleted file mode 100644
index 810b053d2b00..000000000000
--- a/pkgs/development/python-modules/subunit/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  buildPythonPackage,
-  # pkgs dependencies
-  check,
-  cppunit,
-  pkg-config,
-  subunit,
-
-  # python dependencies
-  fixtures,
-  hypothesis,
-  iso8601,
-  pytestCheckHook,
-  pyyaml,
-  setuptools,
-  testscenarios,
-  testtools,
-}:
-
-buildPythonPackage {
-  inherit (subunit)
-    pname
-    version
-    src
-    meta
-    ;
-  pyproject = true;
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "version=VERSION" 'version="${subunit.version}"'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    setuptools
-  ];
-
-  buildInputs = [
-    check
-    cppunit
-  ];
-
-  propagatedBuildInputs = [
-    iso8601
-    testtools
-  ];
-
-  nativeCheckInputs = [
-    testscenarios
-    hypothesis
-    fixtures
-    pytestCheckHook
-    pyyaml
-  ];
-
-  enabledTestPaths = [ "python/tests" ];
-
-  disabledTestPaths = [
-    # these tests require testtools and don't work with pytest
-    "python/tests/test_output_filter.py"
-    "python/tests/test_test_protocol.py"
-    "python/tests/test_test_protocol2.py"
-  ];
-}
diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index c3e40bd9f4e8..918cabbb3a12 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -24,7 +24,7 @@
   setuptools,
   stestr,
   stevedore,
-  subunit,
+  python-subunit,
   testscenarios,
   testtools,
   urllib3,
@@ -67,7 +67,7 @@ buildPythonPackage rec {
     pyyaml
     stestr
     stevedore
-    subunit
+    python-subunit
     testscenarios
     testtools
     urllib3
diff --git a/pkgs/development/python-modules/testrepository/default.nix b/pkgs/development/python-modules/testrepository/default.nix
index edaaeed18d9d..19af11c17108 100644
--- a/pkgs/development/python-modules/testrepository/default.nix
+++ b/pkgs/development/python-modules/testrepository/default.nix
@@ -5,7 +5,7 @@
   testtools,
   testresources,
   pbr,
-  subunit,
+  python-subunit,
   fixtures,
   python,
 }:
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   buildInputs = [ pbr ];
   propagatedBuildInputs = [
     fixtures
-    subunit
+    python-subunit
     testtools
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e99e55652476..885bb235204e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -600,6 +600,7 @@ mapAliases {
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
   steamship = throw "'steamship' has been removed because it is broken and unmaintained upstream"; # Added 2026-05-06
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
+  subunit = python-subunit; # added 2026-06-21
   supafunc = throw "'supafunc' has been replaced by 'supabase-functions'"; # Added 2026-03-08
   supervise_api = throw "'supervise_api' has been renamed to/replaced by 'supervise-api'"; # Converted to throw 2025-10-29
   swh-perfecthash = throw "'swh-perfecthash' has been renamed to/replaced by 'swh-shard'"; # added 2025-11-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d0ef73df8c5..2f9d8b4d0030 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16343,6 +16343,10 @@ self: super: with self; {
 
   python-string-utils = callPackage ../development/python-modules/python-string-utils { };
 
+  python-subunit = callPackage ../development/python-modules/python-subunit {
+    inherit (pkgs) subunit cppunit check;
+  };
+
   python-swiftclient = callPackage ../development/python-modules/python-swiftclient { };
 
   python-tado = callPackage ../development/python-modules/python-tado { };
@@ -19204,10 +19208,6 @@ self: super: with self; {
 
   subprocess4 = callPackage ../development/python-modules/subprocess4 { };
 
-  subunit = callPackage ../development/python-modules/subunit {
-    inherit (pkgs) subunit cppunit check;
-  };
-
   subzerod = callPackage ../development/python-modules/subzerod { };
 
   succulent = callPackage ../development/python-modules/succulent { };
