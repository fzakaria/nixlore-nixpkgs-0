From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cudaPackages.nvlsm: init
Date: Fri, 02 Oct 2026 13:37:41 +0000
Message-ID: <569456.patch.b0714f8cbd4e@nixpkgs.nixlore.dev>
In-Reply-To: <569456@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456/commits/b0714f8cbd4e85d3e17594d014b0eb63d3819bee
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GLM-5.2 in Kilo-Code 7.6.2, VSCodium 1.26.04524
---
 pkgs/development/cuda-modules/README.md       |  1 -
 .../cuda-modules/packages/nvlsm.nix           | 20 +++++++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/cuda-modules/packages/nvlsm.nix

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index a37d0125df8e..0b47c0aafae3 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -38,7 +38,6 @@ not straightforward to include. These packages are:
   - `mft_oem`: unsure of purpose; contains FHS paths.
   - `mft`: unsure of purpose; contains FHS paths.
   - `nvidia_driver`: we don't use the drivers from the CUDA releases; irrelevant.
-  - `nvlsm`: contains FHS paths/NVSwitch and NVLINK software
   - `libnvidia_nscq`: NVSwitch software
   - `libnvsdm`: NVSwitch software
 - `cublasmp`:
diff --git a/pkgs/development/cuda-modules/packages/nvlsm.nix b/pkgs/development/cuda-modules/packages/nvlsm.nix
new file mode 100644
index 000000000000..120484659a50
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvlsm.nix
@@ -0,0 +1,20 @@
+{ buildRedist }:
+buildRedist {
+  redistName = "cuda";
+  pname = "nvlsm";
+
+  outputs = [ "out" ];
+
+  allowFHSReferences = true;
+
+  meta = {
+    description = "NVIDIA NVLSM (NVLink Subnet Manager) for 4th-generation NVSwitch management";
+    longDescription = ''
+      NVLSM is the NVLink Subnet Manager component used on systems with 4th-generation NVSwitch
+      silicon (e.g. B200 SXM). It manages the NVLink fabric topology, routing, and quality of
+      service between GPUs and NVSwitches. It is typically started before nvidia-fabricmanager,
+      which uses the management GUID discovered by NVLSM.
+    '';
+    homepage = "https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide";
+  };
+}
