From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.llama-index-embeddings-google-genai: init at 0.5.0
Date: Thu, 26 Mar 2026 06:11:05 +0000
Message-ID: <503611.patch.79bcd14b8b04@nixpkgs.nixlore.dev>
In-Reply-To: <503611@nixpkgs.nixlore.dev>
References: <503611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503611/commits/79bcd14b8b04fa7bdca40361f7137a1aa8c04f28
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix

diff --git a/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix b/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix
new file mode 100644
index 000000000000..67dbd6f190ec
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  llama-index-core,
+  google-genai,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llama-index-embeddings-google-genai";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_embeddings_google_genai";
+    inherit (finalAttrs) version;
+    hash = "sha256-BR18oKleO8HQ8y9cwWfMoRnOQrxKUWyBF5NMWJyTsZ8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    llama-index-core
+    google-genai
+  ];
+
+  # Tests are only available in the mono repo
+  doCheck = false;
+
+  pythonImportsCheck = [ "llama_index.embeddings.google_genai" ];
+
+  meta = {
+    description = "LlamaIndex Embeddings Integration for Google GenAI";
+    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/embeddings/llama-index-embeddings-google-genai";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a909862821e..92e84de080ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9013,6 +9013,10 @@ self: super: with self; {
 
   llama-index-core = callPackage ../development/python-modules/llama-index-core { };
 
+  llama-index-embeddings-google-genai =
+    callPackage ../development/python-modules/llama-index-embeddings-google-genai
+      { };
+
   llama-index-embeddings-huggingface =
     callPackage ../development/python-modules/llama-index-embeddings-huggingface
       { };
