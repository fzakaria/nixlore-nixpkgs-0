From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: 2.7.0 -> 2.8.0
Date: Fri, 05 Jun 2026 21:50:06 +0000
Message-ID: <528601.patch.4462ec240d31@nixpkgs.nixlore.dev>
In-Reply-To: <528601@nixpkgs.nixlore.dev>
References: <528601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528601/commits/4462ec240d317eb86ddf6b435c3036be4b4f5243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyg-team/pytorch_geometric/compare/2.7.0...2.8.0

Changelog: https://github.com/pyg-team/pytorch_geometric/blob/2.8.0/CHANGELOG.md
---
 .../python-modules/torch-geometric/default.nix  | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index dfe08055bd8e..06863712e7c5 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -54,11 +54,17 @@
   # modelhub
   huggingface-hub,
   # rag
+  faiss,
+  json-repair,
+  langgraph,
+  openai,
   # pcst-fast,
+  pyyaml,
   datasets,
   transformers,
   sentencepiece,
   accelerate,
+  peft,
   # test
   onnx,
   onnxruntime,
@@ -73,14 +79,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torch-geometric";
-  version = "2.7.0";
+  version = "2.8.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pyg-team";
     repo = "pytorch_geometric";
     tag = finalAttrs.version;
-    hash = "sha256-xlOzpoYRoEfIRWSQoZbEPvUW43AMr3rCgIYnxwG/z3A=";
+    hash = "sha256-O2W/68DtVimDR4wQb5UVJcqzuZv7GG+CxCj7rqNu9iE=";
   };
 
   build-system = [
@@ -148,13 +155,19 @@ buildPythonPackage (finalAttrs: {
       huggingface-hub
     ];
     rag = [
+      faiss
+      json-repair
+      langgraph
+      openai
       # pcst-fast (unpackaged)
+      pyyaml
       datasets
       transformers
       pandas
       sentencepiece
       accelerate
       torchmetrics
+      peft
     ];
     test = [
       onnx
