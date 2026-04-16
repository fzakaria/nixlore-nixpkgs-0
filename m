From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] cudaPackages.libcuobjclient: init at 1.0.0.26
Date: Thu, 16 Apr 2026 10:29:56 +0000
Message-ID: <510553.patch.3cd156f20ad2@nixpkgs.nixlore.dev>
In-Reply-To: <510553@nixpkgs.nixlore.dev>
References: <510553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510553/commits/3cd156f20ad2f512759282527238febb61050e4c
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/libcuobjclient.nix  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/libcuobjclient.nix

diff --git a/pkgs/development/cuda-modules/packages/libcuobjclient.nix b/pkgs/development/cuda-modules/packages/libcuobjclient.nix
new file mode 100644
index 000000000000..e4e4655f8c36
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libcuobjclient.nix
@@ -0,0 +1,31 @@
+{
+  buildRedist,
+  libcufile,
+  numactl,
+}:
+buildRedist {
+  redistName = "cuda";
+  pname = "libcuobjclient";
+
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+  ];
+
+  buildInputs = [
+    libcufile
+    numactl
+  ];
+
+  meta = {
+    description = "CUDA cuObject Client";
+    longDescription = ''
+      High-performance suite of libraries designed to enable direct data transfers between GPU
+      memory or system memory and object storage (S3-compatible) solution via RDMA.
+    '';
+    homepage = "https://docs.nvidia.com/gpudirect-storage/cuobject/";
+    changelog = "https://docs.nvidia.com/gpudirect-storage/cuobject/";
+  };
+}
