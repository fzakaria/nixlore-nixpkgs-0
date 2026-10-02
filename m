From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cudaPackages.libnvidia_nscq: init
Date: Fri, 02 Oct 2026 13:37:43 +0000
Message-ID: <569456.patch.916eee94e178@nixpkgs.nixlore.dev>
In-Reply-To: <569456@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456/commits/916eee94e178baa96d9425d891549aece88967bf
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GLM-5.2 in Kilo-Code 7.6.2, VSCodium 1.26.04524
---
 pkgs/development/cuda-modules/README.md         |  1 -
 .../cuda-modules/packages/libnvidia_nscq.nix    | 17 +++++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/cuda-modules/packages/libnvidia_nscq.nix

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 97cc8ea152a4..7f89552ea13c 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -38,7 +38,6 @@ not straightforward to include. These packages are:
   - `mft_oem`: unsure of purpose; contains FHS paths.
   - `mft`: unsure of purpose; contains FHS paths.
   - `nvidia_driver`: we don't use the drivers from the CUDA releases; irrelevant.
-  - `libnvidia_nscq`: NVSwitch software
 - `cublasmp`:
   - `libcublasmp`: `nvshmem` isn't packaged.
 - `cudnn`:
diff --git a/pkgs/development/cuda-modules/packages/libnvidia_nscq.nix b/pkgs/development/cuda-modules/packages/libnvidia_nscq.nix
new file mode 100644
index 000000000000..563adc0a92b0
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libnvidia_nscq.nix
@@ -0,0 +1,17 @@
+{ buildRedist }:
+buildRedist {
+  redistName = "cuda";
+  pname = "libnvidia_nscq";
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
+  allowFHSReferences = true;
+
+  meta = {
+    description = "NVIDIA NSCQ (Node Scalable Coherency Quantum) API for NVSwitch communication";
+    homepage = "https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide";
+  };
+}
