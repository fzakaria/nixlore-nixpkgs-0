From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: comfyui: torch-bin cannot be substituted, so CUDA means building torch from source
Date: Fri, 18 Sep 2026 18:54:16 +0000
Message-ID: <553299.c5734740740@nixpkgs.nixlore.dev>
In-Reply-To: <553299@nixpkgs.nixlore.dev>
References: <553299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553299#issuecomment-5734740740
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anund

 - ROCm: the pin is a no-op there. `cudaPackages` only affects the derivation via branches `cudaSupport` opens; with it off, `torch.drvPath` is unchanged by the override.
- Two torch trees: real, but only with `cudaSupport = true`. #564687 fixes exactly this by composing `packageOverrides` instead of replacing them, so the pin becomes an argument (`torchCudaPackages`) alignable with a system-wide torch, and torch-bin becomes reachable from outside for the first time. #564686 fixes a separate bug that blocks the torch-bin route specifically: its `cuda-bindings` doesn't follow an overridden `cudaPackages`, so it evaluates as broken regardless.
 - The pin isn't quite "GPU support off below CUDA 13" — quant_ops.py only disables the optimised comfy-kitchen CUDA backend, not the GPU itself. So aligning down to 12.9 is a trade (eager quant ops), not a breakage

Also: the attribute-set `packageOverrides` mistake isn't specific to this package, it's the common way to write it across `nixpkgs` (~58 of 61 files doing this don't compose). Worth a wider look at some point, out of scope here.
