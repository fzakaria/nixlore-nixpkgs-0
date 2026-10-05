From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cudaPackages.libnvsdm: init
Date: Mon, 05 Oct 2026 12:05:47 +0000
Message-ID: <570490.patch.23d8df3c668b@nixpkgs.nixlore.dev>
In-Reply-To: <570490@nixpkgs.nixlore.dev>
References: <570490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570490/commits/23d8df3c668bf33247e1641291006505086ef474
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GLM-5.2 in Kilo-Code 7.6.2, VSCodium 1.26.04524
---
 pkgs/development/cuda-modules/README.md         |  1 -
 .../cuda-modules/packages/libnvsdm.nix          | 17 +++++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/cuda-modules/packages/libnvsdm.nix

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 0b47c0aafae3..97cc8ea152a4 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -39,7 +39,6 @@ not straightforward to include. These packages are:
   - `mft`: unsure of purpose; contains FHS paths.
   - `nvidia_driver`: we don't use the drivers from the CUDA releases; irrelevant.
   - `libnvidia_nscq`: NVSwitch software
-  - `libnvsdm`: NVSwitch software
 - `cublasmp`:
   - `libcublasmp`: `nvshmem` isn't packaged.
 - `cudnn`:
diff --git a/pkgs/development/cuda-modules/packages/libnvsdm.nix b/pkgs/development/cuda-modules/packages/libnvsdm.nix
new file mode 100644
index 000000000000..da52aa912d10
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libnvsdm.nix
@@ -0,0 +1,17 @@
+{ buildRedist }:
+buildRedist {
+  redistName = "cuda";
+  pname = "libnvsdm";
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
+  allowFHSReferences = true;
+
+  meta = {
+    description = "NVIDIA NVSwitch Device Manager library";
+    homepage = "https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide";
+  };
+}
