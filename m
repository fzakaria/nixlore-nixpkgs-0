From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-embeddings-openai-like: init at 0.3.1
Date: Wed, 06 May 2026 22:22:08 +0000
Message-ID: <517460.patch.e42b1e3e0c1e@nixpkgs.nixlore.dev>
In-Reply-To: <517460@nixpkgs.nixlore.dev>
References: <517460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517460/commits/e42b1e3e0c1e2bb5afe72b9c05fd35a1a800125a
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix

diff --git a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
new file mode 100644
index 000000000000..e6198daeeeae
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  llama-index-embeddings-openai,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llama-index-embeddings-openai-like";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_embeddings_openai_like";
+    inherit (finalAttrs) version;
+    hash = "sha256-zvevS84oTo5nMFMtvQqjJedzmKXVUk7bLS46yxIvtbY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ llama-index-embeddings-openai ];
+
+  # Tests are only available in the mono repo
+  doCheck = false;
+
+  pythonImportsCheck = [ "llama_index.embeddings.openai_like" ];
+
+  meta = {
+    description = "LlamaIndex Embeddings Integration for OpenAI like";
+    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/embeddings/llama-index-embeddings-openai-like";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fab
+      kilyanni
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8558e3a9521..9bc85152eab8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9105,6 +9105,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-embeddings-openai
       { };
 
+  llama-index-embeddings-openai-like =
+    callPackage ../development/python-modules/llama-index-embeddings-openai-like
+      { };
+
   llama-index-graph-stores-nebula =
     callPackage ../development/python-modules/llama-index-graph-stores-nebula
       { };
