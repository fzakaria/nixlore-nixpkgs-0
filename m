From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonschema-rs: 0.51.0 -> 0.61.2
Date: Fri, 13 Nov 2026 13:05:51 +0000
Message-ID: <587668.patch.dd27a1c102d4@nixpkgs.nixlore.dev>
In-Reply-To: <587668@nixpkgs.nixlore.dev>
References: <587668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587668/commits/dd27a1c102d40d4fe3408c91a4e1a79da852aa41
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stranger6667/jsonschema/blob/python-v0.61.2/crates/jsonschema-py/CHANGELOG.md

The tests for jsonschema-rs failed because they depend on the unpublished
`jsonschema_testsuite_pyo3` dependency inside the jsonschema repository.
To fix this `jsonschema_testsuite_pyo3` has been stubbed and the related
`codegen` tests that needed the real module have been disabled.

Assisted-by: omp (Claude Opus 5.5)
---
 .../python-modules/jsonschema-rs/default.nix     | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index 2e21819dd572..e83746dfb656 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "jsonschema-rs";
-  version = "0.51.0";
+  version = "0.61.2";
 
   pyproject = true;
 
@@ -21,12 +21,12 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "jsonschema_rs";
-    hash = "sha256-FR0Ax0doqUAQ+rvBFWBxg47I3N+ki57+00pUKxNG7w4=";
+    hash = "sha256-jqI2STRQwBPwldXU2dO45W+gFT+zBRB/mnE06ha89Ws=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-zfV64UD6hbU5qfpecnlt7Q0kXP9KLQtMTdiNcXy9hOw=";
+    hash = "sha256-nNu8ZJGRXyQ6I0INfKDWo7u/t9O0qrb//TRk0rfr0dQ=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -48,6 +48,13 @@ buildPythonPackage rec {
     # reqwest fails to build its HTTP client on Linux without a CA bundle
     # ("No CA certificates were loaded from the system").
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+
+    # conftest.py imports `jsonschema_testsuite_pyo3`, a test-only extension
+    # module built from a crate that is not shipped in the sdist. An empty
+    # stub satisfies the import; the tests that use it are disabled below.
+    mkdir -p "$TMPDIR/testsuite-stub"
+    touch "$TMPDIR/testsuite-stub/jsonschema_testsuite_pyo3.py"
+    export PYTHONPATH="$TMPDIR/testsuite-stub:$PYTHONPATH"
   '';
 
   # Need the official JSON Schema Test Suite, which is fetched as a git
@@ -57,6 +64,9 @@ buildPythonPackage rec {
     "crates/jsonschema-py/tests-py/test_suite.py"
   ];
 
+  # Require the real `jsonschema_testsuite_pyo3` module (see preCheck).
+  disabledTests = [ "codegen" ];
+
   pythonImportsCheck = [ "jsonschema_rs" ];
 
   __darwinAllowLocalNetworking = true;
