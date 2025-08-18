From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lm-eval: 0.4.8.1 -> 0.4.9.1
Date: Mon, 18 Aug 2025 18:20:57 +0000
Message-ID: <434785.patch.12928be2df0e@nixpkgs.nixlore.dev>
In-Reply-To: <434785@nixpkgs.nixlore.dev>
References: <434785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434785/commits/12928be2df0e86c48153c0b76485d7c68d6bd81d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/EleutherAI/lm-evaluation-harness/releases/tag/v0.4.9.1
diff: https://github.com/EleutherAI/lm-evaluation-harness/compare/v0.4.8...v0.4.9.1
---
 .../python-modules/lm-eval/default.nix           | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index 63087a8505a0..282a31d13671 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -23,6 +23,7 @@
   pandas,
   peft,
   pybind11,
+  pythonAtLeast,
   pytablewriter,
   pytestCheckHook,
   requests,
@@ -46,16 +47,20 @@
 
 buildPythonPackage rec {
   pname = "lm-eval";
-  version = "0.4.8";
+  version = "0.4.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EleutherAI";
     repo = "lm-evaluation-harness";
     tag = "v${version}";
-    hash = "sha256-F8oy6XTovqiU7FQyuubRsiblSdvfZg9RPIyzRw2GH18=";
+    hash = "sha256-N5NRRabjWxPchwOIkjqYTCKInCmVSY6T5cAmdxNbCkU=";
   };
 
+  # Uses __future__
+  # https://github.com/EleutherAI/lm-evaluation-harness/issues/3245
+  disabled = pythonAtLeast "3.13";
+
   build-system = [
     setuptools-scm
   ];
@@ -136,15 +141,14 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # attempts to download models
-    "tests/models/test_huggingface.py"
+    "tests/models"
+    "tests/scripts/test_zeno_visualize.py"
     "tests/test_evaluator.py"
     "tests/test_include_path.py"
     "tests/test_prompt.py"
     "tests/test_task_manager.py"
     "tests/test_tasks.py"
-
-    # optimum-intel is not available
-    "tests/models/test_openvino.py"
+    "tests/test_unitxt_tasks.py"
   ];
 
   meta = {
