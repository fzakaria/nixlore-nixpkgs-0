From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/60] _cuda.lib.licenses: init
Date: Thu, 09 Oct 2025 22:40:46 +0000
Message-ID: <450477.patch.0a23dfcb21b1@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/0a23dfcb21b18663b95133e24899ec53e39cdb97
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/_cuda/lib/default.nix        |  3 +
 .../cuda-modules/_cuda/lib/licenses.nix       | 55 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/licenses.nix

diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index b2fe9838de61..f227e66864f2 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -18,6 +18,9 @@
     allowUnfreeCudaPredicate
     ;
 
+  # See ./licenses.nix for documentation.
+  licenses = import ./licenses.nix;
+
   # See ./meta.nix for documentation.
   inherit (import ./meta.nix { inherit _cuda lib; })
     _mkMetaBadPlatforms
diff --git a/pkgs/development/cuda-modules/_cuda/lib/licenses.nix b/pkgs/development/cuda-modules/_cuda/lib/licenses.nix
new file mode 100644
index 000000000000..68b5ec7cc32a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/licenses.nix
@@ -0,0 +1,55 @@
+{
+  cudnn = {
+    shortName = "cuDNN EULA";
+    fullName = "cuDNN SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+    url = "https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/eula.html";
+    free = false;
+    redistributable = false;
+  };
+
+  cusparse_lt = {
+    shortName = "cuSPARSELt EULA";
+    fullName = "cuSPARSELt SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+    url = "https://docs.nvidia.com/cuda/cusparselt/license.html";
+    free = false;
+    redistributable = false;
+  };
+
+  cutensor = {
+    shortName = "cuTENSOR EULA";
+    fullName = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+    url = "https://docs.nvidia.com/cuda/cutensor/latest/license.html";
+    free = false;
+    redistributable = false;
+  };
+
+  tensorrt = {
+    shortName = "TensorRT EULA";
+    fullName = "TensorRT SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+    url = "https://docs.nvidia.com/deeplearning/tensorrt/latest/reference/sla.html";
+    free = false;
+    redistributable = false;
+  };
+
+  math_sdk_sla = {
+    shortName = "NVIDIA Math SDK SLA";
+    fullName = "LICENSE AGREEMENT FOR NVIDIA MATH LIBRARIES SOFTWARE DEVELOPMENT KITS";
+    url = "https://developer.download.nvidia.com/compute/mathdx/License.txt";
+    free = false;
+    redistributable = false;
+  };
+
+  # "license": "CUDA Toolkit",
+  # "license": "NVIDIA Driver",
+  # "license": "NVIDIA Proprietary",
+  # "license": "NVIDIA",
+  # "license": "NVIDIA SLA",
+  # "license": "cuDSS library",
+  # "license": "cuQuantum",
+  # "license": "libcusolvermp library",
+  # "license": "NPP PLUS library",
+  # "license": "nvCOMP library",
+  # "license": "nvJPEG 2K",
+  # "license": "NVPL",
+  # "license": "nvTIFF",
+}
