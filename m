From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/99] cudaPackages.gdrcopy: init at 2.5.1
Date: Thu, 28 Aug 2025 00:24:25 +0000
Message-ID: <437723.patch.3a57a460b3db@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/3a57a460b3dbe011f18109e7f6a70a206219d309
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/gdrcopy.nix         | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/gdrcopy.nix

diff --git a/pkgs/development/cuda-modules/packages/gdrcopy.nix b/pkgs/development/cuda-modules/packages/gdrcopy.nix
new file mode 100644
index 000000000000..433b8b3f3130
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/gdrcopy.nix
@@ -0,0 +1,113 @@
+{
+  _cuda,
+  backendStdenv,
+  cuda_cudart,
+  cuda_nvcc,
+  cudaMajorMinorVersion,
+  cudaNamePrefix,
+  fetchFromGitHub,
+  flags,
+  lib,
+  # passthru.updateScript
+  gitUpdater,
+}:
+let
+  inherit (_cuda.lib) _mkMetaBadPlatforms;
+  inherit (lib) licenses maintainers teams;
+in
+backendStdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
+  name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
+  pname = "gdrcopy";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "gdrcopy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2cDsDc1lGW9rNF1q3EhjmiJhNaIwuFYlNdooPe7/R2I=";
+  };
+
+  outputs = [ "out" ];
+
+  nativeBuildInputs = [
+    cuda_nvcc
+  ];
+
+  postPatch = ''
+    nixLog "patching shebang in $PWD/config_arch"
+    patchShebangs "$PWD/config_arch"
+
+    nixLog "patching awk expression in $PWD/Makefile"
+    substituteInPlace "$PWD/Makefile" \
+      --replace-fail \
+        "/\#" \
+        "/#" \
+      --replace-fail \
+        'lib64' \
+        'lib'
+
+    nixLog "patching $PWD/src/Makefile"
+    substituteInPlace "$PWD/src/Makefile" \
+      --replace-fail \
+        "/\#" \
+        "/#"
+
+    nixLog "patching $PWD/tests/Makefile"
+    substituteInPlace "$PWD/tests/Makefile" \
+      --replace-fail \
+        'CUDA_VERSION := $(shell $(GET_CUDA_VERSION) $(NVCC))' \
+        'CUDA_VERSION := ${cudaMajorMinorVersion}' \
+      --replace-fail \
+        'NVCCFLAGS ?= $(shell $(GET_CUDA_GENCODE) $(NVCC)) $(NVCC_STD)' \
+        'NVCCFLAGS ?= ${flags.gencodeString} $(NVCC_STD)' \
+      --replace-fail \
+        'lib64' \
+        'lib'
+  '';
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    cuda_cudart
+  ];
+
+  buildFlags = [
+    # Makefile variables which must be set explicitly
+    "CUDA=${lib.getLib cuda_cudart}"
+    "NVCC=${lib.getExe cuda_nvcc}" # TODO: shoud be using cuda_nvcc from pkgsBuildHost
+
+    # Make targets
+    # NOTE: We cannot use `all` because it includes the driver, which needs the driver source code.
+    "lib"
+    "exes"
+  ];
+
+  # Tests require gdrdrv be installed (don't know how to communicate dependency on the driver).
+  doCheck = false;
+
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "prefix=/"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    inherit (finalAttrs) pname version;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Fast GPU memory copy library based on NVIDIA GPUDirect RDMA technology";
+    homepage = "https://github.com/NVIDIA/gdrcopy";
+    license = licenses.mit;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = [ maintainers.connorbaker ];
+    teams = [ teams.cuda ];
+  };
+})
