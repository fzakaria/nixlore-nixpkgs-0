From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.azure-ai-ml: init at 1.35.1
Date: Thu, 08 Oct 2026 13:02:07 +0000
Message-ID: <571719.patch.6d8acbd14f43@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/6d8acbd14f43bdeb6bcd73d86c749c61d696d0c9
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-ai-ml still requires marshmallow<4 and relies on APIs removed in
marshmallow 4 (Schema.context, marshmallow.utils helpers), so it is
marked broken against the default marshmallow. Consumers need to
override it with marshmallow_3.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/azure-ai-ml/default.nix    | 101 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-ml/default.nix

diff --git a/pkgs/development/python-modules/azure-ai-ml/default.nix b/pkgs/development/python-modules/azure-ai-ml/default.nix
new file mode 100644
index 000000000000..eb6b03c6fd8c
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-ml/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  azure-core,
+  azure-mgmt-core,
+  azure-storage-blob,
+  azure-storage-file-datalake,
+  azure-storage-file-share,
+  colorama,
+  isodate,
+  jsonschema,
+  marshmallow,
+  msal,
+  msrest,
+  opentelemetry-api,
+  pydash,
+  pyjwt,
+  pyyaml,
+  six,
+  strictyaml,
+  tqdm,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-ai-ml";
+  # nixpkgs-update: no auto update
+  # Must match the azure-ai-ml== pin of azure-cli-extensions.ml, bump both together
+  version = "1.35.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_ai_ml";
+    inherit (finalAttrs) version;
+    hash = "sha256-Ssj3f7VuB5PQEq4/mjhVCIOwcXW9rkdCVUzDw6F/AjE=";
+  };
+
+  # bool(NotImplemented) raises a TypeError since Python 3.14, which these
+  # __ne__ implementations hit whenever __eq__ returns NotImplemented
+  postPatch = ''
+    substituteInPlace $(grep -rlF --include='*.py' 'return not self.__eq__(other)' azure/ai/ml) \
+      --replace-fail 'return not self.__eq__(other)' 'return object.__ne__(self, other)'
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [
+    # Only imported lazily (and guarded) to configure telemetry inside Jupyter
+    "azure-monitor-opentelemetry"
+  ];
+
+  dependencies = [
+    azure-core
+    azure-mgmt-core
+    azure-storage-blob
+    azure-storage-file-datalake
+    azure-storage-file-share
+    colorama
+    isodate
+    jsonschema
+    marshmallow
+    pydash
+    pyjwt
+    pyyaml
+    strictyaml
+    tqdm
+    typing-extensions
+    # Imported, but not declared upstream
+    msal
+    msrest
+    opentelemetry-api
+    six
+  ];
+
+  pythonImportsCheck = [
+    "azure.ai.ml"
+    "azure.ai.ml.identity"
+  ];
+
+  # Tests are only available in mono repo
+  doCheck = false;
+
+  passthru.skipBulkUpdate = true;
+
+  meta = {
+    description = "Microsoft Azure Machine Learning Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/ml/azure-ai-ml";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-ai-ml_${finalAttrs.version}/sdk/ml/azure-ai-ml/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bryanhonof ];
+    # Requires marshmallow<4, use `.override { marshmallow = marshmallow_3; }`
+    # https://github.com/Azure/azure-sdk-for-python/issues/41815
+    broken = lib.versionAtLeast marshmallow.version "4";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff53efd28e8d..300c42849212 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1742,6 +1742,8 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-ai-documentintelligence
       { };
 
+  azure-ai-ml = callPackage ../development/python-modules/azure-ai-ml { };
+
   azure-ai-projects = callPackage ../development/python-modules/azure-ai-projects { };
 
   azure-ai-vision-imageanalysis =
