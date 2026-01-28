From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.torch: 2.9.1 -> 2.10.0
Date: Wed, 28 Jan 2026 22:13:22 +0000
Message-ID: <484881.patch.1ddf4d2e6544@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881/commits/1ddf4d2e654422490652925e406ef6ddb4432ea4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/source/default.nix   |   7 +-
 .../torch/source/pytorch-pr-108847.patch      |  31 -----
 .../python-modules/torch/source/src.nix       | 110 +++++++++---------
 3 files changed, 57 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index d78c4ddba654..3c93cd791ea2 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -280,7 +280,7 @@ in
 buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "torch";
   # Don't forget to update torch-bin to the same version.
-  version = "2.9.1";
+  version = "2.10.0";
   pyproject = true;
 
   outputs = [
@@ -309,11 +309,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     ./fix-cmake-cuda-toolkit.patch
     ./nvtx3-hpp-path-fix.patch
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # Propagate CUPTI to Kineto by overriding the search path with environment variables.
-    # https://github.com/pytorch/pytorch/pull/108847
-    ./pytorch-pr-108847.patch
-  ]
   ++ lib.optionals (lib.getName blas.provider == "mkl") [
     # The CMake install tries to add some hardcoded rpaths, incompatible
     # with the Nix store, which fails. Simply remove this step to get
diff --git a/pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch b/pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch
deleted file mode 100644
index 9511191ca926..000000000000
--- a/pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From bf4050edab9f294a8e0060c47f906cd7a80f25a2 Mon Sep 17 00:00:00 2001
-From: Samuel Ainsworth <skainsworth@gmail.com>
-Date: Sat, 9 Sep 2023 02:04:09 +0000
-Subject: [PATCH] Dependencies.cmake: support building against CUPTI outside of
- CUDA_SOURCE_DIR
-
-Limitation discovered in https://github.com/NixOS/nixpkgs/pull/249259.
----
- cmake/Dependencies.cmake | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/cmake/Dependencies.cmake b/cmake/Dependencies.cmake
-index 0602d534dc4c14..5f6a5f79f3e3dc 100644
---- a/cmake/Dependencies.cmake
-+++ b/cmake/Dependencies.cmake
-@@ -1879,6 +1879,7 @@ if(USE_KINETO)
-         ${CUDA_SOURCE_DIR}/extras/CUPTI/lib64
-         ${CUDA_SOURCE_DIR}/lib
-         ${CUDA_SOURCE_DIR}/lib64
-+        $ENV{CUPTI_LIBRARY_DIR}
-         NO_DEFAULT_PATH)
- 
-     find_path(CUPTI_INCLUDE_DIR cupti.h PATHS
-@@ -1886,6 +1887,7 @@ if(USE_KINETO)
-         ${CUDA_INCLUDE_DIRS}
-         ${CUDA_SOURCE_DIR}
-         ${CUDA_SOURCE_DIR}/include
-+        $ENV{CUPTI_INCLUDE_DIR}
-         NO_DEFAULT_PATH)
- 
-     if(CUPTI_LIBRARY_PATH AND CUPTI_INCLUDE_DIR)
diff --git a/pkgs/development/python-modules/torch/source/src.nix b/pkgs/development/python-modules/torch/source/src.nix
index 7c58cf8dd775..8f62bfc0d954 100644
--- a/pkgs/development/python-modules/torch/source/src.nix
+++ b/pkgs/development/python-modules/torch/source/src.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   runCommand,
 }:
