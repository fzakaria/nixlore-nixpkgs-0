From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] azure-cli-extensions.ml: init at 2.45.1
Date: Thu, 08 Oct 2026 13:02:10 +0000
Message-ID: <571719.patch.cf1428784f7c@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/cf1428784f7cc2548a6062d155cefa4a67e8170f
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `az ml` (Azure Machine Learning CLI v2). The extension pins
azure-ai-ml exactly, which in turn requires marshmallow<4, so it is
built against marshmallow_3.

`az ml {compute,job} connect-ssh` checked for websockets via
`pip freeze`, which fails because az's interpreter has no pip; check
with importlib instead.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../az/azure-cli/extensions-manual.nix        | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 1b8ddbcaa8d1..ca6ca8fc514d 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -11,6 +11,8 @@
   autoPatchelfHook,
   python3,
   openssl,
+  azure-cli,
+  runCommand,
 }:
 
 {
@@ -271,6 +273,55 @@
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
+  ml = mkAzExtension rec {
+    pname = "ml";
+    version = "2.45.1";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/ml-${version}-py3-none-any.whl";
+    hash = "sha256-iqUZA6bFJwR615/Ow3ZgnCaMthicLRQLhMYjUG9tdz0=";
+    description = "Microsoft Azure Command-Line Tools AzureMachineLearningWorkspaces Extension";
+    pythonRelaxDeps = [ "azure-identity" ];
+    propagatedBuildInputs = with python3Packages; [
+      # Pinned exactly by the extension, bump both together
+      (azure-ai-ml.override { marshmallow = marshmallow_3; })
+      azure-identity
+      azure-mgmt-resourcegraph
+      cryptography
+      docker
+      # Required by `az ml compute connect-ssh`
+      websockets
+    ];
+    # Check for websockets without pip, which is not available to az
+    postInstall = ''
+      file=$out/${python3.sitePackages}/azext_mlv2/manual/custom/_ssh_command.py
+      substituteInPlace $file \
+        --replace-fail \
+          'reqs = subprocess.check_output([sys.executable, "-m", "pip", "freeze"])' \
+          'import importlib.util' \
+        --replace-fail \
+          'installed_packages = [r.decode().split("==")[0] for r in reqs.split()]' \
+          'installed_packages = ["websockets"] if importlib.util.find_spec("websockets") else []'
+      # The wheel was already byte-compiled during installation
+      ${python3.pythonOnBuildForHost.interpreter} -m compileall -q -f -o 0 -o 1 $file
+    '';
+    passthru.tests.azMlHelp =
+      runCommand "test-az-ml-help"
+        {
+          nativeBuildInputs = [ (azure-cli.withExtensions [ azure-cli.extensions.ml ]) ];
+        }
+        ''
+          export HOME=$TMPDIR
+          export AZURE_EXTENSION_USE_DYNAMIC_INSTALL=no
+          az ml -h
+          az ml job create -h
+          az ml compute connect-ssh -h
+          touch $out
+        '';
+    meta = {
+      changelog = "https://github.com/Azure/azure-cli-extensions/blob/ml-${version}/src/machinelearningservices/CHANGELOG.rst";
+      maintainers = with lib.maintainers; [ bryanhonof ];
+    };
+  };
+
   rdbms-connect = mkAzExtension rec {
     pname = "rdbms-connect";
     version = "1.0.7";
