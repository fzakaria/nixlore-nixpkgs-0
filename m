From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.vllm: fix DeepGEMM build
Date: Tue, 08 Dec 2026 12:11:32 +0000
Message-ID: <599214.patch.2f3d2df11837@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/2f3d2df11837ba7628f2ca661ee00f7694f6a394
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now tries to use the src directory for the build itself, so needs to
be able to write to it. So copy the read-only src into the current dir.
---
 pkgs/development/python-modules/vllm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 528dead19e20..81fdc3717f52 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -687,7 +687,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   cmakeFlags = [
   ]
   ++ lib.optionals cudaSupport [
-    (lib.cmakeFeature "DEEPGEMM_SRC_DIR" (lib.getDev deepgemm).outPath)
     (lib.cmakeFeature "DEEPSELECT_SRC_DIR" (lib.getDev deepselect).outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" (lib.getDev cutlass).outPath)
     (lib.cmakeFeature "FLASH_KDA_SRC_DIR" (lib.getDev flashkda).outPath)
@@ -742,6 +741,11 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   + lib.optionalString useAcl ''
     cp -r --no-preserve=mode ${arm-compute-library-src} "$NIX_BUILD_TOP/arm_compute-src"
     export ACL_ROOT_DIR="$NIX_BUILD_TOP/arm_compute-src"
+  ''
+  # DeepGEMM is built in-place, so need to copy it into src
+  + lib.optionalString cudaSupport ''
+    cp -r --no-preserve=mode ${(lib.getDev deepgemm).outPath} deepgemm-src
+    export DEEPGEMM_SRC_DIR=deepgemm-src
   '';
 
   pythonImportsCheck = [ "vllm" ];
