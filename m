From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Mon, 21 Sep 2026 09:45:06 +0000
Message-ID: <478659.c5758498432@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-5758498432
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I realised I was building off of an older tip of nixpkgs but I've rebased to top of tree with the patch I posted earlier. This is all that's left causing problems afaict. The cmake build needs `LLVM_CMAKE_DIR` to point to the dir containing LLVMConfig.cmake so it can `find_package(LLVM)`. Should this not happen the build defaults back to a mock/testing setup leading to the warnings/errors shown below.

[kh916iklwy4hdsjawia3p91j836gx5vj-compiler-rt-x86_64-pc-windows-msvc-23.1.0.drv.log](https://github.com/user-attachments/files/32460130/kh916iklwy4hdsjawia3p91j836gx5vj-compiler-rt-x86_64-pc-windows-msvc-23.1.0.drv.log)

```
-- Could NOT find LLVM (missing: LLVM_DIR)
CMake Warning at cmake/Modules/CompilerRTUtils.cmake:327 (message):
  UNSUPPORTED COMPILER-RT CONFIGURATION DETECTED: LLVM cmake package not
  found.

  Reconfigure with -DLLVM_CMAKE_DIR=/path/to/llvm.
Call Stack (most recent call first):
  CMakeLists.txt:128 (load_llvm_config)

-- LLVM_MAIN_SRC_DIR: "/build/compiler-rt-src-23.1.0/llvm"
-- Attempting to mock the changes made by LLVMConfig.cmake
-- LLVM_CMAKE_DIR: "/build/compiler-rt-src-23.1.0/llvm/cmake/modules"
```
