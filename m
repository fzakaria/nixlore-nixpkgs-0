From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.executorch: drop torchtune from test dependencies
Date: Thu, 02 Jul 2026 14:47:15 +0000
Message-ID: <537830.patch.048bc6317223@nixpkgs.nixlore.dev>
In-Reply-To: <537830@nixpkgs.nixlore.dev>
References: <537830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537830/commits/048bc6317223bf51f16f594be422a58548a223d9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/executorch/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index aa3ec5c2ea43..2e1ff5ab5194 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -44,7 +44,6 @@
   pytest-rerunfailures,
   pytestCheckHook,
   torchaudio,
-  torchtune,
   transformers,
   writableTmpDirAsHomeHook,
   yaspin,
@@ -192,7 +191,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     pytest-rerunfailures
     pytestCheckHook
     torchaudio
-    torchtune
     transformers
     writableTmpDirAsHomeHook
     yaspin
@@ -205,6 +203,16 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
     # Try to download models from HuggingFace hub
     "extension/llm/tokenizers/test/test_hf_tokenizer.py"
+
+    # Required unmaintained and removed `torchtune`
+    "examples/models/llama3_2_vision/preprocess/test_preprocess.py"
+    "examples/models/llama3_2_vision/text_decoder/test/test_text_decoder.py"
+    "examples/models/llama3_2_vision/vision_encoder/test/test_vision_encoder.py"
+    "exir/tests/test_memory_format_ops_pass.py"
+    "extension/llm/modules/test/test_attention.py"
+    "extension/llm/modules/test/test_kv_cache.py"
+    "extension/llm/modules/test/test_position_embeddings.py"
+    "extension/llm/modules/test/test_turboquant_kv_cache.py"
   ];
 
   disabledTests = [
