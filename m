From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cuda_nvcc: fix host_defines.h `__noinline__` conflict under clang
Date: Wed, 11 Mar 2026 00:33:48 +0000
Message-ID: <498681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498681
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`host_defines.h` redefines `__noinline__` as `__attribute__((noinline))`. When clang compiles CUDA code against libstdc++ >=12, which uses `__attribute__((__noinline__))`, the macro causes the invalid expansion `__attribute__((__attribute__((noinline))))`. Clang natively understands `__noinline__` as an attribute, so the macro is unnecessary — this patch skips it when clang is the compiler.

This is relevant when using clang as the CUDA device compiler (e.g. XLA's hermetic build configuration). It may not affect the default nvcc-based compilation paths.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498681
base-commit: 4ee46f65286df51761a238bb0f024f8d696ac683
