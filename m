From: "filipencopav" <filipencopav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onnxruntime: can't link "onnxruntime_providers_dnnl" from flake devShell
Date: Fri, 13 Feb 2026 17:14:54 +0000
Message-ID: <485984.c3898334344@nixpkgs.nixlore.dev>
In-Reply-To: <485984@nixpkgs.nixlore.dev>
References: <485984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485984#issuecomment-3898334344
X-GitHub-Login: filipencopav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright then. I'll just post the package.nix here in case somebody else might ever need it.

```nix
# oneDNN_3_0_1/package.nix
{
  cmake,
  fetchFromGitHub,
  lib,
  stdenv,
  llvmPackages,
}:

# This was originally called mkl-dnn, then it was renamed to dnnl, and it has
# just recently been renamed again to oneDNN. See here for details:
# https://github.com/oneapi-src/oneDNN#oneapi-deep-neural-network-library-onednn

stdenv.mkDerivation (finalAttrs: {
  pname = "oneDNN_3_0_1";
  version = "3.0.1";

  src = fetchFromGitHub {
    name = "onednn-src";
    owner = "uxlfoundation";
    repo = "onednn";
    tag = "v3.0.1";
    hash = "sha256-tAiE2Y9zrEQOlwyrK8Y2Kg+WRxSM1FgwgrHDlxbC2Ao=";
  };

  outputs = [
    "out"
    "dev"
    "doc"
  ];

  nativeBuildInputs = [ cmake ];

  cmakeFlags = [
    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];

  # Tests fail on some Hydra builders, because they do not support SSE4.2.
  doCheck = false;

  # Fixup bad cmake paths
  postInstall = ''
    substituteInPlace $out/lib/cmake/dnnl/dnnl-config.cmake \
      --replace "\''${PACKAGE_PREFIX_DIR}/" ""

    substituteInPlace $out/lib/cmake/dnnl/dnnl-targets.cmake \
      --replace "\''${_IMPORT_PREFIX}/" ""
  '';

  meta = {
    changelog = "https://github.com/oneapi-src/oneDNN/releases/tag/v${finalAttrs.version}";
    description = "oneAPI Deep Neural Network Library (oneDNN)";
    homepage = "https://01.org/oneDNN";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
  };
})
```

