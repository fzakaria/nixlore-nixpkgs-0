From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.vllm: fix missing CUDA_HOME at runtime
Date: Sat, 10 Oct 2026 18:38:20 +0000
Message-ID: <572573.patch.45e0397fb3c5@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/45e0397fb3c564c1ffcf345e27b5bb0eca601517
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things look for it. This would be better cut-down to just what is
needed, but that can always happen later and this is (IMO) a good
starting point.

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 pkgs/development/python-modules/vllm/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index f0def5d1458b..1df17e61961e 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -726,6 +726,15 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       "VLLM_NCCL_SO_PATH"
       "${cudaPackages.nccl}/lib/libnccl.so"
     ]
+    ++ lib.optionals cudaSupport [
+      "--set"
+      "CUDA_HOME"
+      "${cudaPackages.cudatoolkit}"
+
+      "--set"
+      "CUDA_PATH"
+      "${cudaPackages.cudatoolkit}"
+    ]
     ++ lib.optionals rocmSupport [
       "--set"
       "HIP_DEVICE_LIB_PATH"
