From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] cudaPackages.tensorrt: tolerate absent Windows CMake exports
Date: Thu, 19 Nov 2026 18:17:14 +0000
Message-ID: <590547.patch.af73f0f550e2@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/af73f0f550e2a688ac3aea6925377a15a8def3d4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/cuda-modules/packages/tensorrt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 0298ab315651..ae5eec51274f 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -180,7 +180,7 @@ buildRedist (
     # In 11.5, the Windows libraries have their own optional component. Remove its targets along with the libraries.
     + optionalString (tensorrtAtLeast "11.5") ''
       nixLog "removing CMake targets for Windows libraries"
-      rm --verbose "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-Enterprise-WinBuilderResourceTargets*.cmake
+      rm --force --verbose "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-Enterprise-WinBuilderResourceTargets*.cmake
     ''
     # Earlier versions put the Windows libraries in the main export. Drop its checks for the removed files.
     + optionalString (tensorrtAtLeast "11.2.1" && tensorrtOlder "11.5") ''
