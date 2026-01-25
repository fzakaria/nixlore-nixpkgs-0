From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: fix cuda build
Date: Sun, 25 Jan 2026 00:24:05 +0000
Message-ID: <483507.patch.36425e0ffb08@nixpkgs.nixlore.dev>
In-Reply-To: <483507@nixpkgs.nixlore.dev>
References: <483507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483507/commits/36425e0ffb08d1959cf1b2ed8791b61a063cbb67
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitsandbytes/default.nix   | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 4d33e8f943c0..7ad345a0fc2b 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -17,6 +17,9 @@
   scipy,
   trove-classifiers,
 
+  # passthru
+  bitsandbytes,
+
   cudaSupport ? torch.cudaSupport,
   cudaPackages ? torch.cudaPackages,
   rocmSupport ? torch.rocmSupport,
@@ -26,12 +29,9 @@
 }:
 
 let
-  pname = "bitsandbytes";
-  version = "0.49.1";
-
   brokenConditions = lib.attrsets.filterAttrs (_: cond: cond) {
     "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
-    "CUDA is not targeting Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;
+    "CUDA is not targeting Linux" = cudaSupport && !effectiveStdenv.hostPlatform.isLinux;
   };
 
   inherit (cudaPackages) cudaMajorMinorVersion;
@@ -72,15 +72,18 @@ let
     name = "cuda-redist-${cudaMajorMinorVersion}";
     paths = cuda-common-redist;
   };
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 in
-buildPythonPackage {
-  inherit pname version;
+buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
+  pname = "bitsandbytes";
+  version = "0.49.1";
+
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bitsandbytes-foundation";
     repo = "bitsandbytes";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-nNhxDJITXNIZMXuZdzpF5dl1K1kFEVQ0gbTqZnOf/sI=";
   };
 
@@ -196,16 +199,21 @@ buildPythonPackage {
     updateScript = gitUpdater {
       ignoredVersions = "continuous-release.*";
     };
+
+    gpuCheck = bitsandbytes.overridePythonAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+      doCheck = true;
+    };
   };
 
   meta = {
     description = "8-bit CUDA functions for PyTorch";
     homepage = "https://github.com/bitsandbytes-foundation/bitsandbytes";
-    changelog = "https://github.com/bitsandbytes-foundation/bitsandbytes/releases/tag/${version}";
+    changelog = "https://github.com/bitsandbytes-foundation/bitsandbytes/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       bcdarwin
       jk
     ];
   };
-}
+})
