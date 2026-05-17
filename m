From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pytorch-bench: unstable-2024-07-18 -> 0-unstable-2025-05-05
Date: Sun, 17 May 2026 13:14:43 +0000
Message-ID: <521253.patch.c47503bfcf06@nixpkgs.nixlore.dev>
In-Reply-To: <521253@nixpkgs.nixlore.dev>
References: <521253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521253/commits/c47503bfcf060e6b05b8337fce96d60df0f67f99
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-bench/default.nix  | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-bench/default.nix b/pkgs/development/python-modules/pytorch-bench/default.nix
index 3b8e1551947b..6748a0e1f3f0 100644
--- a/pkgs/development/python-modules/pytorch-bench/default.nix
+++ b/pkgs/development/python-modules/pytorch-bench/default.nix
@@ -2,43 +2,61 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  codecarbon,
   colorama,
   matplotlib,
   numpy,
-  pynvml,
+  nvidia-ml-py,
   torch,
   torchprofile,
+  tqdm,
+
+  # passthru
+  nix-update-script,
 }:
 
 buildPythonPackage {
   pname = "pytorch-bench";
-  version = "unstable-2024-07-18";
+  version = "0-unstable-2025-05-05";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MaximeGloesener";
     repo = "torch-benchmark";
-    rev = "405a3fc2d147b43b4c1f7edb7aca0a60ba343ac5";
-    hash = "sha256-KU3dAf97A6lkMNTKRay23BMFQfn1ReAFNaJ0kG2RfnA=";
+    rev = "f22db3b2e5920cf084e088e7748e3ffd32343853";
+    hash = "sha256-+jd+H5hL+DotlLaBiaixb//hxyvEF6aAJYSHX1hfsP8=";
   };
 
   build-system = [
     setuptools
   ];
 
+  pythonRemoveDeps = [
+    # pynvml is deprecated and replaced by nvidia-ml-py which provides the same API
+    "pynvml"
+  ];
   dependencies = [
+    codecarbon
     colorama
     matplotlib
     numpy
-    pynvml
+    nvidia-ml-py
     torch
     torchprofile
+    tqdm
   ];
 
-  pythonImportsCheck = [
-    "pytorch_bench"
-  ];
+  pythonImportsCheck = [ "pytorch_bench" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "Benchmarking tool for torch";
