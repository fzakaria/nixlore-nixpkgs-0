From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: 6.22.0 -> 6.29.0
Date: Fri, 02 Oct 2026 20:47:24 +0000
Message-ID: <569576.patch.2d462b8d4254@nixpkgs.nixlore.dev>
In-Reply-To: <569576@nixpkgs.nixlore.dev>
References: <569576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569576/commits/2d462b8d4254c1b57f1593477a6bcb5322f8f293
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio@6.29.0
---
 .../python-modules/gradio/client.nix          |   2 +-
 .../python-modules/gradio/default.nix         |  19 +-
 .../fix-transformers-pipelines-imports.patch  | 162 ------------------
 3 files changed, 15 insertions(+), 168 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gradio/fix-transformers-pipelines-imports.patch

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index e965ae5094b3..c0eb89103f10 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gradio-client";
-  version = "2.6.0";
+  version = "2.7.1";
   pyproject = true;
 
   # no tests on pypi
diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index f80dc78be301..b763c67cd9fb 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -82,7 +82,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "gradio";
-  version = "6.22.0"; # please always backport gradio changes
+  version = "6.29.0"; # please always backport gradio changes
   pyproject = true;
   __structuredAttrs = true;
 
@@ -90,7 +90,7 @@ buildPythonPackage (finalAttrs: {
     owner = "gradio-app";
     repo = "gradio";
     tag = "gradio@${finalAttrs.version}";
-    hash = "sha256-9FcGnZ/yktKM8sTGpgTv3QLIe2IoGbSw10rLWgj1zSU=";
+    hash = "sha256-OgYUbXEDSFvREb/kpHYnucKUvvw9mBBAqDgHcn717t4=";
   };
 
   patches = [
@@ -98,8 +98,6 @@ buildPythonPackage (finalAttrs: {
     # build output, which fails offline.
     # Copy it (and its dependency closure) from the already-fetched pnpm workspace.
     ./dont-npm-install-http-proxy.patch
-
-    ./fix-transformers-pipelines-imports.patch
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -107,7 +105,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-TX4sLAfka/j002OsUKqxqi5B6Fb+DXSGdeL+w6V9XuM=";
+    hash = "sha256-JL0tYymcQt6hSeoCe8fHzTCMW461+sWa48elhPOm2Co=";
   };
 
   env = {
@@ -229,6 +227,11 @@ buildPythonPackage (finalAttrs: {
     # requires network, via subprocess.run
     "test_endpoint_status"
 
+    # caused by our xfail hook, it assumes no pytest fixtures are present
+    "test_there_is_no_client_push_route"
+    "test_a_hub_failure_does_not_fail_the_prediction"
+    "test_client_cannot_choose_record_metadata"
+
     # Flaky, tries to pin dependency behaviour. Sensitive to dep versions
     # These error only affect downstream use of the check dependencies.
     "test_no_color"
@@ -284,8 +287,14 @@ buildPythonPackage (finalAttrs: {
     "test_component_example_values"
     "test_public_request_pass"
     "test_theme_builder_launches"
+
+    # md5 hash mismatch
+    "test_convert_audio_remuxes_already_playable_codec"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # it caught our xfail exception, expecting a different exception
+    "test_sleep_"
+
     # flaky on darwin (depend on port availability)
     "test_all_status_messages"
     "test_analytics_summary"
diff --git a/pkgs/development/python-modules/gradio/fix-transformers-pipelines-imports.patch b/pkgs/development/python-modules/gradio/fix-transformers-pipelines-imports.patch
deleted file mode 100644
index 696ea3e569d5..000000000000
--- a/pkgs/development/python-modules/gradio/fix-transformers-pipelines-imports.patch
+++ /dev/null
@@ -1,162 +0,0 @@
-diff --git a/test/test_pipelines.py b/test/test_pipelines.py
-index 1903f758f..c40e6d3b1 100644
---- a/test/test_pipelines.py
-+++ b/test/test_pipelines.py
-@@ -3,20 +3,6 @@ from unittest.mock import MagicMock
- 
- import pytest
- import transformers
--from transformers import (
--    AudioClassificationPipeline,
--    AutomaticSpeechRecognitionPipeline,
--    DocumentQuestionAnsweringPipeline,
--    FeatureExtractionPipeline,
--    FillMaskPipeline,
--    ImageClassificationPipeline,
--    ObjectDetectionPipeline,
--    QuestionAnsweringPipeline,  # ty: ignore[unresolved-import]
--    TextClassificationPipeline,
--    TextGenerationPipeline,
--    VisualQuestionAnsweringPipeline,  # ty: ignore[unresolved-import]
--    ZeroShotClassificationPipeline,
--)
- 
- import gradio as gr
- from gradio.pipelines_utils import (
-@@ -24,6 +10,14 @@ from gradio.pipelines_utils import (
- )
- 
- 
-+def _get_pipeline_cls(name: str):
-+    """Resolve a pipeline class by name from transformers, returning None if it
-+    was removed in the installed version."""
-+    return getattr(transformers, name, None) or getattr(
-+        transformers.pipelines, name, None
-+    )
-+
-+
- @pytest.mark.flaky
- def test_interface_in_blocks():
-     pipe1 = transformers.pipeline(model="deepset/roberta-base-squad2")  # type: ignore
-@@ -50,50 +44,66 @@ def test_transformers_load_from_pipeline():
- 
- 
- class TestHandleTransformersPipelines(unittest.TestCase):
-+    def _require(self, name: str):
-+        """Return the pipeline class or skip the test if it was removed."""
-+        cls = _get_pipeline_cls(name)
-+        if cls is None:
-+            self.skipTest(
-+                f"{name} not available in transformers {transformers.__version__}"
-+            )
-+        return cls
-+
-     def test_audio_classification_pipeline(self):
--        pipe = MagicMock(spec=AudioClassificationPipeline)
-+        cls = self._require("AudioClassificationPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input"
-         assert pipeline_info["outputs"].label == "Class"
- 
-     def test_automatic_speech_recognition_pipeline(self):
--        pipe = MagicMock(spec=AutomaticSpeechRecognitionPipeline)
-+        cls = self._require("AutomaticSpeechRecognitionPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input"
-         assert pipeline_info["outputs"].label == "Output"
- 
-     def test_object_detection_pipeline(self):
--        pipe = MagicMock(spec=ObjectDetectionPipeline)
-+        cls = self._require("ObjectDetectionPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input Image"
-         assert pipeline_info["outputs"].label == "Objects Detected"
- 
-     def test_feature_extraction_pipeline(self):
--        pipe = MagicMock(spec=FeatureExtractionPipeline)
-+        cls = self._require("FeatureExtractionPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input"
-         assert pipeline_info["outputs"].label == "Output"
- 
-     def test_fill_mask_pipeline(self):
--        pipe = MagicMock(spec=FillMaskPipeline)
-+        cls = self._require("FillMaskPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input"
-         assert pipeline_info["outputs"].label == "Classification"
- 
-     def test_image_classification_pipeline(self):
--        pipe = MagicMock(spec=ImageClassificationPipeline)
-+        cls = self._require("ImageClassificationPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input Image"
-         assert pipeline_info["outputs"].label == "Classification"
- 
-     def test_question_answering_pipeline(self):
--        pipe = MagicMock(spec=QuestionAnsweringPipeline)
-+        cls = self._require("QuestionAnsweringPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"][0].label == "Context"
-@@ -102,21 +112,24 @@ class TestHandleTransformersPipelines(unittest.TestCase):
-         assert pipeline_info["outputs"][1].label == "Score"
- 
-     def test_text_classification_pipeline(self):
--        pipe = MagicMock(spec=TextClassificationPipeline)
-+        cls = self._require("TextClassificationPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input"
-         assert pipeline_info["outputs"].label == "Classification"
- 
-     def test_text_generation_pipeline(self):
--        pipe = MagicMock(spec=TextGenerationPipeline)
-+        cls = self._require("TextGenerationPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"].label == "Input"
-         assert pipeline_info["outputs"].label == "Output"
- 
-     def test_zero_shot_classification_pipeline(self):
--        pipe = MagicMock(spec=ZeroShotClassificationPipeline)
-+        cls = self._require("ZeroShotClassificationPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"][0].label == "Input"
-@@ -127,7 +140,8 @@ class TestHandleTransformersPipelines(unittest.TestCase):
-         assert pipeline_info["outputs"].label == "Classification"
- 
-     def test_document_question_answering_pipeline(self):
--        pipe = MagicMock(spec=DocumentQuestionAnsweringPipeline)
-+        cls = self._require("DocumentQuestionAnsweringPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"][0].label == "Input Document"
-@@ -135,7 +149,8 @@ class TestHandleTransformersPipelines(unittest.TestCase):
-         assert pipeline_info["outputs"].label == "Label"
- 
-     def test_visual_question_answering_pipeline(self):
--        pipe = MagicMock(spec=VisualQuestionAnsweringPipeline)
-+        cls = self._require("VisualQuestionAnsweringPipeline")
-+        pipe = MagicMock(spec=cls)
-         pipeline_info = handle_transformers_pipeline(pipe)
-         assert pipeline_info is not None
-         assert pipeline_info["inputs"][0].label == "Input Image"
