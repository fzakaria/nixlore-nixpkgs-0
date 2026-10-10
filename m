From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.vllm: fix DeepGEMM build
Date: Sat, 10 Oct 2026 18:38:21 +0000
Message-ID: <572573.patch.810442fe022d@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/810442fe022de0ccb64da888f73dd96527966b74
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now tries to use the src directory for the build itself, so needs to
be able to write to it. So copy the read-only src into the current dir.
---
 pkgs/development/python-modules/vllm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 1df17e61961e..566ee9e65a96 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -663,7 +663,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   cmakeFlags = [
   ]
   ++ lib.optionals cudaSupport [
-    (lib.cmakeFeature "DEEPGEMM_SRC_DIR" (lib.getDev deepgemm).outPath)
     (lib.cmakeFeature "DEEPSELECT_SRC_DIR" (lib.getDev deepselect).outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" (lib.getDev cutlass).outPath)
     (lib.cmakeFeature "FLASH_KDA_SRC_DIR" (lib.getDev flashkda).outPath)
@@ -713,6 +712,11 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     # See: https://github.com/vllm-project/vllm/blob/v0.7.1/setup.py#L75-L109
     # There's also NVCC_THREADS but Nix/Nixpkgs doesn't really have this concept.
     export MAX_JOBS="$NIX_BUILD_CORES"
+  ''
+  # DeepGEMM is built in-place, so need to copy it into src
+  + lib.optionalString cudaSupport ''
+    cp -r --no-preserve=mode ${(lib.getDev deepgemm).outPath} deepgemm-src
+    export DEEPGEMM_SRC_DIR=deepgemm-src
   '';
 
   pythonImportsCheck = [ "vllm" ];
