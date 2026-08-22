From: "amethystium" <amethystium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3.13Packages.torch with CUDA (sm_120 / Blackwell, RTX 50xx) not covered by cache.nixos-cuda.org
Date: Sat, 22 Aug 2026 12:51:55 +0000
Message-ID: <555389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555389
X-GitHub-Login: amethystium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Not a functional defect — torch builds and works correctly once compiled. This is a CI/cache coverage gap: `python3Packages.torch` with `cudaSupport = true` and `cudaCapabilities = [ "12.0" ]` (Blackwell architecture, RTX 50-series) is not built/cached by nixpkgs-cuda-ci (cache.nixos-cuda.org), forcing a full local build that takes several hours even with high parallelism.

### Steps to reproduce

nix-build '<nixpkgs>' -A python3Packages.torch  --arg config '{ cudaSupport = true; cudaCapabilities = [ "12.0" ]; }'  --dry-run

### Expected behaviour

`python3Packages.torch` built with `cudaSupport = true` and `cudaCapabilities = [ "12.0" ]` (Blackwell/RTX 50-series) should be fetched from cache.nixos-cuda.org rather than built locally, consistent with other supported CUDA architectures.

### Screenshots

_No response_

### Relevant log output
```console
Dry-run output showing torch and its CUDA dependencies will be built rather than fetched:

these 7 derivations will be built:
  /nix/store/4mrld5gzakd8hyrvb8zccdjl6xraqkfl-magma-2.9.0.drv
  /nix/store/9z56494hl9ljb1skpkakbqns5jx89nlm-cuda12.9-gdrcopy-2.5.2.drv
  /nix/store/sarzjj2nf6f4f9dvayzgvsnrqv1zgllz-cuda12.9-nccl-2.28.7-1.drv
  /nix/store/nmxjphfjjwaysyqys7z3mhnzi3xlrfxd-ucc-1.7.0.drv
  /nix/store/jz6sb1zgq9n5dbwzfjwsmhay6fk11ayi-openmpi-5.0.10.drv
  /nix/store/cpkf51rswrarwn7r5b16blh2qm6kyx6f-cuda12.9-libnvshmem-3.6.5-0.drv
  /nix/store/ivfnxxizvq2fimykpy942c0h1z23dl5d-python3.13-torch-2.11.0.drv

Full build log unavailable (nix log expired locally); happy to re-run and capture details if useful for triage.
```
### Additional context

Build resource notes (may be useful for CI sizing):
- `--cores 2 --max-jobs 1`: did not complete after ~10h (interrupted at step 4052/7718), ~13% average CPU utilization.
- `--cores 8 --max-jobs 1`: completed successfully in ~5h.
- A single CUDA compilation unit (RowwiseScaledMM.cu) was OOM-killed (signal 9) during an earlier low-`--cores` attempt under additional memory pressure; individual .cu translation units can be memory-intensive.

Confirmed the resulting build works correctly:
  torch.__version__       -> 2.11.0
  torch.version.cuda      -> 12.9
  torch.cuda.is_available() -> True
  torch.cuda.get_device_name(0) -> NVIDIA GeForce RTX 5070

### System metadata

nix-shell -p nix-info --run "nix-info -m" - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.7526.9f78f44a8794`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/xkp57n0micz08p82wrn62lw7s0yh8wri-nixos-26.05/nixos`

### Notify maintainers

cc @NixOS/cuda-maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/555389
