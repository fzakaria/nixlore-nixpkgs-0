From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] koboldcpp: 1.119 -> 1.124 & refactor backend support
Date: Wed, 01 Jul 2026 09:26:29 +0000
Message-ID: <537338.patch.c8b35e357e41@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/c8b35e357e415c1ff35f0935a41e8fec8e4844ab
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest upstream release and make GPU backends opt-in
Keep the portable CPU build as the default and provide shared backend
selection and installation logic for the separate accelerator variants
---
 pkgs/by-name/ko/koboldcpp/package.nix | 165 ++++++++++++++++++--------
 1 file changed, 117 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 8c529cc81027..8d2ee3f9b878 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   python3Packages,
   tk,
+  autoAddDriverRunpath,
   addDriverRunpath,
 
   koboldLiteSupport ? true,
@@ -13,40 +14,96 @@
   cudaPackages ? { },
 
   cublasSupport ? config.cudaSupport,
-  # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
-  # For example if you're on an RTX 3060 that means you're using "Ampere" and you need to pass "sm_86"
-  cudaArches ? cudaPackages.flags.realArches or [ ],
 
-  clblastSupport ? stdenv.hostPlatform.isLinux,
-  clblast,
-  ocl-icd,
-
-  vulkanSupport ? true,
+  vulkanSupport ? false,
   vulkan-loader,
   shaderc,
-  metalSupport ? stdenv.hostPlatform.isDarwin,
+  metalSupport ? false,
   nix-update-script,
 }:
 
 let
-  makeBool = option: bool: (if bool then "${option}=1" else "");
+  version = "1.124";
 
-  libraryPathWrapperArgs = lib.optionalString config.cudaSupport ''
-    --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ addDriverRunpath.driverLink ]}"
-  '';
+  src = fetchFromGitHub {
+    owner = "LostRuins";
+    repo = "koboldcpp";
+    tag = "v${version}";
+    hash = "sha256-fkr+932D9nehpikiFi04lgiAqbyllnx0qKmieazzJHw=";
+  };
+
+  cudaMaxArch =
+    let
+      cudaMaxCapability = lib.removeSuffix "a" (
+        cudaPackages.flags.dropDots (lib.last cudaPackages.flags.cudaCapabilities)
+      );
+    in
+    "${cudaMaxCapability}0";
+
+  libraryPathWrapperArgs = lib.optionals (cublasSupport && stdenv.hostPlatform.isLinux) [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ addDriverRunpath.driverLink ])
+  ];
+
+  runtimePath = [ tk ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath runtimePath)
+  ]
+  ++ libraryPathWrapperArgs;
+
+  libraries = [
+    "koboldcpp_default"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isx86 || metalSupport) [
+    "koboldcpp_failsafe"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
+    "koboldcpp_noavx2"
+  ]
+  ++ lib.optionals cublasSupport [ "koboldcpp_cublas" ]
+  ++ lib.optionals vulkanSupport [ "koboldcpp_vulkan" ]
+  ++ lib.optionals (vulkanSupport && stdenv.hostPlatform.isx86) [
+    "koboldcpp_vulkan_failsafe"
+    "koboldcpp_vulkan_noavx2"
+  ];
 
   effectiveStdenv = if cublasSupport then cudaPackages.backendStdenv else stdenv;
+
+  metalFailsafe = stdenv.mkDerivation {
+    pname = "koboldcpp-macos-failsafe";
+    inherit src version;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    enableParallelBuilding = true;
+    makeFlags = [ "LLAMA_PORTABLE=1" ];
+    buildFlags = [ "koboldcpp_macos_failsafe" ];
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 koboldcpp_macos_failsafe.so \
+        "$out/lib/koboldcpp_failsafe.so"
+
+      runHook postInstall
+    '';
+  };
+
+  builtLibraries = if metalSupport then lib.remove "koboldcpp_failsafe" libraries else libraries;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.119";
+  inherit src version;
 
-  src = fetchFromGitHub {
-    owner = "LostRuins";
-    repo = "koboldcpp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WJVbzh4BGLiQdd/rzqSe2Q9PGqMpsqmQNQf33INJkd8=";
-  };
+  __structuredAttrs = true;
+  strictDeps = true;
 
   enableParallelBuilding = true;
 
@@ -54,16 +111,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     makeWrapper
     python3Packages.wrapPython
   ]
+  ++ lib.optionals cublasSupport [
+    autoAddDriverRunpath
+    cudaPackages.cuda_nvcc
+  ]
   ++ lib.optionals vulkanSupport [ shaderc ];
 
