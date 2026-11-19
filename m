From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cudaPackages.cuquantum: flag unsupported cuSOLVERMp versions
Date: Thu, 19 Nov 2026 18:17:12 +0000
Message-ID: <590547.patch.fc2e2f2b04e7@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/fc2e2f2b04e7ae29a91b93fbbc13ef1375565f2d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../cuda-modules/packages/cuquantum.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 960a7d59b6e0..3c06384ebae4 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -76,6 +76,25 @@ buildRedist (
       '';
       homepage = "https://developer.nvidia.com/cuquantum-sdk";
       changelog = "https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html";
+      # https://docs.nvidia.com/cuda/cuquantum/26.11.0/getting-started/index.html#distributed-tensor-decomposition-additional-requirements
+      problems =
+        lib.optionalAttrs
+          (
+            cuquantumAtLeast "26.09"
+            && libcusolvermp.meta.available
+            && (
+              lib.versionOlder libcusolvermp.version "0.9.1" || lib.versionAtLeast libcusolvermp.version "0.10.0"
+            )
+          )
+          {
+            incompatible-cusolvermp = {
+              kind = "broken";
+              message = ''
+                cuTensorNet distributed QR and SVD require cuSOLVERMp >= 0.9.1 and < 0.10.0.
+                This CUDA package set supplies cuSOLVERMp ${libcusolvermp.version}.
+              '';
+            };
+          };
     };
   }
 )
