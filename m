From: "ayamnova" <ayamnova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whisper-cpp: ROCm/HIP GPU never used at runtime
Date: Sat, 01 Aug 2026 20:11:52 +0000
Message-ID: <548188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548188
X-GitHub-Login: ayamnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Good afternoon team!

`whisper-cpp` built with `rocmSupport = true` silently falls back to CPU instead of using the AMD GPU. The binary links `libamdhip64.so`, `libhsa-runtime64.so`, etc., and `rocminfo` correctly enumerates the GPU, but `whisper-server` reports "no GPU found" and runs entirely on CPU.

The root cause is that the package enables ROCm using the **deprecated** cmake flag `GGML_HIPBLAS`. Recent ggml (bundled in current whisper.cpp) renamed this option to `GGML_HIP`. The old name is silently ignored, so the HIP ggml backend module (`libggml-hip.so`) is never built. Because the package sets `GGML_BACKEND_DL = true` (backends are loaded as separate `.so` modules at runtime), the missing module means ggml only finds the CPU backends → "no GPU found".

In `pkgs/by-name/wh/whisper-cpp/package.nix`:

```nix
(cmakeBool "GGML_HIPBLAS" rocmSupport)
```

Compare with `pkgs/by-name/ll/llama-cpp/package.nix`, which uses the same dynamic-backend approach (`GGML_BACKEND_DL = true`, `GGML_CPU_ALL_VARIANTS = true`) but the **correct** flag:

```nix
(cmakeBool "GGML_HIP" rocmSupport)
```

`llama-cpp`'s output `lib/` therefore contains `libggml-hip.so` (and `.so.0`, `.so.0.*`) and offloads to the GPU correctly. `whisper-cpp`'s output `lib/` contains `libggml-base.so`, many `libggml-cpu-*.so`, and `libggml.so`, but **no `libggml-hip.so`**. The cmake flag name is the only material difference.

Thank you for your consideration!

> Assisted-by: Claude Code using Opus 4.8

### Steps to reproduce

1. Build whisper-cpp with ROCm:
   ```nix
   whisper-cpp.override { rocmSupport = true; }
   ```
2. Confirm the GPU is otherwise visible: `rocminfo` enumerates the AMD GPU (e.g. gfx1151).
3. Run `whisper-server` (or `whisper-cli`) against a model and observe the logs.
4. Inspect the package output: `ls $out/lib/*.so | grep hip` returns nothing — `libggml-hip.so` is absent.

### Expected behaviour

whisper-cpp built with `rocmSupport = true` builds `libggml-hip.so` and uses the AMD GPU at runtime.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

## Proposed fix

Change the cmake flag in `whisper-cpp`'s `cmakeFlags` from the deprecated `GGML_HIPBLAS` to `GGML_HIP`:

```diff
-    (cmakeBool "GGML_HIPBLAS" rocmSupport)
+    (cmakeBool "GGML_HIP" rocmSupport)
```

Confirmed working locally via override:

```nix
(whisper-cpp.override { rocmSupport = true; }).overrideAttrs (old: {
  cmakeFlags = old.cmakeFlags ++ [ (lib.cmakeBool "GGML_HIP" true) ];
})
```

With this, `libggml-hip.so` is built and the GPU is used. Runtime log after the fix:

```
ggml_cuda_init: found 1 ROCm devices (Total VRAM: 64045 MiB):
  Device 0: Radeon 8060S Graphics, gfx1151 (0x1151), VMM: no, Wave Size: 32
load_backend: loaded ROCm backend from .../lib/libggml-hip.so
whisper_backend_init_gpu: using ROCm0 backend
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@hughobrien 
@aviallon 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548188
