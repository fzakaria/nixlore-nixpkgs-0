From: "awa2333" <awa2333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.torch-bin
Date: Mon, 09 Mar 2026 07:50:39 +0000
Message-ID: <498156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498156
X-GitHub-Login: awa2333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. export NIXPKGS_ALLOW_UNFREE=1
2. nix-shell -p python313Packages.torch-bin

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/svgvmrklxbf381mfjiasbafrixqqcfns-python3.13-torch-2.10.0.drv
building '/nix/store/svgvmrklxbf381mfjiasbafrixqqcfns-python3.13-torch-2.10.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing wheel setup hook
Using wheelUnpackPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
source: added removeStubsFromRunpathHookRegistration to prePhases
Sourcing fix-elf-files.sh
Running phase: removeStubsFromRunpathHookRegistration
removeStubsFromRunpathHookRegistration: discovered 'autoFixElfFiles addDriverRunpath' in postFixupHooks; this hook should be unnecessary when linking against stub files!
removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
Running phase: unpackPhase
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torch-2.10.0-cp313-cp313-linux_x86_64.whl
  - fsspec not installed
  - cuda-bindings==12.9.4 not satisfied by version 12.8.0
  - nvidia-cuda-nvrtc-cu12 not installed
  - nvidia-cuda-runtime-cu12 not installed
  - nvidia-cuda-cupti-cu12 not installed
  - nvidia-cudnn-cu12 not installed
  - nvidia-cublas-cu12 not installed
  - nvidia-cufft-cu12 not installed
  - nvidia-curand-cu12 not installed
  - nvidia-cusolver-cu12 not installed
  - nvidia-cusparse-cu12 not installed
  - nvidia-cusparselt-cu12 not installed
  - nvidia-nccl-cu12 not installed
  - nvidia-nvshmem-cu12 not installed
  - nvidia-nvtx-cu12 not installed
  - nvidia-nvjitlink-cu12 not installed
  - nvidia-cufile-cu12 not installed
error: Cannot build '/nix/store/svgvmrklxbf381mfjiasbafrixqqcfns-python3.13-torch-2.10.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ph94rl5rb5cb563g9ffj5x5vwz542qq0-python3.13-torch-2.10.0
         /nix/store/yk1x8jp8kdfa6i6a9jddyzxrzhkrjqg8-python3.13-torch-2.10.0-dist
       Last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for torch-2.10.0-cp313-cp313-linux_x86_64.whl
       >   - fsspec not installed
       >   - cuda-bindings==12.9.4 not satisfied by version 12.8.0
       >   - nvidia-cuda-nvrtc-cu12 not installed
       >   - nvidia-cuda-runtime-cu12 not installed
       >   - nvidia-cuda-cupti-cu12 not installed
       >   - nvidia-cudnn-cu12 not installed
       >   - nvidia-cublas-cu12 not installed
       >   - nvidia-cufft-cu12 not installed
       >   - nvidia-curand-cu12 not installed
       >   - nvidia-cusolver-cu12 not installed
       >   - nvidia-cusparse-cu12 not installed
       >   - nvidia-cusparselt-cu12 not installed
       >   - nvidia-nccl-cu12 not installed
       >   - nvidia-nvshmem-cu12 not installed
       >   - nvidia-nvtx-cu12 not installed
       >   - nvidia-nvjitlink-cu12 not installed
       >   - nvidia-cufile-cu12 not installed
       For full logs, run:
         nix log /nix/store/svgvmrklxbf381mfjiasbafrixqqcfns-python3.13-torch-2.10.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers


@GaetanLepage @junjihashimoto 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498156
