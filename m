From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xla: add tests.cuda.gpuCheck for GPU-test discovery
Date: Sat, 19 Sep 2026 14:04:41 +0000
Message-ID: <564935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564935
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

GPU-test discovery in CI matches on the `gpuCheck` name:

- The [NixOS-CUDA Hydra gpu-checks jobset](https://github.com/nixos-cuda/hydra-jobsets/blob/master/jobsets/cuda-tests.nix) walks all of nixpkgs and builds every `passthru.tests.<name>.gpuCheck` (and top-level `passthru.gpuCheck`) that does not require `rocm` — everything else is ignored.
- `writeGpuTestPython` likewise exposes its tests as `passthru.gpuCheck`, which is how e.g. `cuda-bindings`, `triton`, and `torch` get their GPU tests picked up.

XLA's GPU-host suites (`tests.cuda.pjrt`, `tests.cuda.nccl`, `tests.cuda.hlo`) follow the documented `cudaSupport` testing convention (placed under `tests.cuda` with `requiredSystemFeatures = [ "cuda" ]`, per the [CUDA section of the manual](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/cuda.section.md)) but are **not named `gpuCheck`**, so no auto-discovering CI ever executes them.

## What this does

- Adds `tests.cuda.gpuCheck`: a single derivation running all three GPU-host suites (PJRT plugin arithmetic + numerical negative, NCCL one-rank all-reduce, HLO Host/Interpreter comparison) with logs collected under its output directory. `requiredSystemFeatures = [ "cuda" ]`, so it schedules on GPU builders.
- Exposes the composite script as `testers.cuda.gpu` for direct runs.
- Keeps the individual `pjrt`/`nccl`/`hlo` tests unchanged for targeted runs and finer failure isolation — a `gpuCheck` failure still narrows quickly via the per-suite entries.
- Adds an `eval.nix` assertion for the new `requiredSystemFeatures` contract and documents the naming convention in the package-local tests README.

## Notes

- Complements nixos-cuda/hydra-jobsets#46, which adds `xla` as a CUDA channel blocker; with this change, `xla.tests.cuda.gpuCheck` is also the natural single entry for channel-blocking the GPU suites.
- Nothing downstream changes until the CUDA-enabled `xla` (NixOS/nixpkgs#560740) and this change propagate to the channels the NixOS-CUDA jobsets evaluate.

## Verification

- `nix-instantiate --eval --strict pkgs/by-name/xl/xla/tests/eval.nix --arg nixpkgs ./.` passes, including the new assertion
- The generated composite script passes shellcheck (as it must at build time via `writeShellApplication`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564935
base-commit: 9271266be65d98ab5291bc33ce61f46df4921338
