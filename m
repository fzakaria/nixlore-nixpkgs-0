From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: use merged CUDA toolkit root
Date: Fri, 31 Jul 2026 08:59:35 +0000
Message-ID: <547689.patch.6c3cf9c53b77@nixpkgs.nixlore.dev>
In-Reply-To: <547689@nixpkgs.nixlore.dev>
References: <547689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547689/commits/6c3cf9c53b774f79e0a8f8a9fd18a0ede1659673
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 24ca0546d0ff..281f26189980 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -172,7 +172,12 @@ goBuild (finalAttrs: {
       CFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
       CXXFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
     }
-    // lib.optionalAttrs enableCuda { CUDA_PATH = cudaPath; }
+    // lib.optionalAttrs enableCuda {
+      CUDA_PATH = cudaPath;
+      # Nested llama.cpp builds require one toolkit root containing
+      # nvcc and the split CUDA libraries.
+      CUDAToolkit_ROOT = cudaToolkit;
+    }
     // lib.optionalAttrs enableVulkan { VULKAN_SDK = shaderc.bin; };
 
   nativeBuildInputs = [
