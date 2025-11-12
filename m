From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.model-signing: init at 1.1.1
Date: Wed, 12 Nov 2025 13:48:28 +0000
Message-ID: <460928.patch.7cef22aca994@nixpkgs.nixlore.dev>
In-Reply-To: <460928@nixpkgs.nixlore.dev>
References: <460928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460928/commits/7cef22aca994359d3b925c9fa609375914b6078e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/model-signing/default.nix  | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/model-signing/default.nix

diff --git a/pkgs/development/python-modules/model-signing/default.nix b/pkgs/development/python-modules/model-signing/default.nix
new file mode 100644
index 000000000000..40204283a06d
--- /dev/null
+++ b/pkgs/development/python-modules/model-signing/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  asn1crypto,
+  blake3,
+  click,
+  cryptography,
+  in-toto-attestation,
+  sigstore,
+  sigstore-models,
+  typing-extensions,
+
+  # optional-dependencies
+  opentelemetry-api,
+  opentelemetry-distro,
+  opentelemetry-exporter-otlp,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-urllib3,
+  opentelemetry-sdk,
+  pykcs11,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "model-signing";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sigstore";
+    repo = "model-transparency";
+    tag = "v${version}";
+    hash = "sha256-z6PaNVoA5VL5CNYDp7XRXOs9rLfsJggoCu7kyewRm+o=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    asn1crypto
+    blake3
+    click
+    cryptography
+    in-toto-attestation
+    sigstore
+    sigstore-models
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    otel = [
+      opentelemetry-api
+      opentelemetry-distro
+      opentelemetry-exporter-otlp
+      opentelemetry-instrumentation
+      opentelemetry-instrumentation-urllib3
+      opentelemetry-sdk
+    ];
+    pkcs11 = [
+      pykcs11
+    ];
+  };
+
+  pythonImportsCheck = [ "model_signing" ];
+
+  nativeCheckInputs = [
+    pykcs11
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Require internet access
+    "test_sign_and_verify"
+    "test_verify_sigstore_v0_3_1"
+    "test_verify_sigstore_v1_0_0"
+
+    # AttributeError: 'NoneType' object has no attribute 'hint'
+    "test_verify_key_v0_3_1"
+    "test_verify_key_v1_0_0"
+  ];
+
+  meta = {
+    description = "Supply chain security for ML";
+    homepage = "https://github.com/sigstore/model-transparency";
+    changelog = "https://github.com/sigstore/model-transparency/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06ef62442bfb..f4a9d9fa9642 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9678,6 +9678,8 @@ self: super: with self; {
 
   model-checker = callPackage ../development/python-modules/model-checker { };
 
+  model-signing = callPackage ../development/python-modules/model-signing { };
+
   modelcif = callPackage ../development/python-modules/modelcif { };
 
   modeled = callPackage ../development/python-modules/modeled { };
