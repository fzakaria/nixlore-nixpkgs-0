From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.bitsandbytes: Build requires "transitive" compilers from torch source - fails with torch-bin; Missing dependency ninja
Date: Wed, 22 Oct 2025 10:03:00 +0000
Message-ID: <454501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454501
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
ERROR Missing dependencies:
        ninja>=1.5
```

**The problem**
As the title says. Bitsandbytes is incapable of building without the compilers in torch. Even if torch is avaliable (through torch-bin).
This happens when overlaying torch with torch-bin (see reproduction).

While this is not the "default" use-case, I would expect bitsandbytes to pull in its required build dependencies properly and not depend on build dependencies of torch.

**The solution?**
For me it would be enough to make sure bitsandbytes can build without the packaged compilers from torch. Potentially the torch build is just generally bloated and should be looked at instead, but I am not experienced enough in their build process to judge it properly.

**Why am I looking into this?**
The build of bitsandbytes (potentially also other packages) bloats my python env to 10+ Gigs.
After nix-tree and other debugging, the pull comes from depending on the `torch` package, including its gcc, nvcc, ninja, etc. `torch-bin` does not contain all of this, having the potential in reducing the env size by ~5 gigs.

### Steps to reproduce

This is the exact code I use to build the python env.
And it fails while `building python3.13-bitsandbytes-0.48.1`
```
ERROR Missing dependencies:
        ninja>=1.5
```

```
        targetPkgs = import nixpkgs {
          system = "x86_64-linux";
          config = {
            allowUnfree = true;
            cudaSupport = true;
          };
          overlays = [
            (final: prev: {
              pythonPackagesExtensions = [
                (py-final: py-prev: {
                  torch = py-prev.torch-bin.overrideAttrs (old: {
                    passthru = (old.passthru or { }) // {
                      cudaSupport = true;
                      rocmSupport = false;
                      cudaPackages = prev.cudaPackages;
                    };
                  });
                })
              ];
            })
          ];
        };

        pythonEnv = targetPkgs.python313.withPackages (
          ps: with ps; [
            transformers
            trl
            peft
            datasets
            bitsandbytes
            typing-extensions
          ]
        );
```

### Expected behaviour

Bitsandbytes should build without the packaged compilers in torch. And not bloat the environment with them.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/b8qcqlr7w7485fwpzlp6v40vs1ywd39h-python3.13-bitsandbytes-0.48.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n19kmqfwm1kfnxx7aim1s66kr08zricc-python3.13-bitsandbytes-0.48.1-dist
         /nix/store/z7d95pc77nm9zk5ivpcnz44bijv54h9a-python3.13-bitsandbytes-0.48.1
       Last 25 log lines:
       > ptxas warning : Value of threads per SM for entry _Z16kInt8VectorQuantI6__halfLi1024ELi0EEvPT_PaPffii is out of range. .minnctapersm will be ignored
       > ptxas warning : Value of threads per SM for entry _Z12kgetRowStatsI6__halfLi1024ELi1EEvPT_Pffii is out of range. .minnctapersm will be ignored
       > ptxas warning : Value of threads per SM for entry _Z12kgetRowStatsI6__halfLi1024ELi0EEvPT_Pffii is out of range. .minnctapersm will be ignored
       > ptxas warning : Value of threads per SM for entry _Z9kQuantizePfS_Phi is out of range. .minnctapersm will be ignored
       > [ 85%] Linking CUDA device code CMakeFiles/bitsandbytes.dir/cmake_device_link.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [100%] Linking CXX shared library /build/source/bitsandbytes/libbitsandbytes_cuda128.so
       > [100%] Built target bitsandbytes
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel -Ccmake.args=-DCOMPUTE_BACKEND:STRING=cuda -Ccmake.args=-DCUDA_HOST_COMPILER=/nix/store/qzsvnhqx55jrgfv0x2gh884mpplrfllm-gcc-wrapper-14.3.0/bin/c++ -Ccmake.args=-DCMAKE_CUDA_HOST_COMPILER=/nix/store/qzsvnhqx55jrgfv0x2gh884mpplrfllm-gcc-wrapper-14.3.0/bin/c++ -Ccmake.args=-DCUDAToolkit_INCLUDE_DIR=/nix/store/kmnqgy36dg3jn37d515xif5n2n24qi42-cuda-redist-12.8/include -Ccmake.args=-DCUDAToolkit_ROOT=/nix/store/kmnqgy36dg3jn37d515xif5n2n24qi42-cuda-redist-12.8\;/nix/store/pn9zr91rzh5w0i40zfc4bi8hbbhxfdn1-cuda_cccl-12.8.90
       > * Getting build dependencies for wheel...
       > running egg_info
       > creating bitsandbytes.egg-info
       > writing bitsandbytes.egg-info/PKG-INFO
       > writing dependency_links to bitsandbytes.egg-info/dependency_links.txt
       > writing requirements to bitsandbytes.egg-info/requires.txt
       > writing top-level names to bitsandbytes.egg-info/top_level.txt
       > writing manifest file 'bitsandbytes.egg-info/SOURCES.txt'
       > reading manifest file 'bitsandbytes.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > adding license file 'LICENSE'
       > writing manifest file 'bitsandbytes.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >    ninja>=1.5
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/k0bxv6n6p53jf3h2p1lzskmpkrq62cdv-nixpkgs/nixpkgs`

### Notify maintainers


@bcdarwin 
@jk (unsure how or who to tag here, potentially @06kellyjac)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/454501
