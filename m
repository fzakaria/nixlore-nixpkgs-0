From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyhanko: 0.25.3 -> 0.31.0
Date: Fri, 07 Nov 2025 21:31:24 +0000
Message-ID: <459577.patch.9ae26d377806@nixpkgs.nixlore.dev>
In-Reply-To: <459577@nixpkgs.nixlore.dev>
References: <459577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459577/commits/9ae26d37780695759f0fe50db68c9279733a6905
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://docs.pyhanko.eu/en/latest/changelog.html#pyhanko for
changelog, the passthru.testData is needed for the tests of both pyhanko
itself and pyhanko-cli.
---
 .../python-modules/pyhanko/default.nix        | 73 ++++++++++++++-----
 1 file changed, 53 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index e1b626c7863e..5d91680adc2b 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -9,17 +9,14 @@
 
   # dependencies
   asn1crypto,
-  click,
   cryptography,
+  lxml,
   pyhanko-certvalidator,
   pyyaml,
-  qrcode,
   requests,
   tzlocal,
 
   # optional-dependencies
-  oscrypto,
-  defusedxml,
   fonttools,
   uharfbuzz,
   pillow,
@@ -27,6 +24,7 @@
   python-pkcs11,
   aiohttp,
   xsdata,
+  qrcode,
 
   # tests
   certomancer,
@@ -35,40 +33,44 @@
   pytestCheckHook,
   python-pae,
   requests-mock,
+  signxml,
 }:
 
 buildPythonPackage rec {
   pname = "pyhanko";
-  version = "0.25.3";
+  version = "0.31.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyHanko";
     tag = "v${version}";
-    hash = "sha256-HJkCQ5YDVr17gtY4PW89ep7GwFdP21/ruBEKm7j3+Qo=";
+    hash = "sha256-ZDHAcI2yoiVifYt05V85lz8mJmoyi10g4XoLQ+LhLHE=";
   };
 
-  build-system = [ setuptools ];
+  sourceRoot = "${src.name}/pkgs/pyhanko";
 
-  pythonRelaxDeps = [
-    "cryptography"
-  ];
+  postPatch = ''
+    substituteInPlace src/pyhanko/version/__init__.py \
+      --replace-fail "0.0.0.dev1" "${version}" \
+      --replace-fail "(0, 0, 0, 'dev1')" "tuple(\"${version}\".split(\".\"))"
+    substituteInPlace pyproject.toml \
+      --replace-fail "0.0.0.dev1" "${version}"
+  '';
+
+  build-system = [ setuptools ];
 
   dependencies = [
     asn1crypto
-    click
     cryptography
     pyhanko-certvalidator
     pyyaml
-    qrcode
     requests
     tzlocal
+    lxml
   ];
 
   optional-dependencies = {
-    extra-pubkey-algs = [ oscrypto ];
-    xmp = [ defusedxml ];
     opentype = [
       fonttools
       uharfbuzz
@@ -79,7 +81,11 @@ buildPythonPackage rec {
     ];
     pkcs11 = [ python-pkcs11 ];
     async-http = [ aiohttp ];
-    etsi = [ xsdata ];
+    etsi = [
+      xsdata
+      signxml
+    ];
+    qr = [ qrcode ];
   };
 
   nativeCheckInputs = [
@@ -90,16 +96,18 @@ buildPythonPackage rec {
     pytestCheckHook
     python-pae
     requests-mock
+    passthru.testData
+    signxml
   ]
   ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTestPaths = [
     # ModuleNotFoundError: No module named 'csc_dummy'
-    "pyhanko_tests/test_csc.py"
+    "tests/test_csc.py"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # OSError: One or more parameters passed to a function were not valid.
-    "pyhanko_tests/cli_tests"
+    "tests/cli_tests"
   ];
 
   disabledTests = [
@@ -126,6 +134,10 @@ buildPythonPackage rec {
     "test_ocsp_embed"
     "test_ts_fetch_aiohttp"
     "test_ts_fetch_requests"
+
+    # https://github.com/MatthiasValvekens/pyHanko/pull/595
+    "test_simple_text_stamp_on_page_with_leaky_graphics_state"
+    "test_simple_text_stamp_on_page_with_leaky_graphics_state_without_coord_correction"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # OSError: One or more parameters passed to a function were not valid.
@@ -139,12 +151,33 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyhanko" ];
 
+  passthru = {
+    testData = buildPythonPackage {
+      pname = "common-test-utils";
+      inherit version pyproject src;
+
+      sourceRoot = "${src.name}/internal/common-test-utils";
+      # Include the test pdf/xml files etc. in the build output
+      postPatch = ''
+        echo "graft src/test_data" > MANIFEST.in
+      '';
+
+      build-system = [ setuptools ];
+
+      dependencies = [
+        certomancer
+        pyhanko-certvalidator
+      ];
+
+      pythonRemoveDeps = [ "pyhanko" ];
+    };
+  };
+
   meta = {
     description = "Sign and stamp PDF files";
-    mainProgram = "pyhanko";
     homepage = "https://github.com/MatthiasValvekens/pyHanko";
-    changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/v${version}/docs/changelog.rst";
+    changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/${src.tag}/docs/changelog.rst#pyhanko";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.antonmosich ];
   };
 }
