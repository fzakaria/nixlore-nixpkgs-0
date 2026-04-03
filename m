From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.docling-ibm-models: update disabled tests
Date: Fri, 03 Apr 2026 22:48:03 +0000
Message-ID: <506426.patch.9bbd812ebbf3@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426/commits/9bbd812ebbf3705de770faa374f8e3604e621726
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-ibm-models/default.nix   | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index 58ce3a5d9f9b..bef053dd697e 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -81,11 +81,18 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Require network access
-    "test_code_formula_predictor" # huggingface_hub.errors.LocalEntryNotFoundError
-    "test_figure_classifier" # huggingface_hub.errors.LocalEntryNotFoundError
+    # Requires network access
+    "test_figure_classifier"
     "test_layoutpredictor"
     "test_readingorder"
+    "test_tableformer_v2_model_loading"
+    "test_tableformer_v2_tokenizer_loading"
+    "test_tableformer_v2_image_encoding"
+    "test_tableformer_v2_forward_pass"
+    "test_tableformer_v2_predict"
+    "test_tableformer_v2_numpy_input"
+    "test_tableformer_v2_batch_inference"
+    "test_tableformer_v2_unsupported_input"
     "test_tf_predictor"
   ];
 
