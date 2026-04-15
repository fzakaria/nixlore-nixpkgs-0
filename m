From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Wed, 15 Apr 2026 05:28:22 +0000
Message-ID: <488117.c4249471559@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4249471559
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@descention Great points, thanks for digging into this.

You're right that `rocmGpuTargets = [ "gfx906" "gfx1102" ]` handles multiple AMD architectures in a single build — that's the better approach for AMD-only setups and avoids duplicate builds. I've been running it that way for my MI50 + W7500 combination.

Where multi-instance becomes necessary is mixed vendor — e.g. AMD ROCm + NVIDIA CUDA in the same machine. These require completely different package builds (ROCm uses HIP/Clang, CUDA uses `cudaPackages.backendStdenv` with a GCC version ceiling), so they can't be combined in a single derivation. In my setup, the CUDA package comes from a separate nixpkgs instantiation with `config.cudaSupport = true`.

Beyond the mixed-vendor case, separate systemd services also open up per-instance resource management — cgroup limits on CPU/memory, independent restart policies, separate logging, and different security contexts. Useful if you want to guarantee resources for a production inference endpoint while allowing a dev instance to be more flexible, for example.

But I take your point that the docs should steer users toward `modelsPreset` + `device` as the first choice for multi-GPU, with multi-instance reserved for when you genuinely need separate builds or independent service lifecycle. I think the current docs reflect that now but happy to refine further.
