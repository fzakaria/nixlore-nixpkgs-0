From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: 0.10.2 -> 0.11.0
Date: Sat, 04 Oct 2025 19:07:27 +0000
Message-ID: <448598.patch.52047c30129e@nixpkgs.nixlore.dev>
In-Reply-To: <448598@nixpkgs.nixlore.dev>
References: <448598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448598/commits/52047c30129eb1bd860a5549f2b2b2d61e0dbfbc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.10.2...v0.11.0

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.11.0
---
 .../python-modules/vllm/0005-drop-intel-reqs.patch     | 10 ++++++----
 pkgs/development/python-modules/vllm/default.nix       |  8 ++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch b/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
index f16982ece4a7..4314aff33fb9 100644
--- a/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
+++ b/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
@@ -1,12 +1,14 @@
 diff --git a/requirements/cpu.txt b/requirements/cpu.txt
-index d80354342..7434f32f0 100644
+index 2db6d87ee..37f816170 100644
 --- a/requirements/cpu.txt
 +++ b/requirements/cpu.txt
-@@ -21,7 +21,4 @@ torchvision; platform_machine != "ppc64le" and platform_machine != "s390x"
- torchvision==0.22.0; platform_machine == "ppc64le"
+@@ -21,9 +21,6 @@ torchvision; platform_machine != "ppc64le" and platform_machine != "s390x"
+ torchvision==0.23.0; platform_machine == "ppc64le"
  datasets # for benchmark scripts
  
 -# Intel Extension for PyTorch, only for x86_64 CPUs
 -intel-openmp==2024.2.1; platform_machine == "x86_64"
--intel_extension_for_pytorch==2.6.0; platform_machine == "x86_64" # torch>2.6.0+cpu has performance regression on x86 platform, see https://github.com/pytorch/pytorch/pull/151218
+-intel_extension_for_pytorch==2.8.0; platform_machine == "x86_64"
  triton==3.2.0; platform_machine == "x86_64" # Triton is required for torch 2.6+cpu, as it is imported in torch.compile.
+ 
+ # Use this to gather CPU info and optimize based on ARM Neoverse cores
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 9c42c6b5e016..7e56b1796f59 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -115,8 +115,8 @@ let
     src = fetchFromGitHub {
       owner = "vllm-project";
       repo = "FlashMLA";
-      rev = "a757314c04eedd166e329e846c820eb1bdd702de";
-      hash = "sha256-KT9R6ju7XzgqKHPGQwzw0yNiKL3DNW6qJrEBvmLn4hY=";
+      rev = "5f65b85703c7ed75fda01e06495077caad207c3f";
+      hash = "sha256-DO9EFNSoAgyfRRc095v1UjT+Zdzk4cFY0+n28FVEwI0=";
     };
 
     dontConfigure = true;
@@ -271,7 +271,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.10.2";
+  version = "0.11.0";
   pyproject = true;
 
   stdenv = torch.stdenv;
@@ -280,7 +280,7 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${version}";
-    hash = "sha256-m9P4cxxdAToGKKIyTQdFupG3vZ3sEueMMxjugYfjKbo=";
+    hash = "sha256-uYK/e9McEyrDTACMk5S0cGCjai9rf6HMR9dpPL7ISYc=";
   };
 
   patches = [
