From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.triton: 3.5.1 -> 3.6.0; python3Packages.torch: 2.9.1 -> 2.10.0
Date: Sun, 22 Feb 2026 23:06:53 +0000
Message-ID: <484881.c3941880977@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-3941880977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Disclaimer: Analyzed with assistance of Claude Opus 4.6. Apologies for any inconsistencies; I verified to the best of my knowledge.)
> 
> I tried building this PR (together with #490175 for vllm 0.16.0) and triton 3.6.0 fails to build against the current triton-llvm in nixpkgs (7d5de303, 2025-07-15).
> 
> Triton 3.6.0's https://github.com/triton-lang/triton/blob/v3.6.0/cmake/llvm-hash.txt expects LLVM commit f6ded0be897e (2025-09-25). The version gap causes multiple build failures:
> 
>     1. NVVMMemorySpace::Shared — renamed from kSharedMemorySpace in [[mlir][LLVM] Add LLVMAddrSpaceAttrInterface and NVVMMemorySpaceAttr llvm/llvm-project#157339](https://github.com/llvm/llvm-project/pull/157339) (NVIDIA + AMD backends)
> 
>     2. llvm::Triple vs StringRef — createMCRegInfo/createMCAsmInfo/createMCSubtargetInfo changed parameter types (AMD backend)
> 
>     3. scf::ForOp::getStaticTripCount() — method doesn't exist in the older LLVM (AMD backend)
> 
> 
> Bumping triton-llvm to f6ded0be897e fixes all of these. Here's the diff for pkgs/by-name/tr/triton-llvm/package.nix:
> 
> ```diff
> -  version = "22.0.0-unstable-2025-07-15";
> +  version = "22.0.0-unstable-2025-09-25";
>    # ...
> -    rev = "7d5de3033187c8a3bb4d2e322f5462cdaf49808f";
> -    hash = "sha256-ayW6sOZGvP3SBjfmpXvYQJrPOAElY0MEHPFvj2fq+bM=";
> +    rev = "f6ded0be897e2878612dd903f7e8bb85448269e5";
> +    hash = "sha256-T76zHZZ2bp3Ye9GTV+MgbKqMbtmMGElMFsWuCkiWqrM=";
> ```
> 
> Should this be included in this PR, or filed as a separate one that this PR depends on?

Funnily enough, I figured out the same thing 10 minutes ago, before looking at my notifications ^^
Thanks for taking the time to investigate though :)
