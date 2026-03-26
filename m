From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.llama-index-embeddings-gemini: drop
Date: Thu, 26 Mar 2026 06:11:04 +0000
Message-ID: <503611.patch.6ca6ecb6aa64@nixpkgs.nixlore.dev>
In-Reply-To: <503611@nixpkgs.nixlore.dev>
References: <503611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503611/commits/6ca6ecb6aa648a625e8689e125fd5f0a49c1851b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-embeddings-gemini/default.nix | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/llama-index-embeddings-gemini/default.nix

diff --git a/pkgs/development/python-modules/llama-index-embeddings-gemini/default.nix b/pkgs/development/python-modules/llama-index-embeddings-gemini/default.nix
deleted file mode 100644
index 339b5c559b71..000000000000
--- a/pkgs/development/python-modules/llama-index-embeddings-gemini/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  google-generativeai,
-  llama-index-core,
-  hatchling,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "llama-index-embeddings-gemini";
-  version = "0.4.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "llama_index_embeddings_gemini";
-    inherit (finalAttrs) version;
-    hash = "sha256-GY983cmRtwir+2q0qyJW5iFmK+96ed5lu6pKHcUm/4g=";
-  };
-
-  pythonRelaxDeps = [ "google-generativeai" ];
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    google-generativeai
-    llama-index-core
-  ];
-
-  # Tests are only available in the mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "llama_index.embeddings.gemini" ];
-
-  meta = {
-    description = "LlamaIndex Llms Integration for Gemini";
-    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/embeddings/llama-index-embeddings-gemini";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3859a39e66c6..bc608662054a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -291,6 +291,7 @@ mapAliases {
   linear-garage-door = throw "'linear-garage-door' has been superseded by 'nice-go'"; # Added 2025-11-16
   linear_operator = throw "'linear_operator' has been renamed to/replaced by 'linear-operator'"; # Converted to throw 2025-10-29
   llama-cloud-services = throw "'llama-cloud-services' has been removed as it was deprecated upstream in favor of 'llama-cloud'"; # Added 2026-03-25
+  llama-index-embeddings-gemini = throw "'llama-index-embeddings-gemini' has been removed as it was deprecated upstream in favor of 'llama-index-embeddings-google-genai'"; # Added 2026-03-25
   llama-index-embeddings-google = throw "'llama-index-embeddings-google' has been removed as it was deprecated upstream in favor of 'llama-index-embeddings-google-genai'"; # Added 2026-03-25
   llama-index-indices-managed-llama-cloud = throw "'llama-index-indices-managed-llama-cloud' has been removed as it was deprecated upstream in favor of 'llama-cloud'"; # Added 2026-03-24
   llama-index-multi-modal-llms-openai = throw "'llama-index-multi-modal-llms-openai' has been removed as it was deprecated in favor of 'llama-index-llms-openai'"; # added 2026-03-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdfed08f91a3..4a909862821e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9013,10 +9013,6 @@ self: super: with self; {
 
   llama-index-core = callPackage ../development/python-modules/llama-index-core { };
 
-  llama-index-embeddings-gemini =
-    callPackage ../development/python-modules/llama-index-embeddings-gemini
-      { };
-
   llama-index-embeddings-huggingface =
     callPackage ../development/python-modules/llama-index-embeddings-huggingface
       { };
