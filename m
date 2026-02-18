From: "Thore Sommer" <thore.sommer@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvbandwidth: add package
Date: Wed, 18 Feb 2026 07:57:27 +0000
Message-ID: <491662.patch.831e89aecc06@nixpkgs.nixlore.dev>
In-Reply-To: <491662@nixpkgs.nixlore.dev>
References: <491662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491662/commits/831e89aecc06e379e94d80b12acd5633fa5b33c1
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvbandwidth/package.nix | 72 +++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvbandwidth/package.nix

diff --git a/pkgs/by-name/nv/nvbandwidth/package.nix b/pkgs/by-name/nv/nvbandwidth/package.nix
new file mode 100644
index 000000000000..11fe9a4536a7
--- /dev/null
+++ b/pkgs/by-name/nv/nvbandwidth/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  cudaPackages,
+  boost,
+  autoAddDriverRunpath,
+}:
+
+cudaPackages.backendStdenv.mkDerivation rec {
+  pname = "nvbandwidth";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvbandwidth";
+    rev = "v${version}";
+    hash = "sha256-PhJY7F0aGNoejLlhSNT3p3PjYKfywCq2nZGvHTu0Q/8=";
+
+  };
+
+  nativeBuildInputs = [
+    cmake
+    cudaPackages.cuda_nvcc
+    autoAddDriverRunpath
+  ];
+
+  buildInputs = [
+    boost
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvml_dev
+  ];
+
+  env.LDFLAGS = toString [
+    # Fake libcuda.so (the real one is deployed impurely)
+    "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs"
+    # Fake libnvidia-ml.so (the real one is deployed impurely)
+    "-L${lib.getOutput "stubs" cudaPackages.cuda_nvml_dev}/lib/stubs"
+  ];
+
+  postPatch = ''
+    # Handle missing /etc/os-release
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'file(READ "/etc/os-release" OS_RELEASE_CONTENT)' \
+                     'if(EXISTS "/etc/os-release")
+        file(READ "/etc/os-release" OS_RELEASE_CONTENT)
+    else()
+        set(OS_RELEASE_CONTENT "")
+    endif()'
+
+    # Force shared Boost libraries
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(Boost_USE_STATIC_LIBS ON)' \
+                     'set(Boost_USE_STATIC_LIBS OFF)'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp nvbandwidth $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A tool for bandwidth measurements on NVIDIA GPUs";
+    homepage = "https://github.com/NVIDIA/nvbandwidth";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ths-on ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nvbandwidth";
+  };
+}
