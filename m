From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.vllm: fix missing CUDA_HOME at runtime
Date: Tue, 08 Dec 2026 12:11:31 +0000
Message-ID: <599214.patch.6f60c2aea904@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/6f60c2aea9047e73860e6d813c7ca38d124a277c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208121131.4Zi9AESN2enqh6qkTLHu-i71LJ6pLkvfWa1YhTvk_W0@z>

Some things look for it. This would be better cut-down to just what is
needed, but that can always happen later and this is (IMO) a good
starting point.

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 pkgs/development/python-modules/vllm/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index df64760382fc..528dead19e20 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -755,6 +755,15 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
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
