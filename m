From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyro-ppl: enabled tests
Date: Mon, 05 Oct 2026 10:50:10 +0000
Message-ID: <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
In-Reply-To: <570459@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459/commits/fa04572db54edf6d73bbf07aeb9f671a112349a3
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyro-ppl/default.nix       | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
index 3d9b6b93cf1a..81104e090efd 100644
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ b/pkgs/development/python-modules/pyro-ppl/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
   buildPythonPackage,
+  pytestCheckHook,
   fetchFromGitHub,
   graphviz,
   ipywidgets,
   matplotlib,
+  ninja,
   notebook,
   numpy,
   opt-einsum,
@@ -19,12 +21,14 @@
   torchvision,
   tqdm,
   wget,
+  pytest-xdist,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyro-ppl";
   version = "1.9.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
@@ -59,8 +63,6 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  doCheck = false;
-
   pythonImportsCheck = [
     "pyro"
     "pyro.distributions"
@@ -68,10 +70,29 @@ buildPythonPackage (finalAttrs: {
     "pyro.optim"
   ];
 
+  # Added for the tests/distributions/test_spanning_tree.py
+  preCheck = ''
+    export TORCH_EXTENSIONS_DIR=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [
+    graphviz
+    ninja
+    pytest-xdist
+    pytestCheckHook
+    scipy
+  ];
+
+  pytestFlags = [ "--stage=unit" ];
+
+  disabledTests = [
+    "test_stable_with_log_prob_param_fit"
+  ];
+
   meta = {
     description = "Library for probabilistic modeling and inference";
     homepage = "http://pyro.ai";
-    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       Filippo-Galli
