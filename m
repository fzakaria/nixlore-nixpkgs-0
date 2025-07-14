From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python312Packages.mistral-common:_1.5.6_=E2=86=92_1?= =?utf-8?q?.7.0?=
Date: Mon, 14 Jul 2025 22:25:16 +0000
Message-ID: <425222.patch.987ecb97e02b@nixpkgs.nixlore.dev>
In-Reply-To: <425222@nixpkgs.nixlore.dev>
References: <425222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425222/commits/987ecb97e02bd4eeb280cb1454acf99a9e0a1aff
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mistralai/mistral-common/releases/tag/v1.7.0
https://github.com/mistralai/mistral-common/releases/tag/v1.6.3
https://github.com/mistralai/mistral-common/releases/tag/v1.6.2
https://github.com/mistralai/mistral-common/releases/tag/v1.6.0

- mistral-common also switched their build system from poetry to
  setuptools/uv, hence changed that, too.
- New optional dep: huggingface-hub, included it since opencv was
  included already as well

Superficially tested via vllm and Mistral Small 3.2:
vllm serve mistralai/Mistral-Small-3.2-24B-Instruct-2506 \
  --tokenizer-mode=mistral \
  --load-format=mistral \
  --config-format=mistral
---
 .../python-modules/mistral-common/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index b9693f537fa5..6a7875ac2651 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  poetry-core,
+  setuptools,
   numpy,
   pydantic,
   jsonschema,
   opencv-python-headless,
+  huggingface-hub,
   sentencepiece,
   typing-extensions,
   tiktoken,
@@ -16,13 +17,13 @@
 
 buildPythonPackage rec {
   pname = "mistral-common";
-  version = "1.5.6";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mistral_common";
     inherit version;
-    hash = "sha256-TauSQwaEMhFKFfLEb/SRagViCnIrDfjetJ3POD+34r8=";
+    hash = "sha256-Qv/lOBUruLLrAOsfiSeBbfHPSEBamfiEQ25BdsXY/iY=";
   };
 
   pythonRelaxDeps = [
@@ -30,13 +31,14 @@ buildPythonPackage rec {
     "tiktoken"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   dependencies = [
     numpy
     pydantic
     jsonschema
     opencv-python-headless
+    huggingface-hub
     sentencepiece
     typing-extensions
     tiktoken
