From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.azure-ai-ml: init at 1.35.2
Date: Sat, 21 Nov 2026 22:04:01 +0000
Message-ID: <591497.patch.981afef8e799@nixpkgs.nixlore.dev>
In-Reply-To: <591497@nixpkgs.nixlore.dev>
References: <591497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591497/commits/981afef8e799c7be58d044a8470cce41d67de16f
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../python-modules/azure-ai-ml/default.nix    | 101 ++++++++++++++++++
 .../python-modules/azure-ai-ml/tests/job.yml  |   7 ++
 .../azure-ai-ml/tests/load_job.py             |  21 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 131 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-ml/default.nix
 create mode 100644 pkgs/development/python-modules/azure-ai-ml/tests/job.yml
 create mode 100644 pkgs/development/python-modules/azure-ai-ml/tests/load_job.py

diff --git a/pkgs/development/python-modules/azure-ai-ml/default.nix b/pkgs/development/python-modules/azure-ai-ml/default.nix
new file mode 100644
index 000000000000..c75668dc4f99
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-ml/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  runCommand,
+
+  # build-system
+  setuptools,
+  wheel,
+
+  # dependencies
+  azure-core,
+  azure-identity,
+  azure-mgmt-core,
+  azure-storage-blob,
+  azure-storage-file-datalake,
+  azure-storage-file-share,
+  colorama,
+  isodate,
+  jsonschema,
+  marshmallow_3,
+  msrest,
+  opentelemetry-api,
+  pydash,
+  pyjwt,
+  pyyaml,
+  strictyaml,
+  tqdm,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-ai-ml";
+  version = "1.35.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_ai_ml";
+    inherit (finalAttrs) version;
+    hash = "sha256-/bC1F1W3CBlih5LxmOmJWvgsnvtHIdcx635hGfTI/x0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  # Only used to send telemetry from notebooks, and not packaged in nixpkgs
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
+    # Upstream requires marshmallow < 4
+    marshmallow_3
+    pydash
+    pyjwt
+    pyyaml
+    strictyaml
+    tqdm
+    typing-extensions
+
+    # Imported directly, but upstream only gets them through azure-monitor-opentelemetry
+    azure-identity
+    msrest
+    opentelemetry-api
+  ];
+
+  # The tests need devtools_testutils from the azure-sdk-for-python repository
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "azure.ai.ml"
+    "azure.ai.ml.identity"
+  ];
+
+  passthru.tests.load-job =
+    runCommand "azure-ai-ml-load-job-test"
+      {
+        nativeBuildInputs = [ (python.withPackages (ps: [ ps.azure-ai-ml ])) ];
+      }
+      ''
+        python ${./tests/load_job.py} ${./tests/job.yml}
+        touch $out
+      '';
+
+  meta = {
+    description = "Microsoft Azure Machine Learning client library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/ml/azure-ai-ml";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-ai-ml_${finalAttrs.version}/sdk/ml/azure-ai-ml/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ takishima ];
+  };
+})
diff --git a/pkgs/development/python-modules/azure-ai-ml/tests/job.yml b/pkgs/development/python-modules/azure-ai-ml/tests/job.yml
new file mode 100644
index 000000000000..eefc664523d3
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-ml/tests/job.yml
@@ -0,0 +1,7 @@
+$schema: https://azuremlschemas.azureedge.net/latest/commandJob.schema.json
+command: echo hello ${{inputs.n}}
+inputs:
+  n: 3
+environment: azureml:AzureML-sklearn-1.0-ubuntu20.04-py38-cpu@latest
+compute: azureml:cpu-cluster
+experiment_name: smoke
diff --git a/pkgs/development/python-modules/azure-ai-ml/tests/load_job.py b/pkgs/development/python-modules/azure-ai-ml/tests/load_job.py
new file mode 100644
index 000000000000..8ae9c05c19af
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-ml/tests/load_job.py
@@ -0,0 +1,21 @@
+"""Offline test: build command jobs from YAML and from code."""
+
+import sys
+
+from azure.ai.ml import command, load_job
+from azure.ai.ml.entities import Command
+
+job = load_job(sys.argv[1])
+assert isinstance(job, Command), type(job)
+assert job.command == "echo hello ${{inputs.n}}", job.command
+assert job.experiment_name == "smoke", job.experiment_name
+assert job.compute == "cpu-cluster", job.compute
+assert "n" in job.inputs, job.inputs
+
+built = command(
+    command="echo hi",
+    environment="azureml:env@latest",
+    compute="cpu",
+)
+assert isinstance(built, Command), type(built)
+assert built.command == "echo hi", built.command
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d0f05fd00b2..6a0abbea0ad2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1758,6 +1758,8 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-ai-documentintelligence
       { };
 
+  azure-ai-ml = callPackage ../development/python-modules/azure-ai-ml { };
+
   azure-ai-projects = callPackage ../development/python-modules/azure-ai-projects { };
 
   azure-ai-vision-imageanalysis =
