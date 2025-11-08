From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ucx-1.19.0
Date: Sat, 08 Nov 2025 01:51:15 +0000
Message-ID: <459635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459635
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
 nixpkgs.config = {
    cudaSupport = true;
    cudaCapabilities = [ "8.6" ];
    cudaForwardCompat = false;

  };
```
and this override:
```
     python3 = prev.python3.override {
        packageOverrides = python-final: python-prev: {
          # Prefer binary versions for heavy CUDA packages
          torch = python-prev.torch-bin;
          torchvision = python-prev.torchvision-bin;
          torchaudio = python-prev.torchaudio-bin;
          tensorflow = python-prev.tensorflow-bin;
        };
      };
```

Dependency chain:
```
└───/nix/store/87y3j7rbzw79mdvi6q2h13kxhnfi1fcz-system-path.drv
    └───/nix/store/07scrd8054wrrqw1whx2jdl4i0wg21bj-python3.13-torch-2.9.0.drv
        └───/nix/store/99j9i2f8fhpky0wqss2s9dxc48jkfcyf-cuda12.8-libnvshmem-3.4.5-0.drv
            └───/nix/store/ccc1bb3cxk9pq92bsv11pb6f1yv28axi-ucx-1.19.0.drv
```


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/ccc1bb3cxk9pq92bsv11pb6f1yv28axi-ucx-1.19.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4vd2vjnnnj0cfz50m7sh9lz2isy4688g-ucx-1.19.0-doc
         /nix/store/cl3bkl6c80gdgyncl4dsc4vvh145s076-ucx-1.19.0-dev
         /nix/store/mxk80m4m3vqhb009as1dk6anbh61sh52-ucx-1.19.0
       Last 25 log lines:
       > Perhaps you should add the directory containing `fuse3.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'fuse3' found
       > checking whether fuse_open_channel is declared... no
       > checking whether fuse_mount is declared... no
       > checking whether fuse_unmount is declared... no
       > checking for go... no
       > configure: WARNING: Disabling GO support - GO compiler version 1.16 or newer not found.
       > checking for mvn... no
       > checking for java... no
       > configure: WARNING: Disabling Java support - java or mvn not in path.
       > configure: Infiniband MAD Path not specified. Guessing ...
       > checking for infiniband/mad.h... yes
       > checking for infiniband/umad.h... yes
       > checking for infiniband/umad_types.h... yes
       > checking for mad_build_pkt in -libmad... yes
       > checking for umad_send in -libumad... yes
       > configure: WARNING: LCOV support is not enabled.
       > checking for cuda.h... yes
       > checking for cuda_runtime.h... no
       > checking whether nvmlDeviceGetGpuFabricInfo is declared... yes
       > checking whether CU_MEM_HANDLE_TYPE_FABRIC is declared... yes
       > checking for nvcc... /nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-cuda12.8-cuda_nvcc-12.8.93/bin/nvcc
       > checking /nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-cuda12.8-cuda_nvcc-12.8.93/bin/nvcc can compile... yes
       > configure: error: CUDA support is requested but cuda packages cannot be found
```

### Additional context

I'm using this config for cuda



### System metadata

```
 nixpkgs.config = {
    cudaSupport = true;
    cudaCapabilities = [ "8.6" ];
    cudaForwardCompat = false;

  };
```

### Notify maintainers

 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459635
