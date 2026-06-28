From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onnxruntime: CUDA execution provider fails to load
Date: Sun, 28 Jun 2026 03:04:00 +0000
Message-ID: <536183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536183
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

onnxruntime fails to load the CUDAExecutionProvider with an `libonnxruntime_providers_cuda.so: undefined symbol: nvrtcGetProgramLogSize` error.

I've bisected the issue to the bump of cuda-frontend here: https://github.com/NixOS/nixpkgs/pull/526689 .

It looks like in cudnn-frontend 1.19.0 introduces a new `include/cudnn_frontend/experimental/nvrtc_shim.h` that causes undefined nvrtc symbols like `nvrtcGetProgramLogSize` to be included in programs/libraries that include the CUDNN::cudnn_all cmake target. It's unclear to me whether cudnn-frontend is intended to handle the nvrtc dependency itself, or expects the consumer to link against it...  There is a NV_CUDNN_FRONTEND_USE_DYNAMIC_LOADING define, which if set, looks like it might resolve the issue, but it's unclear whether that is intended to be used by consumers or not.

### Steps to reproduce

Create example.nix:
```
let
  nixpkgs = builtins.getFlake("nixpkgs/nixos-unstable");
  pkgs = nixpkgs.legacyPackages.x86_64-linux.pkgsCuda;
in
  pkgs.python3.withPackages (p: with p; [ onnxruntime ])
```
Run as follows:
```
NIXPKGS_ALLOW_UNFREE=1 nix build -f example.nix --impure && ./result/bin/python3 -c "import onnxruntime; onnxruntime.InferenceSession('model.onnx', providers=[('CUDAExecutionProvider', {})])"
```
with `model.onnx` as any valid model, for example [this](https://github.com/microsoft/onnxruntime/blob/main/samples/nodejs/01_basic-usage/model.onnx) .

See error messages like the following:
```
2026-06-27 19:48:18.340348418 [E:onnxruntime:Default, provider_bridge_ort.cc:2369 TryGetProviderInfo_CUDA] /build/source/onnxruntime/core/session/provider_bridge_ort.cc:1962 onnxruntime::Provider& onnxruntime::ProviderLibrary::Get() [ONNXRuntimeError] : 1 : FAIL : Failed to load library /homecache/danielrf/src/onnxruntime/nix-test/result/lib/python3.13/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so with error: /homecache/danielrf/src/onnxruntime/nix-test/result/lib/python3.13/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so: undefined symbol: nvrtcGetProgramLogSize

2026-06-27 19:48:18.340393547 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1094 CreateExecutionProviderFactoryInstance] Failed to create CUDAExecutionProvider. Require cuDNN 9.* and CUDA 12.*. Please install all dependencies as mentioned in the GPU requirements page (https://onnxruntime.ai/docs/execution-providers/CUDA-ExecutionProvider.html#requirements), make sure they're in the PATH, and that your GPU is supported.
```

### Expected behaviour

It should not crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@NixOS/cuda-maintainers 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536183
