From: "rafaelzaccaro" <rafaelzaccaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: CUDA runtime failure with NVIDIA 580 (CUDA 13 driver) + CUDA 12.8 toolkit
Date: Fri, 19 Dec 2025 17:02:22 +0000
Message-ID: <472447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472447
X-GitHub-Login: rafaelzaccaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After upgrading from **NixOS 25.05** to **25.11**, CUDA-enabled `koboldcpp` fails at runtime with a dynamic linking error: `OSError: /nix/store/skbrsi28jc0rgpq5jlgsikd0la4rli10-koboldcpp-1.103/bin/koboldcpp_cublas.so: undefined symbol: cuMemCreate`.

This occurs when CUDA is initialized (i.e. when the CUDA backend is selected and the CUDA libraries are loaded).

I am not entirely sure whether this represents a bug or an expected transitional state; I am opening this issue mainly to confirm whether this driver/runtime combination is supported in nixpkgs and whether additional pinning or constraints are expected.

### Steps to reproduce

- Use **NixOS 25.11**;
- Use the latest NVIDIA driver (`nvidiaPackages.latest`);
- Install `koboldcpp` with CUDA support;
- Launch `koboldcpp` with CUDA enabled and select it as the backend.

### Expected behaviour

Either: `koboldcpp` runs successfully, or be prevented from using an incompatible driver/runtime combination (e.g. via version constraints or documentation).

### Screenshots

_No response_

### Relevant log output
```console
Initializing dynamic library: koboldcpp_cublas.so
Traceback (most recent call last):
  File "/nix/store/skbrsi28jc0rgpq5jlgsikd0la4rli10-koboldcpp-1.103/bin/.koboldcpp.unwrapped-wrapped", line 8459, in <module>
    main(launch_args=parser.parse_args(),default_args=parser.parse_args([]))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/skbrsi28jc0rgpq5jlgsikd0la4rli10-koboldcpp-1.103/bin/.koboldcpp.unwrapped-wrapped", line 7439, in main
    kcpp_main_process(args,global_memory,using_gui_launcher)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/skbrsi28jc0rgpq5jlgsikd0la4rli10-koboldcpp-1.103/bin/.koboldcpp.unwrapped-wrapped", line 7834, in kcpp_main_process
    init_library() # Note: if blas does not exist and is enabled, program will crash.
    ~~~~~~~~~~~~^^
  File "/nix/store/skbrsi28jc0rgpq5jlgsikd0la4rli10-koboldcpp-1.103/bin/.koboldcpp.unwrapped-wrapped", line 579, in init_library
    handle = ctypes.CDLL(os.path.join(dir_path, libname))
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/ctypes/__init__.py", line 390, in __init__
    self._handle = _dlopen(self._name, mode)
                   ~~~~~~~^^^^^^^^^^^^^^^^^^
OSError: /nix/store/skbrsi28jc0rgpq5jlgsikd0la4rli10-koboldcpp-1.103/bin/koboldcpp_cublas.so: undefined symbol: cuMemCreate
```
### Additional context

Gist with the output of running `LD_DEBUG=libs LD_LIBRARY_PATH=/run/opengl-driver/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH} koboldcpp`: https://gist.github.com/rafaelzaccaro/2e6a2e425d50e10db49aaefa892f7758

I remember previously encountering some other issue when running `koboldcpp`, but that was fixed by setting `LD_LIBRARY_PATH`.

After the update to **25.11**, I noticed the following version mismatch:
`nvidia-smi` outputs:
```
Fri Dec 19 13:30:02 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.119.02             Driver Version: 580.119.02     CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
...
```
`nvcc -V` outputs:
```
nvcc: NVIDIA (R) Cuda compiler driver
Copyright (c) 2005-2025 NVIDIA Corporation
Built on Fri_Feb_21_20:23:50_PST_2025
Cuda compilation tools, release 12.8, V12.8.93
Build cuda_12.8.r12.8/compiler.35583870_0
```
This suggests that nixpkgs 25.11 currently allows a CUDA 13-capable NVIDIA driver to be used alongside CUDA 12.8 user-space libraries.

The missing symbol (`cuMemCreate`) appears to be part of the CUDA driver API, which may indicate an incompatibility between the driver and the packaged CUDA runtime.

---

I understand that CUDA 13 may simply not be packaged yet, and that this might be an unsupported combination rather than a regression.
However, since this combination results in a hard runtime failure for CUDA applications, I wanted to ask:
- Is this driver/runtime combination expected to work?
- Should users pin the NVIDIA driver to a CUDA 12-compatible version for now?
- Or should nixpkgs constrain or document this combination more explicitly?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"` (p.s.: I *assume* this doesn't matter since I'm using flakes...?)
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`

### Notify maintainers

@ConnorBaker @SomeoneSerge @samuela @GaetanLepage @prusnak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472447
