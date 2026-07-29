From: "eoinmackall" <eoinmackall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama-cuda: build failure
Date: Wed, 29 Jul 2026 18:04:31 +0000
Message-ID: <547159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547159
X-GitHub-Login: eoinmackall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Rebuilding ollama with `services.ollama.package=pkgs.ollama-cuda;' resulted in a build error.


### Steps to reproduce

On NixOS unstable, using an RTX 5080, with the following in config:
```
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
  };
```
Running `sudo nixos-rebuild switch` resulted in `error: Cannot build '/nix/store/h3x0ddl2lmaxjvdvkzn03pm1500di4gs-ollama-0.32.3.drv'.
       Reason: builder failed with exit code 2.`

### Expected behaviour

My set-up had worked in previous builds, so I thought it would build without error.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/h3x0ddl2lmaxjvdvkzn03pm1500di4gs-ollama-0.32.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wpzpgf9dgldakyk54d0i44hmxhyzlkas-ollama-0.32.3
       Last 25 log lines:
       > -- Installing: /build/source/build/lib/ollama/libllama-common.so.0.0.0
       > -- Installing: /build/source/build/lib/ollama/libllama-common.so.0
       > -- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama-common.so.0.0.0" to "$ORIGIN"
       > -- Installing: /build/source/build/lib/ollama/libllama-common.so
       > -- Installing: /build/source/build/lib/ollama/libllama-server-impl.so
       > -- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama-server-impl.so" to "$ORIGIN"
       > -- Installing: /build/source/build/lib/ollama/libllama-quantize-impl.so
       > -- Set non-toolchain portion of runtime path of "/build/source/build/lib/ollama/libllama-quantize-impl.so" to "$ORIGIN"
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-alderlake.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-cannonlake.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-cascadelake.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-cooperlake.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-haswell.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-icelake.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-ivybridge.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-piledriver.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-sandybridge.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-sapphirerapids.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-skylakex.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-sse42.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-x64.so
       > -- Installing: /build/source/build/lib/ollama/libggml-cpu-zen4.so
       > [ 73%] Completed 'ollama-llama-server-local'
       > [ 73%] Built target ollama-llama-server-local
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/h3x0ddl2lmaxjvdvkzn03pm1500di4gs-ollama-0.32.3.drv
error: Cannot build '/nix/store/hhx9l286iv34109v1rzw14spid03rws8-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z217hlnznn4w462ar0283fxysl0fy3g2-system-path
error: Cannot build '/nix/store/cgda9hxn64yi7zz7z8l4xj2c8c6gflsn-unit-ollama.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/71x0k6xh0486288m9c3fkm2x04gha9l5-unit-ollama.service
error: Cannot build '/nix/store/0b8gnfdka9k0n1sf9hk404760gggw0pp-nixos-system-nixos-desktop-26.11.20260726.624af66.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5l91zs1d7ryb7rqs3wpqdgyyfhm9s1f5-nixos-system-nixos-desktop-26.11.20260726.624af66
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos-desktop".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I spent some amount of time with Claude Opus 5 trying to diagnose the issue. I'm not knowledgeable enough in this area to verify most of the claims.

Changing my config to
```
services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda.overrideAttrs (o: {
      preBuild = ''
        export CUDAToolkit_ROOT="$CUDA_PATH-12"
      '' + o.preBuild;
    });
  };
```
allowed me to complete the build, and seemed to resolve the issue.

If it helps, and I'm not sure if it will, here is the response to prompting `Can you briefly summarize the core issue?` at the end of the above resolution.

**Core issue.** `ollama-cuda` 0.32.3 on nixpkgs `26.11.20260726.624af66` fails at CMake configure time in the `ollama-llama-server-cuda_v12` sub-build: `CUDA Toolkit not found`. `FindCUDAToolkit` checks `CUDAToolkit_ROOT` first, then falls back to `CUDA_PATH`. Both are broken — the former arrives as five store paths concatenated with no separators, the latter points at a store path that doesn't exist because `package.nix:108` strips a `-12` suffix off a live store path. A contributing third factor: `preBuild` calls cmake by hand with `$cmakeFlags` (empty string) instead of `cmakeFlagsArray`, so the CUDA hook's `-DCUDAToolkit_ROOT=` flag is silently dropped.

**What's still unexplained.** Where the semicolons in `CUDAToolkit_ROOT` are lost. The hook requests `";"` explicitly and the helper implements it correctly, yet the value arrives fused. Your fix works by bypassing that variable, not repairing it. There's also an unexplained array-name mismatch in `setup-cuda-hook.sh` — the collector writes `cudaOutputToPath`, the consumer reads `cudaHostPathsSeen`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260726.624af66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Notify maintainers

@prusnak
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
GitHub: https://github.com/NixOS/nixpkgs/issues/547159
