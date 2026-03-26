From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.llama-index-multi-modal-llms-openai: drop
Date: Thu, 26 Mar 2026 20:55:47 +0000
Message-ID: <503851.patch.7cb877929973@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/7cb8779299733cc4ba6111617c1f7cbcf28e48cb
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/llama-index-multi-modal-llms-openai/default.nix

diff --git a/pkgs/development/python-modules/llama-index-multi-modal-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-multi-modal-llms-openai/default.nix
deleted file mode 100644
index be55162974e6..000000000000
--- a/pkgs/development/python-modules/llama-index-multi-modal-llms-openai/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  hatchling,
-  llama-index-core,
-  llama-index-llms-openai,
-}:
-
-buildPythonPackage rec {
-  pname = "llama-index-multi-modal-llms-openai";
-  version = "0.6.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "llama_index_multi_modal_llms_openai";
-    inherit version;
-    hash = "sha256-4znltqFodiuXkTN51b6PqdZj/SF435/YmAH5P4fMnRk=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    llama-index-core
-    llama-index-llms-openai
-  ];
-
-  # Tests are only available in the mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "llama_index.multi_modal_llms.openai" ];
-
-  meta = {
-    description = "LlamaIndex Multi-Modal-Llms Integration for OpenAI";
-    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/multi_modal_llms/llama-index-multi-modal-llms-openai";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ec00adf12f0b..d7c7c135d92d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -290,6 +290,7 @@ mapAliases {
   line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
   linear-garage-door = throw "'linear-garage-door' has been superseded by 'nice-go'"; # Added 2025-11-16
   linear_operator = throw "'linear_operator' has been renamed to/replaced by 'linear-operator'"; # Converted to throw 2025-10-29
+  llama-index-multi-modal-llms-openai = throw "'llama-index-multi-modal-llms-openai' has been removed as it was deprecated in favor of 'llama-index-llms-openai'"; # added 2026-03-25
   lmcloud = throw "'lmcloud' has been renamed to/replaced by 'pylamarzocco'"; # Converted to throw 2025-10-29
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83a6e390a2e4..5a4a76d10de1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9065,10 +9065,6 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-llms-openai-like
       { };
 
-  llama-index-multi-modal-llms-openai =
-    callPackage ../development/python-modules/llama-index-multi-modal-llms-openai
-      { };
-
   llama-index-node-parser-docling =
     callPackage ../development/python-modules/llama-index-node-parser-docling
       { };
