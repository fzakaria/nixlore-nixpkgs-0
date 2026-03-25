From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.9.0 -> 2.10.0
Date: Wed, 25 Mar 2026 03:09:24 +0000
Message-ID: <497675.c4122822886@nixpkgs.nixlore.dev>
In-Reply-To: <497675@nixpkgs.nixlore.dev>
References: <497675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497675#issuecomment-4122822886
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if PyTorch is ready for this version yet; on master I got:

```console
[7696/7708] Building CXX object caffe2/CMakeFiles/torch_cuda_linalg.dir/__/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp.o[K
FAILED: [code=1] caffe2/CMakeFiles/torch_cuda_linalg.dir/__/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp.o 
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ -DBUILD_LAZY_CUDA_LINALG -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_POSIX_FALLOCATE=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DMAGMA_V2 -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_CUDA -DUSE_DISTRIBUTED -DUSE_EXTERNAL_MZCRC -DUSE_RPC -DUSE_TENSORPIPE -D_FILE_OFFSET_BITS=64 -Dtorch_cuda_linalg_EXPORTS -I/build/pytorch/build/aten/src -I/build/pytorch/aten/src -I/build/pytorch/build -I/build/pytorch -I/build/pytorch/nlohmann -I/build/pytorch/moodycamel -I/build/pytorch/torch/csrc/api -I/build/pytorch/torch/csrc/api/include -I/build/pytorch/c10/.. -I/build/pytorch/c10/cuda/../.. -isystem /build/pytorch/build/third_party/gloo -isystem /build/pytorch/cmake/../third_party/gloo -isystem /build/pytorch/cmake/../third_party/tensorpipe/third_party/libuv/include -isystem /build/pytorch/third_party/protobuf/src -isystem /build/pytorch/third_party/XNNPACK/include -isystem /build/pytorch/third_party/ittapi/include -isystem /build/pytorch/cmake/../third_party/eigen -isystem /build/pytorch/third_party/ideep/mkl-dnn/include/oneapi/dnnl -isystem /build/pytorch/third_party/ideep/include -isystem /build/pytorch/INTERFACE -isystem /build/pytorch/third_party/nlohmann/include -isystem /build/pytorch/third_party/concurrentqueue -isystem /build/pytorch/third_party/flash-attention/csrc -isystem /build/pytorch/third_party/flash-attention/include -isystem /build/pytorch/third_party/cutlass/include -isystem /build/pytorch/third_party/flash-attention/csrc/flash_attn/src -fvisibility-inlines-hidden -DUSE_PTHREADPOOL -DNDEBUG -DUSE_KINETO -DLIBKINETO_NOCUPTI -DLIBKINETO_NOROCTRACER -DLIBKINETO_NOXPUPTI=ON -DUSE_FBGEMM -DUSE_PYTORCH_QNNPACK -DUSE_XNNPACK -DSYMBOLICATE_MOBILE_DEBUG_HANDLE -O2 -fPIC -DC10_NODEPRECATED -Wall -Wextra -Werror=return-type -Werror=non-virtual-dtor -Werror=range-loop-construct -Werror=bool-operation -Wnarrowing -Wno-missing-field-initializers -Wno-unknown-pragmas -Wno-unused-parameter -Wno-strict-overflow -Wno-strict-aliasing -Wno-stringop-overflow -Wsuggest-override -Wno-psabi -Wno-error=old-style-cast -faligned-new -Wno-maybe-uninitialized -fno-math-errno -fno-trapping-math -Werror=format -Wno-dangling-reference -Wno-error=dangling-reference -Wno-stringop-overflow -DHAVE_AVX512_CPU_DEFINITION -DHAVE_AVX2_CPU_DEFINITION -O3 -DNDEBUG -DNDEBUG -fPIC -fdiagnostics-color=always -DTORCH_USE_LIBUV -DCAFFE2_USE_GLOO -MD -MT caffe2/CMakeFiles/torch_cuda_linalg.dir/__/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp.o -MF caffe2/CMakeFiles/torch_cuda_linalg.dir/__/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp.o.d -o caffe2/CMakeFiles/torch_cuda_linalg.dir/__/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp.o -c /build/pytorch/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp
/build/pytorch/aten/src/ATen/native/cuda/linalg/BatchLinearAlgebra.cpp:60:2: error: #error "MAGMA release minor or micro version >= 10, please correct AT_MAGMA_VERSION"
   60 | #error "MAGMA release minor or micro version >= 10, please correct AT_MAGMA_VERSION"
      |  ^~~~~
```

Maybe it'll work with https://github.com/NixOS/nixpkgs/pull/502810?
