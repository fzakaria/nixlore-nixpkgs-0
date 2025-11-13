From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Thu, 13 Nov 2025 18:53:55 +0000
Message-ID: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11) (`c5ae371f1a6a7fd27823bc500d9390b38c05fa55`)

### Describe the bug

using `pythonPackages.torch`, cudnn can't load libnvrtc. this is supposed to work via this injected runpath https://github.com/NixOS/nixpkgs/blob/9da7f1cf7f8a6e2a7cb3001b048546c92a8258b4/pkgs/development/python-modules/torch/source/default.nix#L726

but this doesn't work with the source torch package. this *does* work perfectly with `torch-bin`.
this is related to https://github.com/NixOS/nixpkgs/issues/296179

### Steps to reproduce
On a machine with an H100 (or similar GPU),
in a `nix-shell --arg config '{ cudaSupport = true; allowUnfree = true; }' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c5ae371f1a6a7fd27823bc500d9390b38c05fa55.tar.gz -p 'python3.withPackages (ps: [ps.torch])' `
run `python test.py`, where `test.py` is the below script:
```python
import torch
import os
import ctypes

print(f"PyTorch version: {torch.__version__}")
print(f"CUDA available: {torch.cuda.is_available()}")
print(f"cuDNN version: {torch.backends.cudnn.version()}")

device = torch.device("cuda:0")

# seems to trigger runtime compilation
batch, heads, seq_len, head_dim = 2, 32, 4096, 128

q = torch.randn(batch, heads, seq_len, head_dim, device=device, dtype=torch.bfloat16, requires_grad=True)
k = torch.randn(batch, heads, seq_len, head_dim, device=device, dtype=torch.bfloat16, requires_grad=True)
v = torch.randn(batch, heads, seq_len, head_dim, device=device, dtype=torch.bfloat16, requires_grad=True)

# causal mask + large seq len on an H100 triggers cudnn runtime compilation
try:
    output = torch.nn.functional.scaled_dot_product_attention(
        q, k, v,
        attn_mask=None,
        dropout_p=0.0,
        is_causal=True,  # triggers torch to compile a fused kernel
        scale=None
    )
    loss = output.sum()
    loss.backward()
    print("compiled fused kernel!")
except RuntimeError as e:
    print(f"failed to do sdpa: {e}")
    if "libnvrtc" in str(e):
        print("\n yayyyy we  reproduced the issue!")
```



### Expected behaviour

we see "compiled fused kernel!" as in `torch-bin`

### Screenshots

_No response_

### Relevant log output

#### torch-bin
via `nix-shell -p 'python3.withPackages (ps: [ps.torch-bin])' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c5ae371f1a6a7fd27823bc500d9390b38c05fa55.tar.gz --arg config '{ cudaSupport = true; allowUnfree = true; }'`
```console
(nix:nix-shell-env) ari@dell-h100-nj4-2:~/src/psyche$ python test.py
PyTorch version: 2.9.0+cu128
CUDA available: True
cuDNN version: 91300

compiled fused kernel!
```


#### torch
via `nix-shell -p 'python3.withPackages (ps: [ps.torch])' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c5ae371f1a6a7fd27823bc500d9390b38c05fa55.tar.gz --arg config '{ cudaSupport = true; allowUnfree = true; }'`
```console
(nix:nix-shell-env) ari@dell-h100-nj4-2:~/src/psyche$ python test.py
PyTorch version: 2.9.0
CUDA available: True
cuDNN version: 91300

failed to do sdpa: cuDNN Frontend error: No valid engine configs for Matmul_MUL_GEN_INDEX_GEN_INDEX_CMP_GE_BINARY_SELECT_Reduction_SUB_EXP_Reduction_LOG_ADD_DIV_Matmul_
{"engineId":2,"smVersion":900,"knobChoices":{"CUDNN_KNOB_TYPE_KERNEL_CFG":7}}
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: Could not open libnvrtc at: this->libnvrtc == nullptr
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: compiler.load()
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: rtk(kernelNumRunning)->loadDLL()
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: status == CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: ptr->isSupported()
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: finalize_internal()

{"engineId":1,"smVersion":900,"knobChoices":{"CUDNN_KNOB_TYPE_KERNEL_CFG":3}}
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: Could not open libnvrtc at: this->libnvrtc == nullptr
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: compiler.load()
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: rtk(kernelNumRunning)->loadDLL()
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: status == CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: ptr->isSupported()
Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: finalize_internal()



 yayyyy we  reproduced the issue!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-119-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source`

### Notify maintainers

@GaetanLepage @teh @thoughtpolice @tscholak 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461334
