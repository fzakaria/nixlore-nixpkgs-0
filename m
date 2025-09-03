From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.torch on aarch64-linux
Date: Wed, 03 Sep 2025 10:17:51 +0000
Message-ID: <439795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439795
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
$ nix build 'nixpkgs#python3Packages.torch'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306623730

### Relevant log output
```console
FAILED: [code=1] caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp.o 
/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/g++ -DAT_BUILD_ARM_VEC256_WITH_SLEEF -DAT_PER_OPERATOR_HEADERS -DBUILD_ONEDNN_GRAPH -DCAFFE2_BUILD_MAIN_LIB -DCAFFE2_PERF_WITH_SVE=1 -DCPUINFO_SUPPORTED_PLATFORM=1 -DFMT_HEADER_ONLY=1 -DFXDIV_USE_INLINE_ASSEMBLY=0 -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DNNP_CONVOLUTION_ONLY=0 -DNNP_INFERENCE_ONLY=0 -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DUSE_C10D_GLOO -DUSE_DISTRIBUTED -DUSE_EXTERNAL_MZCRC -DUSE_RPC -DUSE_TENSORPIPE -DXNN_LOG_LEVEL=0 -D_FILE_OFFSET_BITS=64 -Dtorch_cpu_EXPORTS -I/build/pytorch/build/aten/src -I/build/pytorch/aten/src -I/build/pytorch/build -I/build/pytorch -I/build/pytorch/nlohmann -I/build/pytorch/moodycamel -I/build/pytorch/torch/csrc/api -I/build/pytorch/torch/csrc/api/include -I/build/pytorch/caffe2/aten/src/TH -I/build/pytorch/build/caffe2/aten/src/TH -I/build/pytorch/build/caffe2/aten/src -I/build/pytorch/build/caffe2/../aten/src -I/build/pytorch/torch/csrc -I/build/pytorch/torch/headeronly -I/build/pytorch/third_party/miniz-3.0.2 -I/build/pytorch/third_party/kineto/libkineto/include -I/build/pytorch/third_party/kineto/libkineto/src -I/build/pytorch/third_party/cpp-httplib -I/build/pytorch/aten/src/ATen/.. -I/build/pytorch/third_party/FXdiv/include -I/build/pytorch/c10/.. -I/build/pytorch/third_party/pthreadpool/include -I/build/pytorch/third_party/cpuinfo/include -I/build/pytorch/aten/src/ATen/native/quantized/cpu/qnnpack/include -I/build/pytorch/aten/src/ATen/native/quantized/cpu/qnnpack/src -I/build/pytorch/aten/src/ATen/native/quantized/cpu/qnnpack/deps/clog/include -I/build/pytorch/third_party/NNPACK/include -I/build/pytorch/third_party/FP16/include -I/build/pytorch/third_party/tensorpipe -I/build/pytorch/build/third_party/tensorpipe -I/build/pytorch/third_party/tensorpipe/third_party/libnop/include -I/build/pytorch/third_party/kleidiai -I/build/pytorch/third_party/fmt/include -I/build/pytorch/build/third_party/ideep/mkl-dnn/include -I/build/pytorch/third_party/ideep/mkl-dnn/src/../include -I/build/pytorch/third_party/onnx -I/build/pytorch/build/third_party/onnx -I/build/pytorch/third_party/flatbuffers/include -isystem /build/pytorch/build/third_party/gloo -isystem /build/pytorch/cmake/../third_party/gloo -isystem /build/pytorch/cmake/../third_party/tensorpipe/third_party/libuv/include -isystem /build/pytorch/third_party/protobuf/src -isystem /build/pytorch/third_party/XNNPACK/include -isystem /build/pytorch/cmake/../third_party/eigen -isystem /build/pytorch/third_party/ideep/mkl-dnn/include/oneapi/dnnl -isystem /build/pytorch/third_party/ideep/include -isystem /build/pytorch/INTERFACE -isystem /build/pytorch/third_party/nlohmann/include -isystem /build/pytorch/third_party/concurrentqueue -isystem /build/pytorch/build/include -fvisibility-inlines-hidden -DUSE_PTHREADPOOL -DNDEBUG -DUSE_KINETO -DLIBKINETO_NOCUPTI -DLIBKINETO_NOROCTRACER -DLIBKINETO_NOXPUPTI=ON -DUSE_PYTORCH_QNNPACK -DAT_BUILD_ARM_VEC256_WITH_SLEEF -DUSE_XNNPACK -DSYMBOLICATE_MOBILE_DEBUG_HANDLE -O2 -fPIC -DC10_NODEPRECATED -Wall -Wextra -Werror=return-type -Werror=non-virtual-dtor -Werror=range-loop-construct -Werror=bool-operation -Wnarrowing -Wno-missing-field-initializers -Wno-unknown-pragmas -Wno-unused-parameter -Wno-strict-overflow -Wno-strict-aliasing -Wno-stringop-overflow -Wsuggest-override -Wno-psabi -Wno-error=old-style-cast -faligned-new -Wno-maybe-uninitialized -fno-math-errno -fno-trapping-math -Werror=format -Wno-dangling-reference -Wno-error=dangling-reference -Wno-stringop-overflow -DHAVE_SVE_CPU_DEFINITION -DHAVE_SVE256_CPU_DEFINITION -DHAVE_ARM_BF16_CPU_DEFINITION -O3 -DNDEBUG -DNDEBUG -fPIC -fdiagnostics-color=always -DTORCH_USE_LIBUV -DCAFFE2_USE_GLOO -D__NEON__ -Wall -Wextra -Wdeprecated -Wunused -Wno-unused-parameter -Wno-missing-field-initializers -Wno-array-bounds -Wno-unknown-pragmas -Wno-strict-overflow -Wno-strict-aliasing -Wredundant-move -Wno-maybe-uninitialized -fvisibility=hidden -O2 -pthread -fopenmp -O3  -march=armv8-a+sve+bf16 -D__ARM_FEATURE_BF16 -DCPU_CAPABILITY_SVE -msve-vector-bits=256 -DCPU_CAPABILITY=SVE256 -DCPU_CAPABILITY_SVE256 -MD -MT caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp.o -MF caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp.o.d -o caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp.o -c /build/pytorch/build/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp
In file included from /build/pytorch/aten/src/ATen/TensorIterator.h:8,
                 from /build/pytorch/build/aten/src/ATen/UfuncCPUKernel_add.cpp:5,
                 from /build/pytorch/build/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp:1:
/build/pytorch/c10/util/FunctionRef.h: In static member function ‘static Ret c10::function_ref<Ret(Params ...)>::callback_fn(intptr_t, Params ...) [with Callable = at::native::SVE256::VectorizedLoop2d<at::native::{anonymous}::add_kernel(at::TensorIteratorBase&, const c10::Scalar&)::<lambda()>::<lambda()>::<lambda(scalar_t, scalar_t)>, at::native::{anonymous}::add_kernel(at::TensorIteratorBase&, const c10::Scalar&)::<lambda()>::<lambda()>::<lambda(at::vec::SVE256::Vectorized<c10::BFloat16>, at::vec::SVE256::Vectorized<c10::BFloat16>)> >; Ret = void; Params = {char**, const long int*, long int, long int}]’:
/build/pytorch/c10/util/FunctionRef.h:45:3: error: unrecognizable insn:
   45 |   }
      |   ^
(insn 830 829 831 78 (set (reg:VNx8BF 1345 [ _765 ])
        (unspec:VNx8BF [
                (reg:VNx8BF 1351)
                (reg:VNx8BF 1352)
            ] UNSPEC_IORF)) "/build/pytorch/aten/src/ATen/cpu/vec/sve/vec_bfloat16.h":228:31 discrim 1 -1
     (nil))
during RTL pass: vregs
/build/pytorch/c10/util/FunctionRef.h:45:3: internal compiler error: in extract_insn, at recog.cc:2812
0x1ed3ea7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, std::__va_list*, diagnostic_t)
        ???:0
0x1ed46ef internal_error(char const*, ...)
        ???:0
0x7886bb fancy_abort(char const*, int, char const*)
        ???:0
0x7863fb _fatal_insn(char const*, rtx_def const*, char const*, int, char const*)
        ???:0
0x78642f _fatal_insn_not_found(rtx_def const*, char const*, int, char const*)
        ???:0
0xf0b523 extract_insn(rtx_insn*)
        ???:0
0xc3588b (anonymous namespace)::pass_instantiate_virtual_regs::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
[2373/5663] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp.o.cpp.o
FAILED: [code=1] caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp.o 
/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/g++ -DAT_BUILD_ARM_VEC256_WITH_SLEEF -DAT_PER_OPERATOR_HEADERS -DBUILD_ONEDNN_GRAPH -DCAFFE2_BUILD_MAIN_LIB -DCAFFE2_PERF_WITH_SVE=1 -DCPUINFO_SUPPORTED_PLATFORM=1 -DFMT_HEADER_ONLY=1 -DFXDIV_USE_INLINE_ASSEMBLY=0 -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DNNP_CONVOLUTION_ONLY=0 -DNNP_INFERENCE_ONLY=0 -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DUSE_C10D_GLOO -DUSE_DISTRIBUTED -DUSE_EXTERNAL_MZCRC -DUSE_RPC -DUSE_TENSORPIPE -DXNN_LOG_LEVEL=0 -D_FILE_OFFSET_BITS=64 -Dtorch_cpu_EXPORTS -I/build/pytorch/build/aten/src -I/build/pytorch/aten/src -I/build/pytorch/build -I/build/pytorch -I/build/pytorch/nlohmann -I/build/pytorch/moodycamel -I/build/pytorch/torch/csrc/api -I/build/pytorch/torch/csrc/api/include -I/build/pytorch/caffe2/aten/src/TH -I/build/pytorch/build/caffe2/aten/src/TH -I/build/pytorch/build/caffe2/aten/src -I/build/pytorch/build/caffe2/../aten/src -I/build/pytorch/torch/csrc -I/build/pytorch/torch/headeronly -I/build/pytorch/third_party/miniz-3.0.2 -I/build/pytorch/third_party/kineto/libkineto/include -I/build/pytorch/third_party/kineto/libkineto/src -I/build/pytorch/third_party/cpp-httplib -I/build/pytorch/aten/src/ATen/.. -I/build/pytorch/third_party/FXdiv/include -I/build/pytorch/c10/.. -I/build/pytorch/third_party/pthreadpool/include -I/build/pytorch/third_party/cpuinfo/include -I/build/pytorch/aten/src/ATen/native/quantized/cpu/qnnpack/include -I/build/pytorch/aten/src/ATen/native/quantized/cpu/qnnpack/src -I/build/pytorch/aten/src/ATen/native/quantized/cpu/qnnpack/deps/clog/include -I/build/pytorch/third_party/NNPACK/include -I/build/pytorch/third_party/FP16/include -I/build/pytorch/third_party/tensorpipe -I/build/pytorch/build/third_party/tensorpipe -I/build/pytorch/third_party/tensorpipe/third_party/libnop/include -I/build/pytorch/third_party/kleidiai -I/build/pytorch/third_party/fmt/include -I/build/pytorch/build/third_party/ideep/mkl-dnn/include -I/build/pytorch/third_party/ideep/mkl-dnn/src/../include -I/build/pytorch/third_party/onnx -I/build/pytorch/build/third_party/onnx -I/build/pytorch/third_party/flatbuffers/include -isystem /build/pytorch/build/third_party/gloo -isystem /build/pytorch/cmake/../third_party/gloo -isystem /build/pytorch/cmake/../third_party/tensorpipe/third_party/libuv/include -isystem /build/pytorch/third_party/protobuf/src -isystem /build/pytorch/third_party/XNNPACK/include -isystem /build/pytorch/cmake/../third_party/eigen -isystem /build/pytorch/third_party/ideep/mkl-dnn/include/oneapi/dnnl -isystem /build/pytorch/third_party/ideep/include -isystem /build/pytorch/INTERFACE -isystem /build/pytorch/third_party/nlohmann/include -isystem /build/pytorch/third_party/concurrentqueue -isystem /build/pytorch/build/include -fvisibility-inlines-hidden -DUSE_PTHREADPOOL -DNDEBUG -DUSE_KINETO -DLIBKINETO_NOCUPTI -DLIBKINETO_NOROCTRACER -DLIBKINETO_NOXPUPTI=ON -DUSE_PYTORCH_QNNPACK -DAT_BUILD_ARM_VEC256_WITH_SLEEF -DUSE_XNNPACK -DSYMBOLICATE_MOBILE_DEBUG_HANDLE -O2 -fPIC -DC10_NODEPRECATED -Wall -Wextra -Werror=return-type -Werror=non-virtual-dtor -Werror=range-loop-construct -Werror=bool-operation -Wnarrowing -Wno-missing-field-initializers -Wno-unknown-pragmas -Wno-unused-parameter -Wno-strict-overflow -Wno-strict-aliasing -Wno-stringop-overflow -Wsuggest-override -Wno-psabi -Wno-error=old-style-cast -faligned-new -Wno-maybe-uninitialized -fno-math-errno -fno-trapping-math -Werror=format -Wno-dangling-reference -Wno-error=dangling-reference -Wno-stringop-overflow -DHAVE_SVE_CPU_DEFINITION -DHAVE_SVE256_CPU_DEFINITION -DHAVE_ARM_BF16_CPU_DEFINITION -O3 -DNDEBUG -DNDEBUG -fPIC -fdiagnostics-color=always -DTORCH_USE_LIBUV -DCAFFE2_USE_GLOO -D__NEON__ -Wall -Wextra -Wdeprecated -Wunused -Wno-unused-parameter -Wno-missing-field-initializers -Wno-array-bounds -Wno-unknown-pragmas -Wno-strict-overflow -Wno-strict-aliasing -Wredundant-move -Wno-maybe-uninitialized -fvisibility=hidden -O2 -pthread -fopenmp -O3  -march=armv8-a+sve+bf16 -D__ARM_FEATURE_BF16 -DCPU_CAPABILITY_SVE -msve-vector-bits=256 -DCPU_CAPABILITY=SVE256 -DCPU_CAPABILITY_SVE256 -MD -MT caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp.o -MF caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp.o.d -o caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp.o -c /build/pytorch/build/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp
In file included from /build/pytorch/aten/src/ATen/Parallel.h:153,
                 from /build/pytorch/aten/src/ATen/native/cpu/utils.h:3,
                 from /build/pytorch/aten/src/ATen/native/cpu/group_norm_kernel.cpp:12,
                 from /build/pytorch/build/aten/src/ATen/native/cpu/group_norm_kernel.cpp.SVE256.cpp:1:
/build/pytorch/aten/src/ATen/ParallelOpenMP.h: In function ‘_ZN2at8internal15invoke_parallelIZNS_12parallel_forIZNS_6native12_GLOBAL__N_122GroupNormInputBackwardIN3c108BFloat16ES7_fEEvllllPKT_SA_PKT0_SD_SD_PKT1_SG_PS8_EUlllE_EEvlllRS9_EUlllE_EEvlllSJ_._omp_fn.0’:
/build/pytorch/aten/src/ATen/ParallelOpenMP.h:25:9: error: unrecognizable insn:
   25 | #pragma omp parallel
      |         ^~~
(insn 257 256 258 30 (set (reg:VNx8BF 449 [ bf16_vec1_217 ])
        (unspec:VNx8BF [
                (reg:VNx8BF 455)
                (reg:VNx8BF 456)
            ] UNSPEC_IORF)) "/build/pytorch/aten/src/ATen/cpu/vec/sve/vec_bfloat16.h":228:31 discrim 1 -1
     (nil))
during RTL pass: vregs
/build/pytorch/aten/src/ATen/ParallelOpenMP.h:25:9: internal compiler error: in extract_insn, at recog.cc:2812
0x1ed3ea7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, std::__va_list*, diagnostic_t)
        ???:0
0x1ed46ef internal_error(char const*, ...)
        ???:0
0x7886bb fancy_abort(char const*, int, char const*)
        ???:0
0x7863fb _fatal_insn(char const*, rtx_def const*, char const*, int, char const*)
        ???:0
0x78642f _fatal_insn_not_found(rtx_def const*, char const*, int, char const*)
        ???:0
0xf0b523 extract_insn(rtx_insn*)
        ???:0
0xc3588b (anonymous namespace)::pass_instantiate_virtual_regs::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
[2384/5663] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/Operators_2.cpp.o/kernels/QuantizedOpKernels.cpp.SVE256.cpp.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel

Hydra 0.1.20250814.0d2a030 (using nix-2.29.2 and nix-eval-jobs-2.29.0).
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers

@GaetanLepage @teh @thoughtpolice @tscholak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439795
