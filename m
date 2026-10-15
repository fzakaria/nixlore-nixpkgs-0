From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 06:27:54 +0000
Message-ID: <573885.rc4279783309@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279783309
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -188,6 +188,25 @@
> [...]
> +  the 8.x and 9.x series. ROCm 10 breaks ABI and API:
> +  `amdsmi` moves to the 27.0.0 ABI (`libamd_smi.so.27`, several clock/throttle
> +  APIs removed), `rocsparse` drops `rocsparse_indextype_u16`, `hipcub` removes
> +  its deprecated iterators and operators, and `miopen` drops its OpenCL backend.
> +  Update out-of-tree packages that compile against `rocmPackages` for these
> +  changes. The ROCm LLVM toolchain is now LLVM 24.
> +
> +  `rocmPackages.rocmlir` now builds from `ROCm/rocmlirTriton`, the rocMLIR

I should have been more specific on `romlir`. A drop in replacement does not mean replace the nixpkgs copy with something different. `rocmlir` upstream is still actively being developed. 

This change should be a few different things:
- new rocmPackage
- `migraphx` updated to depend on that
- some documentation in the existing `rcomlir` package why it doesn't have a 10.1 version update.
- check (and justify) if the other nixpkgs consumers should be switched
