From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ctranslate2: move to by-name
Date: Tue, 07 Oct 2025 10:38:01 +0000
Message-ID: <449460.patch.f9bbe9049f4b@nixpkgs.nixlore.dev>
In-Reply-To: <449460@nixpkgs.nixlore.dev>
References: <449460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449460/commits/f9bbe9049f4bec2a8ea2f27ef6c3e2cf97cacc3a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctranslate2/package.nix       | 105 ++++++++++++++++++
 .../libraries/ctranslate2/default.nix         | 104 -----------------
 pkgs/top-level/all-packages.nix               |   6 -
 3 files changed, 105 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/ct/ctranslate2/package.nix
 delete mode 100644 pkgs/development/libraries/ctranslate2/default.nix

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
new file mode 100644
index 000000000000..8484d66f3757
--- /dev/null
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  config,
+  fetchFromGitHub,
+  cmake,
+  llvmPackages, # openmp
+  withMkl ? false,
+  mkl,
+  withCUDA ? config.cudaSupport,
+  withCuDNN ? withCUDA && (cudaPackages ? cudnn),
+  cudaPackages,
+  # Enabling both withOneDNN and withOpenblas is broken
+  # https://github.com/OpenNMT/CTranslate2/issues/1294
+  withOneDNN ? false,
+  oneDNN,
+  withOpenblas ? true,
+  openblas,
+  withRuy ? true,
+
+  # passthru tests
+  libretranslate,
+  wyoming-faster-whisper,
+}:
+
+let
+  cmakeBool = b: if b then "ON" else "OFF";
+  stdenv' = if withCUDA then cudaPackages.backendStdenv else stdenv;
+in
+stdenv'.mkDerivation rec {
+  pname = "ctranslate2";
+  version = "4.6.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenNMT";
+    repo = "CTranslate2";
+    rev = "v${version}";
+    hash = "sha256-EM2kunqtxo0BTIzrEomfaRsdav7sx6QEOhjDtjjSoYY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withCUDA [
+    cudaPackages.cuda_nvcc
+  ];
+
+  cmakeFlags = [
+    # https://opennmt.net/CTranslate2/installation.html#build-options
+    # https://github.com/OpenNMT/CTranslate2/blob/54810350e662ebdb01ecbf8e4a746f02aeff1dd7/python/tools/prepare_build_environment_linux.sh#L53
+    # https://github.com/OpenNMT/CTranslate2/blob/59d223abcc7e636c1c2956e62482bc3299cc7766/python/tools/prepare_build_environment_macos.sh#L12
+    "-DOPENMP_RUNTIME=COMP"
+    "-DWITH_CUDA=${cmakeBool withCUDA}"
+    "-DWITH_CUDNN=${cmakeBool withCuDNN}"
+    "-DWITH_DNNL=${cmakeBool withOneDNN}"
+    "-DWITH_OPENBLAS=${cmakeBool withOpenblas}"
+    "-DWITH_RUY=${cmakeBool withRuy}"
+    "-DWITH_MKL=${cmakeBool withMkl}"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DWITH_ACCELERATE=ON";
+
+  buildInputs =
+    lib.optionals withMkl [
+      mkl
+    ]
+    ++ lib.optionals withCUDA [
+      cudaPackages.cuda_cccl # <nv/target> required by the fp16 headers in cudart
+      cudaPackages.cuda_cudart
+      cudaPackages.libcublas
+      cudaPackages.libcurand
+    ]
+    ++ lib.optionals (withCUDA && withCuDNN) [
+      cudaPackages.cudnn
+    ]
+    ++ lib.optionals withOneDNN [
+      oneDNN
+    ]
+    ++ lib.optionals withOpenblas [
+      openblas
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      llvmPackages.openmp
+    ];
+
+  passthru.tests = {
+    inherit
+      libretranslate
+      wyoming-faster-whisper
+      ;
+  };
+
+  meta = with lib; {
+    description = "Fast inference engine for Transformer models";
+    mainProgram = "ct2-translator";
+    homepage = "https://github.com/OpenNMT/CTranslate2";
+    changelog = "https://github.com/OpenNMT/CTranslate2/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      hexa
+      misuzu
+    ];
+    broken = !(withCuDNN -> withCUDA);
+  };
+}
diff --git a/pkgs/development/libraries/ctranslate2/default.nix b/pkgs/development/libraries/ctranslate2/default.nix
deleted file mode 100644
index 8524bb3e16ce..000000000000
--- a/pkgs/development/libraries/ctranslate2/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  llvmPackages, # openmp
-  withMkl ? false,
-  mkl,
-  withCUDA ? false,
-  withCuDNN ? false,
-  cudaPackages,
-  # Enabling both withOneDNN and withOpenblas is broken
-  # https://github.com/OpenNMT/CTranslate2/issues/1294
-  withOneDNN ? false,
-  oneDNN,
-  withOpenblas ? true,
-  openblas,
-  withRuy ? true,
-
-  # passthru tests
-  libretranslate,
-  wyoming-faster-whisper,
-}:
-
-let
-  cmakeBool = b: if b then "ON" else "OFF";
-  stdenv' = if withCUDA then cudaPackages.backendStdenv else stdenv;
-in
-stdenv'.mkDerivation rec {
-  pname = "ctranslate2";
-  version = "4.6.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenNMT";
-    repo = "CTranslate2";
-    rev = "v${version}";
-    hash = "sha256-EM2kunqtxo0BTIzrEomfaRsdav7sx6QEOhjDtjjSoYY=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals withCUDA [
-    cudaPackages.cuda_nvcc
-  ];
-
-  cmakeFlags = [
-    # https://opennmt.net/CTranslate2/installation.html#build-options
-    # https://github.com/OpenNMT/CTranslate2/blob/54810350e662ebdb01ecbf8e4a746f02aeff1dd7/python/tools/prepare_build_environment_linux.sh#L53
-    # https://github.com/OpenNMT/CTranslate2/blob/59d223abcc7e636c1c2956e62482bc3299cc7766/python/tools/prepare_build_environment_macos.sh#L12
-    "-DOPENMP_RUNTIME=COMP"
-    "-DWITH_CUDA=${cmakeBool withCUDA}"
-    "-DWITH_CUDNN=${cmakeBool withCuDNN}"
-    "-DWITH_DNNL=${cmakeBool withOneDNN}"
-    "-DWITH_OPENBLAS=${cmakeBool withOpenblas}"
-    "-DWITH_RUY=${cmakeBool withRuy}"
-    "-DWITH_MKL=${cmakeBool withMkl}"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DWITH_ACCELERATE=ON";
-
-  buildInputs =
-    lib.optionals withMkl [
-      mkl
-    ]
-    ++ lib.optionals withCUDA [
-      cudaPackages.cuda_cccl # <nv/target> required by the fp16 headers in cudart
-      cudaPackages.cuda_cudart
-      cudaPackages.libcublas
-      cudaPackages.libcurand
-    ]
-    ++ lib.optionals (withCUDA && withCuDNN) [
-      cudaPackages.cudnn
-    ]
-    ++ lib.optionals withOneDNN [
-      oneDNN
-    ]
-    ++ lib.optionals withOpenblas [
-      openblas
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      llvmPackages.openmp
-    ];
-
-  passthru.tests = {
-    inherit
-      libretranslate
-      wyoming-faster-whisper
-      ;
-  };
-
-  meta = with lib; {
-    description = "Fast inference engine for Transformer models";
-    mainProgram = "ct2-translator";
-    homepage = "https://github.com/OpenNMT/CTranslate2";
-    changelog = "https://github.com/OpenNMT/CTranslate2/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      hexa
-      misuzu
-    ];
-    broken = !(withCuDNN -> withCUDA);
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e781d2021c05..d0559c581cee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7140,12 +7140,6 @@ with pkgs;
 
   inherit (cosmopolitan) cosmocc;
 
-  ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
-    withCUDA = pkgs.config.cudaSupport;
-    withCuDNN = withCUDA && (cudaPackages ? cudnn);
-    cudaPackages = pkgs.cudaPackages;
-  };
-
   ustream-ssl = callPackage ../development/libraries/ustream-ssl { ssl_implementation = openssl; };
 
   ustream-ssl-wolfssl = callPackage ../development/libraries/ustream-ssl {