-  postPatch = ''
-    nixLog "patching $PWD/Makefile to remove explicit linking against CUDA driver"
-    substituteInPlace "$PWD/Makefile" \
-      --replace-fail \
-        'CUBLASLD_FLAGS = -lcuda ' \
-        'CUBLASLD_FLAGS = '
-  '';
-
   pythonInputs = builtins.attrValues { inherit (python3Packages) tkinter customtkinter packaging; };
 
   buildInputs = [
@@ -72,29 +125,36 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ finalAttrs.pythonInputs
   ++ lib.optionals cublasSupport [
     cudaPackages.libcublas
-    cudaPackages.cuda_nvcc
     cudaPackages.cuda_cudart
     cudaPackages.cccl
   ]
-  ++ lib.optionals clblastSupport [
-    clblast
-    ocl-icd
-  ]
   ++ lib.optionals vulkanSupport [
     vulkan-loader
   ];
 
   pythonPath = finalAttrs.pythonInputs;
 
+  env = lib.optionalAttrs vulkanSupport {
+    # The shader generator prefers bundled glslc-linux when this is set
+    LLAMA_USE_BUNDLED_GLSLC = "";
+  };
+
   makeFlags = [
-    (makeBool "LLAMA_CUBLAS" cublasSupport)
-    (makeBool "LLAMA_CLBLAST" clblastSupport)
-    (makeBool "LLAMA_VULKAN" vulkanSupport)
-    (makeBool "LLAMA_METAL" metalSupport)
+    "LLAMA_PORTABLE=1"
   ]
   ++ lib.optionals cublasSupport [
-    "CUDA_DOCKER_ARCH=${builtins.head cudaArches}"
-  ];
+    "LLAMA_CUBLAS=1"
+    "CUBLAS_FLAGS=-DGGML_USE_CUDA"
+    "CUBLASLD_FLAGS=-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs -lcuda -lcublas -lcudart -lcublasLt -lpthread -ldl -lrt"
+    "NVCCFLAGS=--forward-unknown-to-host-compiler -use_fast_math -extended-lambda -Wno-deprecated-gpu-targets -DKCPP_LIMIT_CUDA_MAX_ARCH=${cudaMaxArch} ${cudaPackages.flags.gencodeString}"
+  ]
+  ++ lib.optionals vulkanSupport [
+    "LLAMA_VULKAN=1"
+    "LLAMA_USE_BUNDLED_GLSLC="
+  ]
+  ++ lib.optionals metalSupport [ "LLAMA_METAL=1" ];
+
+  buildFlags = builtLibraries;
 
   installPhase = ''
     runHook preInstall
@@ -102,16 +162,18 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/bin"
 
     install -Dm755 koboldcpp.py "$out/bin/koboldcpp.unwrapped"
-    cp *.so "$out/bin"
-    cp embd_res/*.embd "$out/bin"
+    install -Dm644 kcpp_agent.py "$out/bin/kcpp_agent.py"
+    install -Dm755 ${lib.escapeShellArgs (map (library: "${library}.so") builtLibraries)} "$out/bin"
+    cp -r embd_res "$out/bin"
 
     ${lib.optionalString metalSupport ''
-      cp *.metal "$out/bin"
+      install -Dm755 ${metalFailsafe}/lib/koboldcpp_failsafe.so "$out/bin"
+      cp -r --no-preserve=mode kernels "$out/bin"
     ''}
 
     ${lib.optionalString (!koboldLiteSupport) ''
-      rm "$out/bin/kcpp_docs.embd"
-      rm "$out/bin/klite.embd"
+      rm "$out/bin/embd_res/kcpp_docs.embd"
+      rm "$out/bin/embd_res/klite.embd"
     ''}
 
     runHook postInstall
@@ -120,20 +182,27 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapPythonProgramsIn "$out/bin" "''${pythonPath[*]}"
     makeWrapper "$out/bin/koboldcpp.unwrapped" "$out/bin/koboldcpp" \
-      --prefix PATH : ${lib.makeBinPath [ tk ]} ${libraryPathWrapperArgs}
+      ${lib.escapeShellArgs makeWrapperArgs}
   '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/LostRuins/koboldcpp/releases/tag/v${finalAttrs.version}";
-    description = "Way to run various GGML and GGUF models";
+    description = "Easy-to-use AI text-generation software for GGML and GGUF models";
     homepage = "https://github.com/LostRuins/koboldcpp";
-    license = lib.licenses.agpl3Only;
+    license =
+      with lib.licenses;
+      [
+        agpl3Only
+      ]
+      ++ lib.optional cublasSupport nvidiaCudaRedist;
     mainProgram = "koboldcpp";
     maintainers = with lib.maintainers; [
       _4evy
     ];
-    platforms = lib.platforms.unix;
+    platforms = if metalSupport then lib.platforms.darwin else lib.platforms.unix;
+    badPlatforms = lib.optionals cublasSupport lib.platforms.darwin;
+    broken = metalSupport && !effectiveStdenv.hostPlatform.isDarwin;
   };
 })