And the patch that I used for linking onnxruntime-providers-dnnl when building with dnnlSupport:
```patch
diff --git a/cmake/external/dnnl.cmake b/cmake/external/dnnl.cmake
index 9eb5fed7a1..4918faa5ef 100644
--- a/cmake/external/dnnl.cmake
+++ b/cmake/external/dnnl.cmake
@@ -12,7 +12,7 @@ else()
     set(DNNL_SHARED_LIB libdnnl.3.dylib)
   else()
     set(DNNL_SHARED_LIB libdnnl.so.3)
-  endif()  
+  endif()
 endif()
 
 if(onnxruntime_USE_DNNL AND onnxruntime_DNNL_GPU_RUNTIME STREQUAL "ocl" AND onnxruntime_DNNL_OPENCL_ROOT STREQUAL "")
@@ -36,32 +36,4 @@ elseif(onnxruntime_USE_DNNL AND onnxruntime_DNNL_AARCH64_RUNTIME STREQUAL "acl"
 endif()
 
 if (onnxruntime_USE_DNNL)
-  set(DNNL_SOURCE ${CMAKE_CURRENT_BINARY_DIR}/dnnl/src/dnnl/src)
-  set(DNNL_INSTALL ${CMAKE_CURRENT_BINARY_DIR}/dnnl/install)
-  set(DNNL_LIB_DIR ${DNNL_INSTALL}/${CMAKE_INSTALL_LIBDIR})
-  if(WIN32)
-    set(DNNL_DLL_PATH ${DNNL_INSTALL}/${CMAKE_INSTALL_BINDIR}/${DNNL_SHARED_LIB})
-  else()
-    set(DNNL_DLL_PATH ${DNNL_LIB_DIR}/${DNNL_SHARED_LIB})
-  endif()
-  set(DNNL_INCLUDE_DIR ${DNNL_INSTALL}/include)
-  set(DNNL_CMAKE_EXTRA_ARGS)
-  # set(DNNL_PATCH_COMMAND git apply ${CMAKE_SOURCE_DIR}/patches/mkldnn/constexpr.patch)
-  # discard prior changes due to patching in mkldnn source to unblock incremental builds.
-  # set(MKLDNN_PATCH_DISCARD_COMMAND cd ${DNNL_SOURCE} && git checkout -- .)
-  # if(NOT onnxruntime_BUILD_FOR_NATIVE_MACHINE)
-    # pre-v1.0
-    # list(APPEND DNNL_CMAKE_EXTRA_ARGS "-DARCH_OPT_FLAGS=")
-    # v1.0
-    # list(APPEND DNNL_CMAKE_EXTRA_ARGS "-DDNNL_ARCH_OPT_FLAGS=")
-  # endif()
-  ExternalProject_Add(project_dnnl
-    PREFIX dnnl
-    GIT_REPOSITORY ${DNNL_URL}
-    GIT_TAG ${DNNL_TAG}
-    # PATCH_COMMAND ${MKLDNN_PATCH_DISCARD_COMMAND} COMMAND ${DNNL_PATCH_COMMAND}
-    SOURCE_DIR ${DNNL_SOURCE}
-    CMAKE_ARGS -DDNNL_BUILD_TESTS=OFF -DDNNL_ENABLE_CONCURRENT_EXEC=ON -DDNNL_BUILD_EXAMPLES=OFF -DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE} -DCMAKE_INSTALL_PREFIX=${DNNL_INSTALL} ${DNNL_GPU_CMAKE_ARGS} ${DNNL_AARCH64_CMAKE_ARGS}
-  )
-  link_directories(${DNNL_LIB_DIR})
 endif()
diff --git a/cmake/onnxruntime_providers_dnnl.cmake b/cmake/onnxruntime_providers_dnnl.cmake
index 07926a34d5..8fee26d533 100644
--- a/cmake/onnxruntime_providers_dnnl.cmake
+++ b/cmake/onnxruntime_providers_dnnl.cmake
@@ -16,7 +16,7 @@
     target_compile_options(onnxruntime_providers_dnnl PRIVATE  "/analyze:stacksize 131072")
   endif()
 
-  add_dependencies(onnxruntime_providers_dnnl onnxruntime_providers_shared project_dnnl ${onnxruntime_EXTERNAL_DEPENDENCIES})
+  add_dependencies(onnxruntime_providers_dnnl onnxruntime_providers_shared ${onnxruntime_EXTERNAL_DEPENDENCIES})
   target_include_directories(onnxruntime_providers_dnnl PRIVATE ${ONNXRUNTIME_ROOT} ${DNNL_INCLUDE_DIR} ${DNNL_OCL_INCLUDE_DIR})
   # ${CMAKE_CURRENT_BINARY_DIR} is so that #include "onnxruntime_config.h" inside tensor_shape.h is found
   target_link_libraries(onnxruntime_providers_dnnl PRIVATE dnnl ${ONNXRUNTIME_PROVIDERS_SHARED} Boost::mp11 ${ABSEIL_LIBS} ${GSL_TARGET} safeint_interface Eigen3::Eigen)
@@ -52,4 +52,4 @@
   install(TARGETS onnxruntime_providers_dnnl
           ARCHIVE  DESTINATION ${CMAKE_INSTALL_LIBDIR}
           LIBRARY  DESTINATION ${CMAKE_INSTALL_LIBDIR}
-          RUNTIME  DESTINATION ${CMAKE_INSTALL_BINDIR})
\ No newline at end of file
+          RUNTIME  DESTINATION ${CMAKE_INSTALL_BINDIR})
```

And the patch to the onnxruntime package to add enabling dnnlSupport:
```patch
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 8671a61e2977..f3dbdfb18d31 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -25,12 +25,14 @@
   microsoft-gsl,
   darwinMinVersionHook,
   pythonSupport ? true,
+  dnnlSupport ? false,
   cudaSupport ? config.cudaSupport,
   ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
   rocmSupport ? config.rocmSupport,
   withFullProtobuf ? false,
   cudaPackages ? { },
   rocmPackages,
+  oneDNN_3_0_1,
 }@inputs:
 
 let
@@ -166,6 +168,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/462dfe0eb4b66948fe48de44545cc22bb64fdf9f/community/onnxruntime/0001-Remove-MATH_NO_EXCEPT-macro.patch";
       hash = "sha256-BdeGYevZExWWCuJ1lSw0Roy3h+9EbJgFF8qMwVxSn1A=";
     })
+  ]
+  ++ lib.optionals dnnlSupport [
+    # Skip fetching oneDNN from github, fetch with nix instead
+    ./dnnl-nogithub-fetch.patch
   ];
 
   nativeBuildInputs = [
@@ -184,6 +190,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       wheel
     ]
   )
+  ++ lib.optionals dnnlSupport [
+    oneDNN_3_0_1
+  ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
     removeReferencesTo
@@ -291,6 +300,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_BUILD_SHARED_LIB" true)
     (lib.cmakeBool "onnxruntime_BUILD_UNIT_TESTS" finalAttrs.doCheck)
     (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" withFullProtobuf)
+    (lib.cmakeBool "onnxruntime_USE_DNNL" dnnlSupport)
     (lib.cmakeBool "onnxruntime_USE_CUDA" cudaSupport)
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
     (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
@@ -344,6 +354,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   doCheck =
     !(
       cudaSupport
+      || dnnlSupport
       || rocmSupport
       || builtins.elem effectiveStdenv.buildPlatform.system [
         # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
```
