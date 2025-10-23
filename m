From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Thu, 23 Oct 2025 15:49:33 +0000
Message-ID: <454872.c3437762189@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872#issuecomment-3437762189
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: the CPU build, the SIGILL crash was caused by AVX-512 instructions in the compiled `_C.abi3.so` extension. The build system detects CPU features from `/proc/cpuinfo` at build time, so binaries built on AVX-512 machines (like my build server) crash on AVX2-only machines (like my antique laptop). Similar to the issue in https://github.com/vllm-project/vllm/issues/18660
```console
(gdb) frame 0
#0  0x00007f9521536a3b in c10::FunctionSchema c10::detail::infer_schema::createFunctionSchemaFromTraitsFlattenedReturns<c10::guts::function_traits<void (at::Tensor&, at::Tensor&, at::Tensor&, at::Tensor&, long, double, at::Tensor&, at::Tensor&, long, long, std::optional<at::Tensor> const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, at::Tensor&, at::Tensor&, long, long, long, long, long)> >() () from /nix/store/i4inkif2d4w8fsjzmypy8m8yxmga7r84-python3.13-vllm-0.11.1rc2/lib/python3.13/site-packages/vllm/_C.abi3.so
(gdb) x/i $pc
=> 0x7f9521536a3b <_ZN3c106detail12infer_schema46createFunctionSchemaFromTraitsFlattenedReturnsINS_4guts15function_traitsIFvRN2at6TensorES7_S7_S7_ldS7_S7_llRKSt8optionalIS6_ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_S7_lllllEEEEENS_14FunctionSchemaEv+107>:	vinserti64x4 $0x1,%ymm0,%zmm0,%zmm1
```
Started looking into solutions that provide AVX2 compatibility while preserving AVX-512 performance on capable machines. Upstream vLLM [doesn't support runtime dispatch](https://github.com/vllm-project/vllm/blob/v0.11.1rc2/cmake/cpu_extension.cmake#L102-L147), so this will require a Nix-specific approach (maybe similar to [OpenBLAS's `enableAVX512` parameter](https://github.com/NixOS/nixpkgs/blob/8ab784840bf6010ca82262e256e407164adc48b1/pkgs/development/libraries/science/math/openblas/default.nix#L28) or the Julia derivation's use of [multiple x86-64 levels for runtime dispatch](https://github.com/NixOS/nixpkgs/blob/8ab784840bf6010ca82262e256e407164adc48b1/pkgs/development/compilers/julia/generic.nix#L69-L71) that compiles multiple [microarchitecture variants](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/architectures.nix))...

Before realising it's not a regression from v0.11.0...v0.11.1rc2, just an accidental discovery. Smoke test passed on my build machine:
```console
INFO 10-23 16:12:28 [__init__.py:225] Automatically detected platform cpu.
INFO 10-23 16:12:28 [importing.py:44] Triton is installed but 0 active driver(s) found (expected 1). Disabling Triton to prevent runtime errors.
INFO 10-23 16:12:28 [importing.py:68] Triton not installed or not compatible; certain GPU-related functions will not be available.
0.11.1rc2+cpu
```
lol
