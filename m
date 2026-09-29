From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-aiplatform: init at 1.165.1
Date: Tue, 29 Sep 2026 10:27:05 +0000
Message-ID: <568209.patch.26ea6d66d363@nixpkgs.nixlore.dev>
In-Reply-To: <568209@nixpkgs.nixlore.dev>
References: <568209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568209/commits/26ea6d66d3638f773f29210c3ae789f9b30c7e95
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-aiplatform/default.nix       | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-aiplatform/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
new file mode 100644
index 000000000000..6d0225cd78a0
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  certifi,
+  docstring-parser,
+  google-api-core,
+  google-auth,
+  google-cloud-bigquery,
+  google-cloud-resource-manager,
+  google-cloud-storage,
+  google-genai,
+  packaging,
+  proto-plus,
+  protobuf,
+  pydantic,
+  typing-extensions,
+  pillow,
+  pytest-asyncio,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "google-cloud-aiplatform";
+  # LangChain's Vertex AI integration still requires the pre-2.0 SDK
+  version = "1.165.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "google_cloud_aiplatform";
+    inherit (finalAttrs) version;
+    hash = "sha256-vWK6dZAlXKzWb50EOetzEGCvRg01u0jbvu786d/Ao1k=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Prevent this SDK's legacy namespace setup from shadowing packages
+  # sharing the google python namespace
+  pythonNamespaces = [ "google.cloud" ];
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  dependencies = [
+    certifi
+    docstring-parser
+    google-api-core
+    google-auth
+    google-cloud-bigquery
+    google-cloud-resource-manager
+    google-cloud-storage
+    google-genai
+    packaging
+    proto-plus
+    protobuf
+    pydantic
+    typing-extensions
+  ]
+  ++ google-api-core.optional-dependencies.grpc;
+
+  nativeCheckInputs = [
+    pillow
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # other test suites need cloud and frameworks like tf, ray, pytorch
+  enabledTestPaths = [ "tests/unit/vertexai/test_generative_models.py" ];
+
+  preCheck = ''
+    # don't import these source directories for testing
+    rm -r google vertexai
+  '';
+
+  pythonImportsCheck = [
+    "google.cloud.aiplatform"
+    "vertexai.generative_models"
+    "vertexai.language_models"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=(1\\..*)" ];
+  };
+
+  meta = {
+    description = "Vertex AI API client library";
+    homepage = "https://github.com/googleapis/python-aiplatform";
+    changelog = "https://github.com/googleapis/python-aiplatform/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..d33fadbb09d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6964,6 +6964,8 @@ self: super: with self; {
     callPackage ../development/python-modules/google-cloud-access-context-manager
       { };
 
+  google-cloud-aiplatform = callPackage ../development/python-modules/google-cloud-aiplatform { };
+
   google-cloud-appengine-logging =
     callPackage ../development/python-modules/google-cloud-appengine-logging
       { };
