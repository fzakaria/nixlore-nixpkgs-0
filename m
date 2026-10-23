From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.azure-ai-contentsafety: init at 1.0.0
Date: Fri, 23 Oct 2026 07:23:44 +0000
Message-ID: <577695.patch.405f2cdd66fd@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/405f2cdd66fd046ffefad66981acc8584c9ea9eb
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../azure-ai-contentsafety/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-contentsafety/default.nix

diff --git a/pkgs/development/python-modules/azure-ai-contentsafety/default.nix b/pkgs/development/python-modules/azure-ai-contentsafety/default.nix
new file mode 100644
index 000000000000..776a5853e31c
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-contentsafety/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  azure-core,
+  isodate,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-ai-contentsafety";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "azure-sdk-for-python";
+    tag = "azure-ai-contentsafety_${finalAttrs.version}";
+    hash = "sha256-g3QI3D0bLpUl6CvcuU/5cact9598GGZQuPs73k9ZtQw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/sdk/contentsafety/azure-ai-contentsafety";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    azure-core
+    isodate
+  ];
+
+  pythonImportsCheck = [ "azure.ai.contentsafety" ];
+
+  # tests need devtools_testutils from azure-sdk-for-python
+  doCheck = false;
+
+  meta = {
+    description = "Microsoft Azure AI Content Safety client library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/contentsafety/azure-ai-contentsafety";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/${finalAttrs.src.tag}/sdk/contentsafety/azure-ai-contentsafety/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bde2d3e64098..92356c454a6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1740,6 +1740,8 @@ self: super: with self; {
 
   azure-ai-agents = callPackage ../development/python-modules/azure-ai-agents { };
 
+  azure-ai-contentsafety = callPackage ../development/python-modules/azure-ai-contentsafety { };
+
   azure-ai-documentintelligence =
     callPackage ../development/python-modules/azure-ai-documentintelligence
       { };
