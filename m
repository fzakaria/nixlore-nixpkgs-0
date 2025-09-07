From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.llama-index-node-parser-docling: init at 0.4.0
Date: Sun, 07 Sep 2025 19:38:11 +0000
Message-ID: <441022.patch.243e72790736@nixpkgs.nixlore.dev>
In-Reply-To: <441022@nixpkgs.nixlore.dev>
References: <441022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441022/commits/243e72790736b3f8d23ddd4d10e6f93383cbffd6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Llama-index node_parser docling integration

https://pypi.org/project/llama-index-node-parser-docling/
---
 .../default.nix                               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-node-parser-docling/default.nix

diff --git a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
new file mode 100644
index 000000000000..8d6b4774997e
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  docling-core,
+  fetchPypi,
+  hatchling,
+  llama-index-core,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index-node-parser-docling";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_node_parser_docling";
+    inherit version;
+    hash = "sha256-3D2X5sKAaweJG5w5qVeCEMgvKPZVUdI4/GsSwB9zfQ4=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    docling-core
+    llama-index-core
+  ];
+
+  pythonImportsCheck = [ "llama_index.node_parser.docling" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Llama-index node_parser docling integration";
+    homepage = "https://pypi.org/project/llama-index-node-parser-docling/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82871be7f8dc..caa21d3c86c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8548,6 +8548,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-multi-modal-llms-openai
       { };
 
+  llama-index-node-parser-docling =
+    callPackage ../development/python-modules/llama-index-node-parser-docling
+      { };
+
   llama-index-readers-database =
     callPackage ../development/python-modules/llama-index-readers-database
       { };
