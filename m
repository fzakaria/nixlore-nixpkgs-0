From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/60] cudaPackages.cudnn_samples: init
Date: Thu, 09 Oct 2025 22:41:07 +0000
Message-ID: <450477.patch.559eb536a992@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/559eb536a992704e33a66cfcaf711bab1f490741
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/cudnn_samples.nix   | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cudnn_samples.nix

diff --git a/pkgs/development/cuda-modules/packages/cudnn_samples.nix b/pkgs/development/cuda-modules/packages/cudnn_samples.nix
new file mode 100644
index 000000000000..ff4e743c0eb6
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cudnn_samples.nix
@@ -0,0 +1,36 @@
+{
+  buildRedist,
+  cmake,
+  cuda_cudart,
+  cuda_nvcc,
+  cudnn,
+  lib,
+}:
+buildRedist (finalAttrs: {
+  redistName = "cudnn";
+  pname = "cudnn_samples";
+
+  outputs = [ "out" ];
+
+  allowFHSReferences = true;
+
+  # Sources are nested in a directory with the same name as the package
+  setSourceRoot = "sourceRoot=$(echo */src/cudnn_samples_v${lib.versions.major finalAttrs.version}/)";
+
+  nativeBuildInputs = [
+    cmake
+    cuda_nvcc
+  ];
+
+  buildInputs = [
+    cuda_cudart
+    cudnn
+  ];
+
+  brokenAssertions = [
+    {
+      message = "FreeImage is required as a subdirectory and @connorbaker has not yet patched the build to find it";
+      assertion = false;
+    }
+  ];
+})
