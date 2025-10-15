From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.hipblaslt: massively reduce peak disk space usage
Date: Wed, 15 Oct 2025 18:16:45 +0000
Message-ID: <451188.c3407711119@nixpkgs.nixlore.dev>
In-Reply-To: <451188@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188#issuecomment-3407711119
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451188`
Commit: `bfd0d13dc984b8f6fcedccd2c26f1a2c7b5e3261`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)

  :white_check_mark: 19 packages built:

- llama-cpp-rocm
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipsolver
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocsolver
- zluda

---

Error logs: `x86_64-linux`

python312Packages.torchWithRocm
<pre>In file included from /build/pytorch/c10/core/TensorOptions.h:4:
In file included from /build/pytorch/c10/core/DefaultDtype.h:3:
In file included from /build/pytorch/c10/core/ScalarType.h:13:
In file included from /build/pytorch/c10/util/complex.h:9:
In file included from /nix/store/ivbqhyb8rrv1kxvh3shqsvphjl8y9y0h-rocthrust-6.4.3/include/thrust/complex.h:26:
In file included from /nix/store/ivbqhyb8rrv1kxvh3shqsvphjl8y9y0h-rocthrust-6.4.3/include/thrust/detail/type_traits.h:29:
In file included from /nix/store/zyzxcqvh5bnra2ya10xzc7bhwnl86s2f-rocprim-6.4.3/include/rocprim/type_traits.hpp:27:
In file included from /nix/store/zyzxcqvh5bnra2ya10xzc7bhwnl86s2f-rocprim-6.4.3/include/rocprim/type_traits_interface.hpp:24:
/nix/store/zyzxcqvh5bnra2ya10xzc7bhwnl86s2f-rocprim-6.4.3/include/rocprim/types.hpp:82:7: warning: macro &#x27;__AMDGCN_WAVEFRONT_SIZE&#x27; has been marked as deprecated: compile-time-constant access to the wavefront size will be removed in a future release [-Wdeprecated-pragma]
   82 | #elif ROCPRIM_WAVEFRONT_SIZE == 64
      |       ^
/nix/store/zyzxcqvh5bnra2ya10xzc7bhwnl86s2f-rocprim-6.4.3/include/rocprim/config.hpp:244:36: note: expanded from macro &#x27;ROCPRIM_WAVEFRONT_SIZE&#x27;
  244 |     #define ROCPRIM_WAVEFRONT_SIZE __AMDGCN_WAVEFRONT_SIZE
      |                                    ^
&lt;built-in&gt;:429:139: note: macro marked &#x27;deprecated&#x27; here
  429 | #pragma clang deprecated(__AMDGCN_WAVEFRONT_SIZE, &quot;compile-time-constant access to the wavefront size will be removed in a future release&quot;)
      |                                                                                                                                           ^
5 warnings generated when compiling for host.
Job completed: /build/pytorch/build/caffe2/CMakeFiles/torch_hip.dir/__/aten/src/ATen/native/hip/./torch_hip_generated_ReduceSumProdKernel.hip.o
[7124/7530] Building HIPCC object caffe2/CMakeFiles/torch_hip.dir/__/aten/src/ATen/native/hip/bgemm_kernels/torch_hip_generated_bgemm_kernel_bf16bf16bf16_256_16x256x64_16x16_1x4_8x16x1_8x16x1_1x16x1x16_4_Intrawave_v2.hip.o</pre>

---

I killed `python312Packages.torchWithRocm` because I didn't see much value building it and `python313Packages.torchWithRocm` and by this point I was tired of the review running :P
