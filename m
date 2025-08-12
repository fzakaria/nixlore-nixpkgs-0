From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 04:02:21 +0000
Message-ID: <427944.c3177617130@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3177617130
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah! [Trying out gfx9-generic](https://github.com/NixOS/nixpkgs/pull/427944/files#diff-27b84dc09b481d8d741a78889e4bd965217b0f6bdef0da5420c8a196903666c4R199) to save how many separate kernels are needed and it'd be great to confirm it works correctly on 906

I am not finding any great documentation on how the ROCm subsystem works in NixOS - do you have a minimum sample configuration for this build target assuming I just swap my system's nixpkgs flake input to your branch?

Is the easiest way to just use an overlay and override `clr` with `[ "gfx9-generic" ]` as the `localGpuTargets`?

Using an extremely simple overlay as follows produces an error during build time:
```
  nixpkgs.overlays = [
    (final: prev: {
      rocmPackages = prev.rocmPackages.overrideScope (
        rocmFinal: rocmPrev: {
          clr = rocmPrev.clr.override {
            localGpuTargets = [ "${targetGfx}" ];
          };
        }
      );
    })
  ];
```
When `targetGfx` is `gfx906` I see:
```
composable_kernel-gfx906-gemm_universal> CMake Error at library/src/tensor_operation_instance/gpu/CMakeLists.txt:159 (set_source_files_properties):
composable_kernel-gfx906-gemm_universal>   set_source_files_properties called with incorrect number of arguments.
composable_kernel-gfx906-gemm_universal> Call Stack (most recent call first):
composable_kernel-gfx906-gemm_universal>   library/src/tensor_operation_instance/gpu/quantization/CMakeLists.txt:23 (add_instance_library)
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> CMake Error at library/src/tensor_operation_instance/gpu/CMakeLists.txt:159 (set_source_files_properties):
composable_kernel-gfx906-gemm_universal>   set_source_files_properties called with incorrect number of arguments.
composable_kernel-gfx906-gemm_universal> Call Stack (most recent call first):
composable_kernel-gfx906-gemm_universal>   library/src/tensor_operation_instance/gpu/quantization/CMakeLists.txt:23 (add_instance_library)
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> CMake Error at library/src/tensor_operation_instance/gpu/CMakeLists.txt:159 (set_source_files_properties):
composable_kernel-gfx906-gemm_universal>   set_source_files_properties called with incorrect number of arguments.
composable_kernel-gfx906-gemm_universal> Call Stack (most recent call first):
composable_kernel-gfx906-gemm_universal>   library/src/tensor_operation_instance/gpu/quantization/CMakeLists.txt:23 (add_instance_library)
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> CMake Error at library/src/tensor_operation_instance/gpu/CMakeLists.txt:159 (set_source_files_properties):
composable_kernel-gfx906-gemm_universal>   set_source_files_properties called with incorrect number of arguments.
composable_kernel-gfx906-gemm_universal> Call Stack (most recent call first):
composable_kernel-gfx906-gemm_universal>   library/src/tensor_operation_instance/gpu/quantization/CMakeLists.txt:23 (add_instance_library)
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> CMake Error at library/src/tensor_operation_instance/gpu/CMakeLists.txt:159 (set_source_files_properties):
composable_kernel-gfx906-gemm_universal>   set_source_files_properties called with incorrect number of arguments.
composable_kernel-gfx906-gemm_universal> Call Stack (most recent call first):
composable_kernel-gfx906-gemm_universal>   library/src/tensor_operation_instance/gpu/quantization/CMakeLists.txt:23 (add_instance_library)
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> CMake Error at library/src/tensor_operation_instance/gpu/CMakeLists.txt:159 (set_source_files_properties):
composable_kernel-gfx906-gemm_universal>   set_source_files_properties called with incorrect number of arguments.
composable_kernel-gfx906-gemm_universal> Call Stack (most recent call first):
composable_kernel-gfx906-gemm_universal>   library/src/tensor_operation_instance/gpu/quantization/CMakeLists.txt:23 (add_instance_library)
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> 
composable_kernel-gfx906-gemm_universal> add_instance_library device_quantization_instance
composable_kernel-gfx906-gemm_universal> add_instance_directory /build/source/library/src/tensor_operation_instance/gpu/quantization
composable_kernel-gfx906-gemm_universal> adding instance device_reduce_instance
composable_kernel-gfx906-gemm_universal> add_instance_library device_reduce_instance
composable_kernel-gfx906-gemm_universal> add_instance_directory /build/source/library/src/tensor_operation_instance/gpu/reduce
composable_kernel-gfx906-gemm_universal> adding instance device_softmax_instance
composable_kernel-gfx906-gemm_universal> add_instance_library device_softmax_instance
composable_kernel-gfx906-gemm_universal> add_instance_directory /build/source/library/src/tensor_operation_instance/gpu/softmax
composable_kernel-gfx906-gemm_universal> instance should be built for all types!
composable_kernel-gfx906-gemm_universal> adding instance device_transpose_instance
composable_kernel-gfx906-gemm_universal> add_instance_library device_transpose_instance
composable_kernel-gfx906-gemm_universal> add_instance_directory /build/source/library/src/tensor_operation_instance/gpu/transpose
composable_kernel-gfx906-gemm_universal> -- Configuring incomplete, errors occurred!
```
And when `targetGfx` is `gfx9-generic` I see:
```
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal/device_gemm_xdl_universal_f16_f16_f16/device_gemm_xdl_universal_f16_f16_f16_mk_kn_mn.hpp:7:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/tensor_operation/gpu/device/impl/device_gemm_xdl_cshuffle_v3.hpp:9:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/utility/common_header.hpp:39:
composable_kernel-gfx9-generic-gemm_universal> /build/source/include/ck/utility/amd_buffer_addressing.hpp:32:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-gfx9-generic-gemm_universal>    32 |     wave_buffer_resource.config(Number<3>{}) = CK_BUFFER_RESOURCE_3RD_DWORD;
composable_kernel-gfx9-generic-gemm_universal>       |                                                ^
composable_kernel-gfx9-generic-gemm_universal> /build/source/include/ck/utility/amd_buffer_addressing.hpp:47:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-gfx9-generic-gemm_universal>    47 |     wave_buffer_resource.config(Number<3>{}) = CK_BUFFER_RESOURCE_3RD_DWORD;
composable_kernel-gfx9-generic-gemm_universal>       |                                                ^
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal_batched/device_batched_gemm_xdl_universal_bf16_bf16_bf16/device_batched_gemm_xdl_universal_bf16_bf16_bf16_mk_nk_mn_comp_default_instance.cpp:4:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal_batched/device_batched_gemm_xdl_universal_bf16_bf16_bf16/device_batched_gemm_xdl_universal_bf16_bf16_bf16_mk_nk_mn.hpp:7:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/tensor_operation/gpu/device/impl/device_batched_gemm_multiple_d_xdl_cshuffle_v3.hpp:9:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/utility/common_header.hpp:39:
composable_kernel-gfx9-generic-gemm_universal> /build/source/include/ck/utility/amd_buffer_addressing.hpp:32:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-gfx9-generic-gemm_universal>    32 |     wave_buffer_resource.config(Number<3>{}) = CK_BUFFER_RESOURCE_3RD_DWORD;
composable_kernel-gfx9-generic-gemm_universal>       |                                                ^
composable_kernel-gfx9-generic-gemm_universal> /build/source/include/ck/utility/amd_buffer_addressing.hpp:47:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-gfx9-generic-gemm_universal>    47 |     wave_buffer_resource.config(Number<3>{}) = CK_BUFFER_RESOURCE_3RD_DWORD;
composable_kernel-gfx9-generic-gemm_universal>       |                                                ^
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal/device_gemm_xdl_universal_f16_f16_f16/device_gemm_xdl_universal_f16_f16_f16_mk_kn_mn_comp_default_instance.cpp:4:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal/device_gemm_xdl_universal_f16_f16_f16/device_gemm_xdl_universal_f16_f16_f16_mk_kn_mn.hpp:7:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/tensor_operation/gpu/device/impl/device_gemm_xdl_cshuffle_v3.hpp:9:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/utility/common_header.hpp:39:
composable_kernel-gfx9-generic-gemm_universal> /build/source/include/ck/utility/amd_buffer_addressing.hpp:32:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-gfx9-generic-gemm_universal>    32 |     wave_buffer_resource.config(Number<3>{}) = CK_BUFFER_RESOURCE_3RD_DWORD;
composable_kernel-gfx9-generic-gemm_universal>       |                                                ^
composable_kernel-gfx9-generic-gemm_universal> /build/source/include/ck/utility/amd_buffer_addressing.hpp:47:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-gfx9-generic-gemm_universal>    47 |     wave_buffer_resource.config(Number<3>{}) = CK_BUFFER_RESOURCE_3RD_DWORD;
composable_kernel-gfx9-generic-gemm_universal>       |                                                ^
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal/device_gemm_xdl_universal_f16_f16_f16/device_gemm_xdl_universal_f16_f16_f16_mk_kn_mn_comp_mnpadding_instance.cpp:4:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/library/src/tensor_operation_instance/gpu/gemm_universal/device_gemm_xdl_universal_f16_f16_f16/device_gemm_xdl_universal_f16_f16_f16_mk_kn_mn.hpp:7:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/tensor_operation/gpu/device/impl/device_gemm_xdl_cshuffle_v3.hpp:9:
composable_kernel-gfx9-generic-gemm_universal> In file included from /build/source/include/ck/utility/common_header.hpp:39:
```
