From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/99] cudaPackages.cuquantum: init at 25.09.0
Date: Thu, 28 Aug 2025 00:23:45 +0000
Message-ID: <437723.patch.51df36946124@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/51df369461246392638e74eaec3925a089e06def
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../_cuda/manifests/cuquantum/README.md       |  5 +++
 .../cuquantum/redistrib_25.09.0.json          | 43 +++++++++++++++++++
 .../cuda-modules/packages/cuquantum.nix       | 41 ++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  4 ++
 4 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json
 create mode 100644 pkgs/development/cuda-modules/packages/cuquantum.nix

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
new file mode 100644
index 000000000000..e9601dcb9d9c
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
@@ -0,0 +1,5 @@
+# cuquantum
+
+Link: <https://developer.download.nvidia.com/compute/cuquantum/redist/>
+
+Requirements: <https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies>
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json
new file mode 100644
index 000000000000..a66a8c10a557
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2025-09-08",
+    "release_label": "25.09.0",
+    "release_product": "cuquantum",
+    "cuquantum": {
+        "name": "NVIDIA cuQuantum",
+        "license": "cuQuantum",
+        "license_path": "cuquantum/LICENSE.txt",
+        "version": "25.09.0.7",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-25.09.0.7_cuda12-archive.tar.xz",
+                "sha256": "fec8fcceeb9b62f2dff37834a9cd44c6ab05486dec0ebc5ae3452dd8d6390ea0",
+                "md5": "b57e63b14a2a83115fc11ebb0fa93f61",
+                "size": "115548260"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-25.09.0.7_cuda13-archive.tar.xz",
+                "sha256": "3f1e706c0ee582341ec4f103d37c92d90ef16d1cfac42f502c44b2feb6861dd9",
+                "md5": "9e11c71d25231c962b8df11adb4e570b",
+                "size": "119378588"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-25.09.0.7_cuda12-archive.tar.xz",
+                "sha256": "b63237e122a32f2576118297c291597815c9c3573daf5c9b4592ada7af13fc17",
+                "md5": "5b7d6dcf44d2e80eb155a22574b71b3a",
+                "size": "115171716"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-25.09.0.7_cuda13-archive.tar.xz",
+                "sha256": "629d3e6749ac49e96de4469477d3b0172581896c7273890bc355420b344fac87",
+                "md5": "624ddcbf89311a43f2d7fb6671e37c6b",
+                "size": "119179132"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
new file mode 100644
index 000000000000..eec280fedb07
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -0,0 +1,41 @@
+{
+  buildRedist,
+  cuda_cudart,
+  cuda_nvml_dev,
+  lib,
+  libcublas,
+  libcurand,
+  libcusolver,
+  libcutensor,
+}:
+buildRedist {
+  redistName = "cuquantum";
+  pname = "cuquantum";
+
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+    "static"
+  ];
+
+  buildInputs = [
+    cuda_cudart
+    (lib.getOutput "stubs" cuda_nvml_dev) # for libnvidia-ml.so
+    libcublas
+    libcurand
+    libcusolver
+    libcutensor
+  ];
+
+  meta = {
+    description = "Set of high-performance libraries and tools for accelerating quantum computing simulations at both the circuit and device level by orders of magnitude";
+    longDescription = ''
+      NVIDIA cuQuantum SDK is a set of high-performance libraries and tools for accelerating quantum computing
+      simulations at both the circuit and device level by orders of magnitude.
+    '';
+    homepage = "https://developer.nvidia.com/cuquantum-sdk";
+    changelog = "https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html";
+  };
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index e0343c662839..58c06dc2155e 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -29,6 +29,7 @@ in
       cuda = "12.6.3";
       cudnn = "9.13.0";
       cudss = "0.6.0";
+      cuquantum = "25.09.0";
       cusparselt = "0.6.3";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -43,6 +44,7 @@ in
       cuda = "12.8.1";
       cudnn = "9.13.0";
       cudss = "0.6.0";
+      cuquantum = "25.09.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -57,6 +59,7 @@ in
       cuda = "12.9.1";
       cudnn = "9.13.0";
       cudss = "0.6.0";
+      cuquantum = "25.09.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -71,6 +74,7 @@ in
       cuda = "13.0.2";
       cudnn = "9.13.0";
       cudss = "0.6.0";
+      cuquantum = "25.09.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
