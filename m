From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/99] cudaPackages.libnvjpeg_2k: init at 0.9.0
Date: Thu, 28 Aug 2025 00:23:48 +0000
Message-ID: <437723.patch.36a8a15416e9@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/36a8a15416e918d8bee6a963c622a5b7dfc38a9a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../_cuda/manifests/nvjpeg2000/README.md      |  5 +++
 .../manifests/nvjpeg2000/redistrib_0.9.0.json | 35 +++++++++++++++++++
 .../cuda-modules/packages/libnvjpeg_2k.nix    | 22 ++++++++++++
 pkgs/top-level/cuda-packages.nix              |  4 +++
 4 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json
 create mode 100644 pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/README.md
new file mode 100644
index 000000000000..5e5a9300ff9a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/README.md
@@ -0,0 +1,5 @@
+# nvjpeg2000
+
+Link: <https://developer.download.nvidia.com/compute/nvjpeg2000/redist/>
+
+Requirements: <https://docs.nvidia.com/cuda/nvjpeg2000/userguide.html#platforms-supported>
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json
new file mode 100644
index 000000000000..a611460cba67
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json
@@ -0,0 +1,35 @@
+{
+    "release_date": "2025-08-05",
+    "release_label": "0.9.0",
+    "release_product": "nvjpeg2000",
+    "libnvjpeg_2k": {
+        "name": "NVIDIA nvJPEG 2000",
+        "license": "nvJPEG 2K",
+        "license_path": "libnvjpeg_2k/LICENSE.txt",
+        "version": "0.9.0.43",
+        "linux-x86_64": {
+            "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.9.0.43-archive.tar.xz",
+            "sha256": "1d26f62a7141e81c604342a610deb8ad8d10e1c08cb59598881dc201e59f21a3",
+            "md5": "88e231d23f60bfc0effc871ccf465b3a",
+            "size": "15407304"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.9.0.43-archive.tar.xz",
+            "sha256": "03e37b8e0f2d67a1ee376e6ac54fa9d62284bbdbf9edf90ea7d0a05b4c45bce1",
+            "md5": "1b6b06ec71a67e1a70b15e379cd8c9ca",
+            "size": "15432332"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.9.0.43-archive.zip",
+            "sha256": "272d409945cd1c00beaa7f5d4c8197139aa32394358ea76d83f2cd2b51faf0c7",
+            "md5": "6828d19ce79b943705e22d5cd4dbe6c4",
+            "size": "14206962"
+        },
+        "linux-aarch64": {
+            "relative_path": "libnvjpeg_2k/linux-aarch64/libnvjpeg_2k-linux-aarch64-0.9.0.43-archive.tar.xz",
+            "sha256": "b2285c1da026bd189e837800da2a26cb75ce45ccb23ea7e6ee65114b3dcee66c",
+            "md5": "608ef4eb15da8fda26b5b649c340855d",
+            "size": "5384888"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
new file mode 100644
index 000000000000..b9250be6248b
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
@@ -0,0 +1,22 @@
+{ buildRedist }:
+buildRedist {
+  redistName = "nvjpeg2000";
+  pname = "libnvjpeg_2k";
+
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+    "static"
+  ];
+
+  meta = {
+    description = "Accelerates the decoding and encoding of JPEG2000 images on NVIDIA GPUs";
+    longDescription = ''
+      The nvJPEG2000 library accelerates the decoding and encoding of JPEG2000 images on NVIDIA GPUs.
+    '';
+    homepage = "https://docs.nvidia.com/cuda/nvjpeg2000";
+    changelog = "https://docs.nvidia.com/cuda/nvjpeg2000/releasenotes.html";
+  };
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 296ccba3c0b9..f4aed78c5a9d 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -35,6 +35,7 @@ in
       cutensor = "2.3.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
+      nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -52,6 +53,7 @@ in
       cutensor = "2.3.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
+      nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -69,6 +71,7 @@ in
       cutensor = "2.3.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
+      nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -86,6 +89,7 @@ in
       cutensor = "2.3.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
+      nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
