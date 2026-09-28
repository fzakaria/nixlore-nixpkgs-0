From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Mon, 28 Sep 2026 12:00:44 +0000
Message-ID: <562330.rc4121882845@nixpkgs.nixlore.dev>
In-Reply-To: <562330.patch.6e10cd8ad30e@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.patch.6e10cd8ad30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4121882845
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -1,5 +1,5 @@
>  {
> -  stdenv,
> +  gcc15Stdenv,

Disconnect a new `pkgsRocm.<>.torch` build failure introduced by the upgrade from gcc 15 -> 16. If I understand correctly it's safe to pin this way. Merging with this in helps get the `aotriton` and ~entire `rocmPackages` set into cache as one set.

If you know what this error means please suggest a fix (or a test to do). Failure seems legitimate, attempting to address by toggling warnings (adding `-Wno-template-body` still fails)

  Failure message
```
[1180/3312] Building CXX object third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofLogger.cpp.o
FAILED: [code=1] third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofLogger.cpp.o
/nix/store/k5j0rss7cd1sjzkirfcm440bhym5531k-gcc-wrapper-16.2.0/bin/g++ -DENABLE_IPC_FABRIC -DFMT_HEADER_ONLY=1 -DFMT_NO_UNIQUE_ADDRESS=[[no_unique_address]] -DHAS_ROCTRACER -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_POSIX_FALLOCATE=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DKINETO_NAMESPACE=libkineto -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DROCM_VERSION=70203 -DTORCH_HIP_VERSION=702 -DUSE_EXTERNAL_MZCRC -DUSE_LAYERNORM_FAST_RECIPROCAL -D_FILE_OFFSET_BITS=64 -D__HIP_PLATFORM_AMD__ -I/build/pytorch/third_party/kineto/libkineto/include -I/build/pytorch/third_party/kineto/libkineto/src -I/build/pytorch/third_party/kineto/libkineto/nix/store/8bv4nnxcd6hiclmcv9149926s7mmrar4-rocm-merged/include -I/build/pytorch/third_party/fmt/include -isystem /nix/store/msrjzjqf2r1w6q2xpqw8cz5qf1fwkxpg-miopen-7.2.3/include -isystem /build/pytorch/build/third_party/gloo -isystem /build/pytorch/cmake/../third_party/gloo -isystem /build/pytorch/cmake/../third_party/tensorpipe/third_party/libuv/include -isystem /build/pytorch/third_party/protobuf/src -isystem /build/pytorch/third_party/ittapi/include -isystem /build/pytorch/cmake/../third_party/eigen -isystem /nix/store/bjfkkj8s4zhwdkqggl8pp4p1jxy8fms8-rocrand-gfx900-7.2.3/include -isystem /nix/store/iiw2vimh0xgyicjiai3ak1y0zaz096nw-hiprand-7.2.3/include -isystem /nix/store/i29vsjhkqh02qim98xd5hj9yjf1kqvql-rocblas-gfx900-7.2.3/include -isystem /nix/store/dbigj4yy1r3m465sgv77kdhljqp3dr1p-hipblas-7.2.3/include -isystem /nix/store/75qjsi0li3mwfgclrmyb5zv3r5gr0pxa-hipfft-7.2.3/include -isystem /nix/store/sn58f2c2r3bhd2kh3l7g4mi55gxnq0w2-hipsparse-7.2.3/include -isystem /nix/store/z4prglvaxgc8z3gppnn6wirgcx8p4v7n-rocprim-7.2.3/include -isystem /nix/store/kkynp98rxgsx950krjmhb1gz0ljqr3w7-hipcub-7.2.3/include -isystem /nix/store/gwxpl6883d0mysfp7xn5cs9mdfqz39gz-rocthrust-7.2.3/include -isystem /nix/store/qqm6gpj74g1p71fqzdmbxqlxjzpi2xkc-hipsolver-7.2.3/include -isystem /nix/store/1iccgp66npmd1p6fcga8pn9pkqnn33n8-rocsolver-gfx900-7.2.3/include -isystem /nix/store/5xzxnhci4fjfks8jswnjf3y3bx0bdqy5-rccl-gfx900-7.2.3/include -isystem /build/pytorch/third_party/ideep/mkl-dnn/include/oneapi/dnnl -isystem /build/pytorch/third_party/ideep/include -isystem /build/pytorch/third_party/kineto/libkineto/third_party/dynolog -isystem /build/pytorch/third_party/kineto/libkineto/third_party/dynolog/dynolog/src/ipcfabric -isystem /nix/store/8bv4nnxcd6hiclmcv9149926s7mmrar4-rocm-merged/include/roctracer -fvisibility-inlines-hidden -DUSE_PTHREADPOOL -DNDEBUG -Wall -Wextra -pedantic -Werror -O3 -DNDEBUG -DNDEBUG -std=c++20 -fPIC -DTORCH_USE_LIBUV -DCAFFE2_USE_GLOO -MD -MT third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofLogger.cpp.o -MF third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofLogger.cpp.o.d -o third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofLogger.cpp.o -c /build/pytorch/third_party/kineto/libkineto/src/RocprofLogger.cpp
In file included from /nix/store/0c7lssb1xxckgkvyky44x113za08ajh9-gcc-16.2.0/include/c++/16.2.0/bits/chrono_io.h:40,
                 from /nix/store/0c7lssb1xxckgkvyky44x113za08ajh9-gcc-16.2.0/include/c++/16.2.0/chrono:3695,
                 from /build/pytorch/third_party/kineto/libkineto/src/RocprofLogger.cpp:20:
/nix/store/0c7lssb1xxckgkvyky44x113za08ajh9-gcc-16.2.0/include/c++/16.2.0/format:4550:30: error: expected an identifier for the attribute name [-Wtemplate-body]
 4550 |       [[__gnu__::__noinline__]]
      |                              ^
[1184/3312] Building CXX object third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofActivityApi.cpp.o
FAILED: [code=1] third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofActivityApi.cpp.o
/nix/store/k5j0rss7cd1sjzkirfcm440bhym5531k-gcc-wrapper-16.2.0/bin/g++ -DENABLE_IPC_FABRIC -DFMT_HEADER_ONLY=1 -DFMT_NO_UNIQUE_ADDRESS=[[no_unique_address]] -DHAS_ROCTRACER -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_POSIX_FALLOCATE=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DKINETO_NAMESPACE=libkineto -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DROCM_VERSION=70203 -DTORCH_HIP_VERSION=702 -DUSE_EXTERNAL_MZCRC -DUSE_LAYERNORM_FAST_RECIPROCAL -D_FILE_OFFSET_BITS=64 -D__HIP_PLATFORM_AMD__ -I/build/pytorch/third_party/kineto/libkineto/include -I/build/pytorch/third_party/kineto/libkineto/src -I/build/pytorch/third_party/kineto/libkineto/nix/store/8bv4nnxcd6hiclmcv9149926s7mmrar4-rocm-merged/include -I/build/pytorch/third_party/fmt/include -isystem /nix/store/msrjzjqf2r1w6q2xpqw8cz5qf1fwkxpg-miopen-7.2.3/include -isystem /build/pytorch/build/third_party/gloo -isystem /build/pytorch/cmake/../third_party/gloo -isystem /build/pytorch/cmake/../third_party/tensorpipe/third_party/libuv/include -isystem /build/pytorch/third_party/protobuf/src -isystem /build/pytorch/third_party/ittapi/include -isystem /build/pytorch/cmake/../third_party/eigen -isystem /nix/store/bjfkkj8s4zhwdkqggl8pp4p1jxy8fms8-rocrand-gfx900-7.2.3/include -isystem /nix/store/iiw2vimh0xgyicjiai3ak1y0zaz096nw-hiprand-7.2.3/include -isystem /nix/store/i29vsjhkqh02qim98xd5hj9yjf1kqvql-rocblas-gfx900-7.2.3/include -isystem /nix/store/dbigj4yy1r3m465sgv77kdhljqp3dr1p-hipblas-7.2.3/include -isystem /nix/store/75qjsi0li3mwfgclrmyb5zv3r5gr0pxa-hipfft-7.2.3/include -isystem /nix/store/sn58f2c2r3bhd2kh3l7g4mi55gxnq0w2-hipsparse-7.2.3/include -isystem /nix/store/z4prglvaxgc8z3gppnn6wirgcx8p4v7n-rocprim-7.2.3/include -isystem /nix/store/kkynp98rxgsx950krjmhb1gz0ljqr3w7-hipcub-7.2.3/include -isystem /nix/store/gwxpl6883d0mysfp7xn5cs9mdfqz39gz-rocthrust-7.2.3/include -isystem /nix/store/qqm6gpj74g1p71fqzdmbxqlxjzpi2xkc-hipsolver-7.2.3/include -isystem /nix/store/1iccgp66npmd1p6fcga8pn9pkqnn33n8-rocsolver-gfx900-7.2.3/include -isystem /nix/store/5xzxnhci4fjfks8jswnjf3y3bx0bdqy5-rccl-gfx900-7.2.3/include -isystem /build/pytorch/third_party/ideep/mkl-dnn/include/oneapi/dnnl -isystem /build/pytorch/third_party/ideep/include -isystem /build/pytorch/third_party/kineto/libkineto/third_party/dynolog -isystem /build/pytorch/third_party/kineto/libkineto/third_party/dynolog/dynolog/src/ipcfabric -isystem /nix/store/8bv4nnxcd6hiclmcv9149926s7mmrar4-rocm-merged/include/roctracer -fvisibility-inlines-hidden -DUSE_PTHREADPOOL -DNDEBUG -Wall -Wextra -pedantic -Werror -O3 -DNDEBUG -DNDEBUG -std=c++20 -fPIC -DTORCH_USE_LIBUV -DCAFFE2_USE_GLOO -MD -MT third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofActivityApi.cpp.o -MF third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofActivityApi.cpp.o.d -o third_party/kineto/libkineto/CMakeFiles/kineto_base.dir/src/RocprofActivityApi.cpp.o -c /build/pytorch/third_party/kineto/libkineto/src/RocprofActivityApi.cpp
In file included from /nix/store/0c7lssb1xxckgkvyky44x113za08ajh9-gcc-16.2.0/include/c++/16.2.0/bits/chrono_io.h:40,
                 from /nix/store/0c7lssb1xxckgkvyky44x113za08ajh9-gcc-16.2.0/include/c++/16.2.0/chrono:3695,
                 from /build/pytorch/third_party/kineto/libkineto/src/RocprofActivityApi.cpp:12:
/nix/store/0c7lssb1xxckgkvyky44x113za08ajh9-gcc-16.2.0/include/c++/16.2.0/format:4550:30: error: expected an identifier for the attribute name [-Wtemplate-body]
 4550 |       [[__gnu__::__noinline__]]
      |                              ^
[1211/3312] Building CXX object third_party/fbgemm/CMakeFiles/fbgemm_avx2.dir/src/FbgemmI8DepthwiseAvx2.cc.o
ninja: build stopped: subcommand failed.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel
```
