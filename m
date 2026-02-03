From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages: plan interface changes for per-ISA runtime binding (kpack) support
Date: Tue, 03 Feb 2026 17:17:36 +0000
Message-ID: <486613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486613
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ROCm are planning to introduce kpacks to allow building host code once and binding specific ISAs separately.

Significant changes to the `rocmPackages` package set structure are likely to be needed, along with ergonomic ways to depend on only the device code for your specific ISAs. It should become possible for building a small specific ISA package to not trade off against having cache misses for everything.

Current:

```mermaid
graph TB
    A["hipblaslt (host+device all ISAs)"] --> B["rocblas (host+device all ISAs)"]
    B --> C["hipblas (host+device all ISAs)"]
    C --> D["torch (host+device all ISAs)"]
```

Changing hipblaslt to build just for one target rebuilds everything subsequent, no cache sharing. Splitting kernels into separate derivations barely helps as we can't runtime bind, have to link them into the same package as host code, and still end up with deep rebuild chains.

Possible future post kpack:

```mermaid
graph TB
    subgraph HC["host chain"]
        direction TB
        A[hipblaslt host] --> B[rocblas host] --> C[hipblas host] --> D[torch host]
    end

    subgraph DC["device code"]
        direction LR
        A1[hipblaslt.kernels.gfx942]
        B1[rocblas.kernels.gfx942]
        C1[hipblas.kernels.gfx942]
        D1[torch.kernels.gfx942]
    end

    env["torch dev shell env (gfx942)"]
    HC --> env
    DC --> env
```

How to achieve good nix UX for getting the kernels bound into «a dev shell», «system or service closure» just for the packages you need isn't immediately clear to me.

CUDA currently has multiple nixpkgs global config options:

- [`cudaCapabilities`](https://github.com/NixOS/nixpkgs/blob/5627f37ecb7867cf956dabae93ccf330e9412493/pkgs/top-level/config.nix#L286-L303): eg ["8.9"] equiv to `sm_89`, controls which ISAs get device code. default derived from GPU db per package set.
- [`cudaForwardCompat`](https://github.com/NixOS/nixpkgs/blob/5627f37ecb7867cf956dabae93ccf330e9412493/pkgs/top-level/config.nix#L304-L316): bool, default true, whether to include PTX support for hardware newer than `cudaCapabilities`
- [`pkgsForCudaArch`](https://github.com/NixOS/nixpkgs/blob/5627f37ecb7867cf956dabae93ccf330e9412493/pkgs/top-level/variants.nix#L133-L152): maps every capability to a nixpkgs variant with `cudaCapabilities = […]; cudaForwardCompat = false`, giving attr access like pkgsForCudaArch.sm_90a.python3Packages.torch

But it's not clear to me that global config fits well with kpacks; cudaCapabilities triggers full rebuilds of host+device together, and pkgsForCudaArch instantiates an entire nixpkgs per arch. With kpacks the host chain is ISA-agnostic, so it's not really what we usually use config for.

Hoping to flesh out this issue with some ideas for UX later.

See also:

- kpack RFC text: https://github.com/ROCm/TheRock/blob/main/docs/rfcs/RFC0008-Multi-Arch-Packaging.md
- kpack RFC discussion: ROCm/TheRock#2245
- kpack repo: https://github.com/stellaraccident/rocm-kpack
- discussion under https://github.com/NixOS/nixpkgs/pull/484006#issuecomment-3822289382

CC @NixOS/rocm @twoolie @stellaraccident @SomeoneSerge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486613
