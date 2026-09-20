From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Sun, 20 Sep 2026 20:15:07 +0000
Message-ID: <478659.c5752379536@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-5752379536
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now however this leads to another set of warnings and errors.

[wab5f99r8zn45ijq72py4dp55p8p90c6-compiler-rt-x86_64-pc-windows-msvc-21.1.7.drv.log](https://github.com/user-attachments/files/32443686/wab5f99r8zn45ijq72py4dp55p8p90c6-compiler-rt-x86_64-pc-windows-msvc-21.1.7.drv.log)

Most notably
```
CMake Warning at cmake/Modules/CompilerRTUtils.cmake:307 (message):
  LLVM source tree not found at "/build/compiler-rt-src-21.1.7/llvm".  You
  are not using the monorepo layout.  This configuration is DEPRECATED.
Call Stack (most recent call first):
  CMakeLists.txt:110 (load_llvm_config)

-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL) 
-- Could NOT find ZLIB (missing: ZLIB_LIBRARY ZLIB_INCLUDE_DIR) 
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR) 
CMake Warning at cmake/Modules/CompilerRTUtils.cmake:335 (message):
  LLVMTestingSupport not found in LLVM_AVAILABLE_LIBS
Call Stack (most recent call first):
  CMakeLists.txt:110 (load_llvm_config)


-- LLVM_MAIN_SRC_DIR: "/build/compiler-rt-src-21.1.7/llvm"
CMake Warning at cmake/Modules/CompilerRTUtils.cmake:348 (message):
  LLVM_MAIN_SRC_DIR (/build/compiler-rt-src-21.1.7/llvm) does not exist.  You
  can override the inferred path by adding
  `-DLLVM_MAIN_SRC_DIR=<path_to_llvm_src>` to your CMake invocation where
  `<path_to_llvm_src>` is the path to the `llvm` directory in the
  `llvm-project` repo.  This will be treated as error in the future.
Call Stack (most recent call first):
  CMakeLists.txt:110 (load_llvm_config)

-- Found Python3: /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 (found version "3.13.11") found components: Interpreter
-- cmake c compiler target: x86_64-pc-windows-msvc
clang: error: no such file or directory: '/clang:--target=x86_64-pc-windows-msvc'
clang: error: no such file or directory: '/clang:-print-target-triple'
clang: error: no input files
CMake Warning at cmake/Modules/CompilerRTUtils.cmake:401 (message):
  Failed to execute
  `/nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/bin/x86_64-pc-windows-msvc-clang
  /clang:--target=x86_64-pc-windows-msvc /clang:-print-target-triple` to
  normalize target triple.
Call Stack (most recent call first):
  CMakeLists.txt:147 (construct_compiler_rt_default_triple)
```
followed later by a bunch of what seem to be include/definition related errors as a result of these failures.
