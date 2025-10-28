From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Tue, 28 Oct 2025 19:36:16 +0000
Message-ID: <456510.rc2470820881@nixpkgs.nixlore.dev>
In-Reply-To: <456510.patch.4390bef5c5ee@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev> <456510.patch.4390bef5c5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#discussion_r2470820881
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -16,6 +16,16 @@
> [...]
> +  - CUDA 13 is now available.
> +  - Creation of CUDA package sets has been rewritten to remove module system evaluation.
> +  - More packages provided by NVIDIA as binary archives (also called redistributables) are now available.
> +  - Packages which fail to evaluate and depend on CUDA packages can produce helpful diagnostic messages during evaluation when `--show-trace --trace-verbose` are used.
> +  - Package expressions are being updated to support building against older releases (where appropriate) to support out-of-tree consumers like [cuda-legacy](https://github.com/nixos-cuda/cuda-legacy).
> +  - `_cuda.lib.licenses` was created to introduce several NVIDIA licenses new to Nixpkgs and used almost entirely within the CUDA package set.
> +  - `_cuda.lib.getRedistSystem` had an API change to accommodate a new dependency on CUDA version.
> +  - Many members of the CUDA package set are now marked as broken if `config.cudaSupport` is not set. This change was made to prevent the common mistake of using CUDA tooling to build a CUDA application but forgetting to enable `config.cudaSupport`, resulting in an application which supports CUDA and dependencies which do not.

We discussed about this with @SomeoneSerge during the meeting today. He implied that it would be better to fall back to the previous behavior. I'll let him elaborate.
