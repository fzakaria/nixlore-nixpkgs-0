From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Wed, 29 Oct 2025 11:37:11 +0000
Message-ID: <454872.c3461070816@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872#issuecomment-3461070816
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RC4 7ff587c0e424f3e383663d733016f019055f0916 build currently failing with
```
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
Executing pypaBuildPhase
[ 28%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/common.cpp.o
[ 28%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/cpu_ops.cpp.o
[ 57%] Building CUDA object CMakeFiles/bitsandbytes.dir/csrc/ops.cu.o
[ 57%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o
nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
In file included from /build/source/csrc/pythonInterface.cpp:8:
/build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
   14 | #include <cublasLt.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:107: CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/csrc/kernels.cuh:7,
                 from /build/source/csrc/ops.cu:10:
/build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
   14 | #include <cublasLt.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:122: CMakeFiles/bitsandbytes.dir/csrc/ops.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/bitsandbytes.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
error: builder for '/nix/store/zaknlynlhb6aswwh77110cm5fr6n4dp8-python3.13-bitsandbytes-0.48.1.drv' failed with exit code 2;
       last 25 log lines:
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > [ 28%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/common.cpp.o
       > [ 28%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/cpu_ops.cpp.o
       > [ 57%] Building CUDA object CMakeFiles/bitsandbytes.dir/csrc/ops.cu.o
       > [ 57%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
       > In file included from /build/source/csrc/pythonInterface.cpp:8:
       > /build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
       >    14 | #include <cublasLt.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:107: CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from /build/source/csrc/kernels.cuh:7,
       >                  from /build/source/csrc/ops.cu:10:
       > /build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
       >    14 | #include <cublasLt.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:122: CMakeFiles/bitsandbytes.dir/csrc/ops.cu.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/bitsandbytes.dir/all] Error 2
       > make: *** [Makefile:91: all] Error 2
       For full logs, run:
         nix log /nix/store/zaknlynlhb6aswwh77110cm5fr6n4dp8-python3.13-bitsandbytes-0.48.1.drv
error: 1 dependencies of derivation '/nix/store/6cj87a3g5vjnjwbkjmyvg830n0lylsfl-python3.13-vllm-0.11.1rc4.drv' failed to build
```
Same error as seen in https://hydra.nixos-cuda.org/build/2266/nixlog/92

Reported in https://github.com/NixOS/nixpkgs/issues/456713
