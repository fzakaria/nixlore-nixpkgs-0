From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.azure-ai-projects: init at 1.0.0
Date: Tue, 18 Nov 2025 09:30:59 +0000
Message-ID: <462838.patch.56ce3aa0c9c4@nixpkgs.nixlore.dev>
In-Reply-To: <462838@nixpkgs.nixlore.dev>
References: <462838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462838/commits/56ce3aa0c9c4ceebd92db2f530c2d0755fa533b8
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../azure-ai-projects/default.nix             | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-projects/default.nix

diff --git a/pkgs/development/python-modules/azure-ai-projects/default.nix b/pkgs/development/python-modules/azure-ai-projects/default.nix
new file mode 100644
index 000000000000..e3cbc9ef1bb5
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-projects/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  azure-core,
+  azure-storage-blob,
+  azure-ai-agents,
+  isodate,
+  typing-extensions,
+  azure-cli,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-ai-projects";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_ai_projects";
+    inherit version;
+    hash = "sha256-tfAwJMzw/VQ/vg9avMdORbFezMHHGrh/xxxjBh2f1jw=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    azure-core
+    azure-storage-blob
+    azure-ai-agents
+    isodate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "azure.ai.projects"
+  ];
+
+  meta = {
+    description = "Microsoft Azure AI Projects Client Library for Python";
+    homepage = "https://pypi.org/project/azure-ai-projects/#history";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6f0ee01ef06..552a1d09a4ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1293,6 +1293,8 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-ai-documentintelligence
       { };
 
+  azure-ai-projects = callPackage ../development/python-modules/azure-ai-projects { };
+
   azure-ai-vision-imageanalysis =
     callPackage ../development/python-modules/azure-ai-vision-imageanalysis
       { };
