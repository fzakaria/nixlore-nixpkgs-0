From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyopenjtalk-plus: fails to build on aarch64-linux
Date: Sat, 05 Sep 2026 08:38:54 +0000
Message-ID: <560140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560140
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pyopenjtalk-plus` fails its `pytestCheckPhase` on `aarch64-linux` (package added in 947cde1993). There are 289 test errors, all occurring in `tests/test_tsqyomi_regression.py`:

```text
E   onnxruntime.capi.onnxruntime_pybind11_state.NotImplemented: [ONNXRuntimeError] : 9 : NOT_IMPLEMENTED : Failed to find kernel for com.microsoft.Gelu(1) (node:'Gelu' ep:'CPUExecutionProvider'). Op with name (Gelu) domain (com.microsoft) and type (Gelu) kernel is not supported in CPUExecutionProvider. Encountered following errors: (Kernel found kernel in the supported version range (node_version: 1). However the types are incompatible. This op has been implemented only for the following types (tensor(float),), but the node in the model has the following type (tensor(float16))
```

With summary `1390 passed, 16 skipped, 289 errors`

The package builds and tests fine on `x86_64-linux`.

### Steps to reproduce

On `aarch64-linux`:

```console
$ nix-build -A python314Packages.pyopenjtalk-plus
```

### Expected behaviour

The package builds on `aarch64-linux`, or explicitly manifests that it cannot work on `aarch64-linux`.

### Screenshots

_No response_

### Relevant log output

```console
E   onnxruntime.capi.onnxruntime_pybind11_state.NotImplemented: [ONNXRuntimeError] : 9 : NOT_IMPLEMENTED : Failed to find kernel for com.microsoft.Gelu(1) (node:'Gelu' ep:'CPUExecutionProvider'). Op with name (Gelu) domain (com.microsoft) and type (Gelu) kernel is not supported in CPUExecutionProvider. Encountered following errors: (Kernel found kernel in the supported version range (node_version: 1). However the types are incompatible. This op has been implemented only for the following types (tensor(float),), but the node in the model has the following type (tensor(float16))
```

### Additional context

The bundled tsqyomi model (`tsqyomi-models` v4, fetched via `fetchgit` LFS) is a float16 ONNX model using the `com.microsoft.Gelu` contrib op.

In `onnxruntime`, the `Gelu` kernel for `tensor(float16)` is only registered when MLAS fp16 support is compiled in (on x86_64 via F16C, which is why it works there). The `aarch64-linux` build of `onnxruntime` 1.27.1 registers `Gelu` only for `tensor(float)`, so inference with the fp16 model raises `NOT_IMPLEMENTED`.

Since kernel registration is compile-time, this is likely broken at runtime on real `aarch64` hardware as well.

### System metadata

I'm not using `aarch64-linux`. I discovered this through `nixpkgs-review-gha` in #556047. So I cannot provide any system info. But I think the failure is clear enough that doesn't need this.

### Notify maintainers

@jcaesar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560140