-assert version == "2.9.1";
+assert version == "2.10.0";
 rec {
   src_aiter = fetchFromGitHub {
     owner = "ROCm";
@@ -42,6 +42,12 @@ rec {
     rev = "eefb26f82b233268fc98577d265352720d477ba4";
     hash = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
   };
+  src_civetweb_prometheus-cpp_dynolog = fetchFromGitHub {
+    owner = "civetweb";
+    repo = "civetweb";
+    rev = "d7ba35bbb649209c66e582d5a0244ba988a15159";
+    hash = "sha256-eXb5f2jhtfxDORG+JniSy17kzB7A4vM0UnUQAfKTquU=";
+  };
   src_clang-cindex-python3 = fetchFromGitHub {
     owner = "wjakob";
     repo = "clang-cindex-python3";
@@ -60,12 +66,6 @@ rec {
     rev = "cffe8fa2a442ac8e80dd236a1a5d24fe3d7e0cbf";
     hash = "sha256-KDmSs9NDFYbyE4wzBedVDBZGhI1BAoJHWOStFkuEk9U=";
   };
-  src_composable_kernel_fbgemm = fetchFromGitHub {
-    owner = "jwfromm";
-    repo = "composable_kernel";
-    rev = "b1281b8b08d973a7064f864f47eeb30f3e2596e9";
-    hash = "sha256-ZWfTZ9UxnIpkoRnTmB5e3H/LY5a2HixkCCIMcnpc+Gw=";
-  };
   src_composable_kernel_flash-attention = fetchFromGitHub {
     owner = "ROCm";
     repo = "composable_kernel";
@@ -87,8 +87,8 @@ rec {
   src_cpuinfo = fetchFromGitHub {
     owner = "pytorch";
     repo = "cpuinfo";
-    rev = "5e3d2445e6a84d9599bee2bf78edbb4d80865e1d";
-    hash = "sha256-muclbtayPbbxmjTBKJlvTk2Apsx8YwhTu76nKMlSnL0=";
+    rev = "f858c30bcb16f8effd5ff46996f0514539e17abc";
+    hash = "sha256-9eXqsdgGl4oZEC8uJgiyqrvD3HVyUuNcSkJ8VTmZBj8=";
   };
   src_cpuinfo_fbgemm = fetchFromGitHub {
     owner = "pytorch";
@@ -99,20 +99,20 @@ rec {
   src_cudnn-frontend = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
-    rev = "243c7ff63be1ce6dd5bf9047668b5d4de83f55f6";
-    hash = "sha256-yJgJ4ecN7Fv5VlGyGtzoktkkBUZvxe2kbrsmaiQQmVA=";
+    rev = "0258951d4d512f4714eb1574496f4d57669b1b93";
+    hash = "sha256-SxdxVpUNTfjptcBcezeu4VglWFSvLfAqL492ETJzdwU=";
   };
   src_cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
-    rev = "e51efbfe18fe4f4cbb66ab814c55bf4aa0185491";
-    hash = "sha256-ZY+6Tg/CC6fqvU764k6QNudYDpY+s8OQklG+1aXQuns=";
+    rev = "f88806b1e31dfa579842638740216dd41fc6c588";
+    hash = "sha256-2+jUA2M6MmUAAPUYNxdgI464Z48/cIgTi4fOBvf4RZA=";
   };
   src_cutlass_fbgemm = fetchFromGitHub {
     owner = "jwfromm";
     repo = "cutlass";
-    rev = "311f3c8e51dc0eb56310cfc6980bf63d0fbd7917";
-    hash = "sha256-JSr48FkrYE9mvm1+ikrqUxrYuV4Bok2EOdcyeTsMdiA=";
+    rev = "a54461186bc30c39bf89bc433f89198892ad9e5f";
+    hash = "sha256-me+IKK79OJz4tCioc1GxJxp620KFL4yYk5r85XHj3zQ=";
   };
   src_cutlass_flash-attention = fetchFromGitHub {
     owner = "NVIDIA";
@@ -129,14 +129,14 @@ rec {
   src_dynolog = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "dynolog";
-    rev = "7d04a0053a845370ae06ce317a22a48e9edcc74e";
-    hash = "sha256-Je6wAz+uJ/AiAnSZVQ4+pGajZ8DymS0qI9ekB8fGYOo=";
+    rev = "d2ffe0a4e3acace628db49974246b66fc3e85fb1";
+    hash = "sha256-AebAZeDE9mXvg1XsgDm/4DIAMDIkbd+HGgcTmxV+HX0=";
   };
   src_fbgemm = fetchFromGitHub {
     owner = "pytorch";
     repo = "fbgemm";
-    rev = "4b39c551efe15e6bbade20565b0ceb2d8ce3352d";
-    hash = "sha256-a7oNR2RMQWiaX9jLAy5Y4aniByqj7f9g65snOjPPwK0=";
+    rev = "a4a112c26ac01c78a86317cf54c69481478d95d2";
+    hash = "sha256-Iy06EIWQ0ThLfO1xmkn3xaO3qWPhhbthff3JxL6P748=";
   };
   src_fbjni = fetchFromGitHub {
     owner = "facebookincubator";
@@ -159,8 +159,8 @@ rec {
   src_fmt = fetchFromGitHub {
     owner = "fmtlib";
     repo = "fmt";
-    rev = "40626af88bd7df9a5fb80be7b25ac85b122d6c21";
-    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
+    rev = "407c905e45ad75fc29bf0f9bb7c5c2fd3475976f";
+    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
   };
   src_fmt_dynolog = fetchFromGitHub {
     owner = "fmtlib";
@@ -171,8 +171,8 @@ rec {
   src_fmt_kineto = fetchFromGitHub {
     owner = "fmtlib";
     repo = "fmt";
-    rev = "0041a40c1350ba702d475b9c4ad62da77caea164";
-    hash = "sha256-PtzSB2mekUT7bjhXC/+F5UpSUvcdIkXTWnIz+jkAUuU=";
+    rev = "40626af88bd7df9a5fb80be7b25ac85b122d6c21";
+    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
   };
   src_FP16 = fetchFromGitHub {
     owner = "Maratyszcza";
@@ -222,25 +222,13 @@ rec {
     rev = "52eb8108c5bdec04579160ae17225d66034bd723";
     hash = "sha256-HIHMxAUR4bjmFLoltJeIAVSulVQ6kVuIT2Ku+lwAx/4=";
   };
-  src_googletest_dynolog = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "58d77fa8070e8cec2dc1ed015d66b454c8d78850";
-    hash = "sha256-W+OxRTVtemt2esw4P7IyGWXOonUN5ZuscjvzqkYvZbM=";
-  };
-  src_googletest_kineto = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "7aca84427f224eeed3144123d5230d5871e93347";
-    hash = "sha256-ML144v86Kb9KSyxpqn8+XdKeU8r53PiMyh2ZzNYDyZU=";
-  };
   src_googletest_opentelemetry-cpp = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
     rev = "b796f7d44681514f58a683a3a71ff17c94edb0c1";
     hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
   };
-  src_googletest_prometheus-cpp = fetchFromGitHub {
+  src_googletest_prometheus-cpp_prometheus-cpp_dynolog = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
     rev = "e2239ee6043f73722e7aa812a459f54a28552929";
@@ -309,14 +297,14 @@ rec {
   src_kineto = fetchFromGitHub {
     owner = "pytorch";
     repo = "kineto";
-    rev = "5e7501833f1021ce6f618572d3baf657b6319658";
-    hash = "sha256-MQNGrWKU1l/lXo4G2hDFaQeNtyQj+pB5sTqm3piPYrY=";
+    rev = "31f85df8fbd89c188f14ef10f1ec65379786b943";
+    hash = "sha256-4H0T8le73QX17kThG9gJEIvCSbRg/WQOF2TDoaXstEQ=";
   };
   src_kleidiai = fetchFromGitHub {
     owner = "ARM-software";
     repo = "kleidiai";
-    rev = "cca02c2f69dd18e1f12647c1c0bdc8cf90e680c7";
-    hash = "sha256-+75YvMEJN57cz/jzbqC3E0O7BalfaIfzswRZdpOMx0Q=";
+    rev = "d7770c89632329a9914ef1a90289917597639cbe";
+    hash = "sha256-5/LkO8ihQCeA6nok68OrzurOcIgjFgXntO1C3By5HUw=";
   };
   src_libnop = fetchFromGitHub {
     owner = "google";
@@ -351,8 +339,8 @@ rec {
   src_NVTX = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "NVTX";
-    rev = "2942f167cc30c5e3a44a2aecd5b0d9c07ff61a07";
-    hash = "sha256-MXluy/I5+SaRx2aF64qF4XZ+u67ERAB9TftbOvYt4GE=";
+    rev = "3ebbc93ded7285963bff932c678fa367eb393ba6";
+    hash = "sha256-F1TD1lK0sE6UWMhelF1q147T5Jk3xFUHwsmKoE+WnXY=";
   };
   src_onnx = fetchFromGitHub {
     owner = "onnx";
@@ -402,6 +390,12 @@ rec {
     rev = "c9ffcdda9086ffd9e1283ea7a0276d831f3c8a8d";
     hash = "sha256-qx6oBxd0YrUyFq+7ArnKBqOwrl5X8RS9nErhRDUJ7+8=";
   };
+  src_prometheus-cpp_dynolog = fetchFromGitHub {
+    owner = "jupp0r";
+    repo = "prometheus-cpp";
+    rev = "b1234816facfdda29845c46696a02998a4af115a";
+    hash = "sha256-Dj+adszXnWHOcZJ/QTOX214N86pjy71tLuPU6bHcMPg=";
+  };
   src_protobuf = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf";
@@ -441,8 +435,8 @@ rec {
   src_pytorch = fetchFromGitHub {
     owner = "pytorch";
     repo = "pytorch";
-    rev = "v2.9.1";
-    hash = "sha256-9DJsjsxT+KLdSBnV08MXSVAhjg6kXkHdOAjRsq+ocd8=";
+    rev = "v2.10.0";
+    hash = "sha256-3c/1lrKgAVD9lCFGYv8tilg1cL7Z64lkfiOG6kIs/BY=";
   };
   src_sleef = fetchFromGitHub {
     owner = "shibatch";
@@ -453,8 +447,8 @@ rec {
   src_tensorpipe = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensorpipe";
-    rev = "af0118d13e52f5a08841464a768e01a0bf3e3075";
-    hash = "sha256-X2YfYfDKxG0i2K8Uf7gpSb+LU2y0d4VBZM3lTa/ff1w=";
+    rev = "2b4cd91092d335a697416b2a3cb398283246849d";
+    hash = "sha256-ZidonG6q621rbdRrlW6ad7WdH0os81GNBBuPE5kQEsU=";
   };
   src_vcpkg = fetchFromGitHub {
     owner = "Microsoft";
@@ -484,10 +478,10 @@ rec {
   src_benchmark_opentelemetry-cpp_recursive = src_benchmark_opentelemetry-cpp;
   src_benchmark_protobuf_recursive = src_benchmark_protobuf;
   src_civetweb_recursive = src_civetweb;
+  src_civetweb_prometheus-cpp_dynolog_recursive = src_civetweb_prometheus-cpp_dynolog;
   src_clang-cindex-python3_recursive = src_clang-cindex-python3;
   src_composable_kernel_recursive = src_composable_kernel;
   src_composable_kernel_aiter_recursive = src_composable_kernel_aiter;
-  src_composable_kernel_fbgemm_recursive = src_composable_kernel_fbgemm;
   src_composable_kernel_flash-attention_recursive = src_composable_kernel_flash-attention;
   src_cpp-httplib_recursive = src_cpp-httplib;
   src_cpr_recursive = src_cpr;
@@ -511,18 +505,20 @@ rec {
     chmod u+w $out/third_party/glog
     cp -r ${src_glog_recursive}/* $out/third_party/glog
     chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_dynolog_recursive}/* $out/third_party/googletest
+    cp -r ${src_googletest_recursive}/* $out/third_party/googletest
     chmod u+w $out/third_party/json
     cp -r ${src_json_dynolog_recursive}/* $out/third_party/json
     chmod u+w $out/third_party/pfs
     cp -r ${src_pfs_recursive}/* $out/third_party/pfs
+    chmod u+w $out/third_party/prometheus-cpp
+    cp -r ${src_prometheus-cpp_dynolog_recursive}/* $out/third_party/prometheus-cpp
   '';
   src_fbgemm_recursive = runCommand "fbgemm" { } ''
     cp -r ${src_fbgemm} $out
     chmod u+w $out/external/asmjit
     cp -r ${src_asmjit_recursive}/* $out/external/asmjit
     chmod u+w $out/external/composable_kernel
-    cp -r ${src_composable_kernel_fbgemm_recursive}/* $out/external/composable_kernel
+    cp -r ${src_composable_kernel_recursive}/* $out/external/composable_kernel
     chmod u+w $out/external/cpuinfo
     cp -r ${src_cpuinfo_fbgemm_recursive}/* $out/external/cpuinfo
     chmod u+w $out/external/cutlass
@@ -558,10 +554,9 @@ rec {
   src_glog_recursive = src_glog;
   src_gloo_recursive = src_gloo;
   src_googletest_recursive = src_googletest;
-  src_googletest_dynolog_recursive = src_googletest_dynolog;
-  src_googletest_kineto_recursive = src_googletest_kineto;
   src_googletest_opentelemetry-cpp_recursive = src_googletest_opentelemetry-cpp;
-  src_googletest_prometheus-cpp_recursive = src_googletest_prometheus-cpp;
+  src_googletest_prometheus-cpp_prometheus-cpp_dynolog_recursive =
+    src_googletest_prometheus-cpp_prometheus-cpp_dynolog;
   src_googletest_protobuf_recursive = src_googletest_protobuf;
   src_googletest_tensorpipe_recursive = src_googletest_tensorpipe;
   src_GSL_recursive = src_GSL;
@@ -583,7 +578,7 @@ rec {
     chmod u+w $out/libkineto/third_party/fmt
     cp -r ${src_fmt_kineto_recursive}/* $out/libkineto/third_party/fmt
     chmod u+w $out/libkineto/third_party/googletest
-    cp -r ${src_googletest_kineto_recursive}/* $out/libkineto/third_party/googletest
+    cp -r ${src_googletest_recursive}/* $out/libkineto/third_party/googletest
   '';
   src_kleidiai_recursive = src_kleidiai;
   src_libnop_recursive = src_libnop;
@@ -626,7 +621,14 @@ rec {
     chmod u+w $out/3rdparty/civetweb
     cp -r ${src_civetweb_recursive}/* $out/3rdparty/civetweb
     chmod u+w $out/3rdparty/googletest
-    cp -r ${src_googletest_prometheus-cpp_recursive}/* $out/3rdparty/googletest
+    cp -r ${src_googletest_prometheus-cpp_prometheus-cpp_dynolog_recursive}/* $out/3rdparty/googletest
+  '';
+  src_prometheus-cpp_dynolog_recursive = runCommand "prometheus-cpp_dynolog" { } ''
+    cp -r ${src_prometheus-cpp_dynolog} $out
+    chmod u+w $out/3rdparty/civetweb
+    cp -r ${src_civetweb_prometheus-cpp_dynolog_recursive}/* $out/3rdparty/civetweb
+    chmod u+w $out/3rdparty/googletest
+    cp -r ${src_googletest_prometheus-cpp_prometheus-cpp_dynolog_recursive}/* $out/3rdparty/googletest
   '';
   src_protobuf_recursive = runCommand "protobuf" { } ''
     cp -r ${src_protobuf} $out
