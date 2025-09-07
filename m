From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.docling-mcp: init at 1.2.0
Date: Sun, 07 Sep 2025 19:38:15 +0000
Message-ID: <441022.patch.0cad20783588@nixpkgs.nixlore.dev>
In-Reply-To: <441022@nixpkgs.nixlore.dev>
References: <441022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441022/commits/0cad20783588a05cbe2fe1a8bdbf62e3f8fad9ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making docling agentic through MCP

https://github.com/docling-project/docling-mcp
---
 .../python-modules/docling-mcp/default.nix    | 101 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/python-modules/docling-mcp/default.nix

diff --git a/pkgs/development/python-modules/docling-mcp/default.nix b/pkgs/development/python-modules/docling-mcp/default.nix
new file mode 100644
index 000000000000..58801822260f
--- /dev/null
+++ b/pkgs/development/python-modules/docling-mcp/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  accelerate,
+  buildPythonPackage,
+  docling,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  llama-index-core,
+  llama-index-embeddings-huggingface,
+  llama-index-embeddings-openai,
+  llama-index-llms-openai-like,
+  llama-index-node-parser-docling,
+  llama-index-readers-docling,
+  llama-index-readers-file,
+  llama-index-vector-stores-milvus,
+  llama-index,
+  llama-stack-client,
+  mcp,
+  ollama,
+  pydantic-settings,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-dotenv,
+  smolagents,
+  torch,
+  transformers,
+}:
+
+buildPythonPackage rec {
+  pname = "docling-mcp";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "docling-project";
+    repo = "docling-mcp";
+    tag = "v${version}";
+    hash = "sha256-ktJ5K+1Qb7/lUHPkmv2FMnSe6PiIQ1BvWj5qIG8xfdE=";
+  };
+
+  pythonRemoveDeps = [
+    # Disabled due to circular dependency
+    "mellea"
+  ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    docling
+    httpx
+    mcp
+    pydantic
+    pydantic-settings
+    python-dotenv
+  ];
+
+  optional-dependencies = {
+    llama-index-rag = [
+      llama-index
+      llama-index-core
+      llama-index-embeddings-huggingface
+      llama-index-embeddings-openai
+      llama-index-llms-openai-like
+      llama-index-node-parser-docling
+      llama-index-readers-docling
+      llama-index-readers-file
+      llama-index-vector-stores-milvus
+    ];
+    llama-stack = [ llama-stack-client ];
+    smolagents = [
+      accelerate
+      ollama
+      smolagents
+      torch
+      transformers
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "docling_mcp" ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_mcp_server.py"
+    "tests/test_conversion_tools.py"
+  ];
+
+  meta = {
+    description = "Making docling agentic through MCP";
+    homepage = "https://github.com/docling-project/docling-mcp";
+    changelog = "https://github.com/docling-project/docling-mcp/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08b1e152a554..3b46c0e48c73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4268,6 +4268,8 @@ self: super: with self; {
 
   docling-jobkit = callPackage ../development/python-modules/docling-jobkit { };
 
+  docling-mcp = callPackage ../development/python-modules/docling-mcp { };
+
   docling-parse = callPackage ../development/python-modules/docling-parse {
     loguru-cpp = pkgs.loguru;
   };
