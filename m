From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.azure-ai-ml: init at 1.34.0
Date: Fri, 10 Jul 2026 15:05:19 +0000
Message-ID: <540390.patch.de443a5909a7@nixpkgs.nixlore.dev>
In-Reply-To: <540390@nixpkgs.nixlore.dev>
References: <540390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540390/commits/de443a5909a7566932a63e181c3bddd3d3fbe004
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code Opus 4.8
---
 .../python-modules/azure-ai-ml/default.nix    | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-ml/default.nix

diff --git a/pkgs/development/python-modules/azure-ai-ml/default.nix b/pkgs/development/python-modules/azure-ai-ml/default.nix
new file mode 100644
index 000000000000..b6bd7a5d0b80
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-ml/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+  wheel,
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
+  msrest,
+  opentelemetry-api,
+  pydash,
+  pyjwt,
+  pyyaml,
+  strictyaml,
+  tqdm,
+  typing-extensions,
+
+  azure-cli,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-ai-ml";
+  version = "1.34.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_ai_ml";
+    inherit version;
+    hash = "sha256-exHmaklNMoAihH6bk2fbNKdE/7ojohmMe1hwKLKWVyw=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  # Only imported lazily on the App Insights telemetry path.
+  pythonRemoveDeps = [ "azure-monitor-opentelemetry" ];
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
+    msrest
+    opentelemetry-api
+    pydash
+    pyjwt
+    pyyaml
+    strictyaml
+    tqdm
+    typing-extensions
+  ];
+
+  # Tests require network access and additional azureml packages not in nixpkgs.
+  doCheck = false;
+
+  pythonImportsCheck = [ "azure.ai.ml" ];
+
+  meta = {
+    description = "Microsoft Azure Machine Learning Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/ml/azure-ai-ml";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-ai-ml_${version}/sdk/ml/azure-ai-ml/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8efd536b23c8..8768e9b04e2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1710,6 +1710,11 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-ai-documentintelligence
       { };
 
+  azure-ai-ml = callPackage ../development/python-modules/azure-ai-ml {
+    # azure-ai-ml uses marshmallow 3.x only APIs that were removed in 4.x.
+    marshmallow = self.marshmallow_3;
+  };
+
   azure-ai-projects = callPackage ../development/python-modules/azure-ai-projects { };
 
   azure-ai-vision-imageanalysis =
