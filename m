From: "sehHeiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llama-cpp: CPU backend is built with SSE2 only (GGML_NATIVE=false leaves the ISA flags off)
Date: Tue, 13 Oct 2026 22:10:35 +0000
Message-ID: <573795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573795
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.llama-cpp` sets `(cmakeBool "GGML_NATIVE" false)` with the comment
"`-march=native` is non-deterministic; override with platform-specific flags if
needed". That override never happened, and since nixpkgs sets
`SOURCE_DATE_EPOCH`, ggml's `GGML_NATIVE_DEFAULT` resolves to `OFF` as well, so
`ggml/CMakeLists.txt` does

```cmake
if (GGML_NATIVE OR NOT GGML_NATIVE_DEFAULT)
    set(INS_ENB OFF)
```

and `GGML_SSE42`, `GGML_AVX`, `GGML_AVX2`, `GGML_FMA`, `GGML_F16C` and
`GGML_BMI2` all default to **OFF**.

Verified on the shipped artifact, not just on the configure flags
(`objdump -d lib/libggml-cpu.so.0.12.0`):

| | `llama-cpp-9190` (as shipped) | rebuilt with the ISA flags on |
| --- | ---: | ---: |
| instructions | 154,894 | 199,074 |
| `%ymm` operands | **0** | 15,632 |
| `vfmadd*` (FMA) | **0** | 1,160 |
| VEX-encoded (`v…`) | **0** | 45,693 |
| SSE4.2 markers (`pcmpistri`, `pcmpestri`, `pcmpgtq`) | **0** | 16 |

Zero `%ymm`, zero VEX and zero SSE4.2 markers: the artifact really is an SSE2
build. (Reproducer: a short `objdump -d | grep -c` loop over those mnemonics.)

Impact, measured as a clean A/B — same version (9190), same nixpkgs, same machine,
only the six ISA flags differ, identical command lines (Ryzen 7 5800X 8C/16T,
Qwen3.6-35B-A3B Q4_K_XL, 256 experts/top-8):

| Config | SSE2 build | ISA flags on | delta |
|---|---|---|---|
| MoE with GPU offload (`llama-server --cpu-moe -c 8192 -t 8`, 30-prompt protocol, warm mean) | 20.09 ± 0.36 t/s | **29.78 ± 0.29 t/s** | **+48.2 %** |
| CPU only, decode (`llama-bench -ngl 0 -n 64 -t 8`) | 10.32 ± 0.03 t/s | 12.25 ± 0.08 t/s | +18.7 % |
| CPU only, prefill (`llama-bench -ngl 0 -p 128`) | 46.83 ± 1.86 t/s | 46.96 ± 1.72 t/s | +0.3 % |

The first row is the configuration people actually run for MoE models on small
GPUs — `--cpu-moe` / `-ncmoe` keep the routed experts on the CPU, so that path is
on the critical path. The SSE2 build is instruction-throughput-limited there:
SMT siblings do not help (on the ISA-enabled build, decode is flat from 4 to 8
threads — 34.22 / 34.61 / 34.61 / 34.39 / 34.24 t/s — and drops to 27.15 t/s at
16), because siblings share the front-end, while doubling the SIMD width does.
Prefill is unaffected (+0.3 %), which is why the cost hides in interactive use.

**Why this cannot be flipped on unconditionally.** On x86, ggml builds a *single*
CPU variant per build — `GGML_CPU_ALL_VARIANTS` exists but only generates
ARM/s390x variants in the current tree, and it requires `GGML_BACKEND_DL`. So
enabling AVX2/FMA/BMI2/F16C in the default `x86_64-linux` build would make the
binary-cache artifact require x86-64-v3 (2013+) and break older machines.

Proposal: derive the flags from the platform, so the default is unchanged and
users who already opted into a higher baseline get the kernels.

```nix
  ++ optionals (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.gcc.arch != null) (
    let
      isV3 = stdenv.hostPlatform.gcc.arch == "x86-64-v3";
      isV2 = isV3 || stdenv.hostPlatform.gcc.arch == "x86-64-v2";
    in [
      (cmakeBool "GGML_SSE42" isV2)
      (cmakeBool "GGML_AVX" isV2)
      (cmakeBool "GGML_AVX2" isV3)
      (cmakeBool "GGML_FMA" isV3)
      (cmakeBool "GGML_F16C" isV3)
      (cmakeBool "GGML_BMI2" isV3)
    ]
  )
```

`stdenv.hostPlatform.gcc.arch` is empty on the default `x86_64-linux` platform
(checked with `nix eval --impure --expr '…stdenv.hostPlatform.gcc.arch'`), so
nothing changes unless the platform already asks for a higher baseline.

Alternatives if you prefer a different policy:

- an opt-in attribute, e.g. `llama-cpp.override { cpuOptimizations = true; }`;
- enable the flags unconditionally only when `cudaSupport = true` — that variant
  is unfree and never lands on cache.nixos.org (always a source build), so there
  is no cache-portability cost.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573795
