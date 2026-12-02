From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages:_fix_LLVM_18=E2=80=9321_benchmark_?= =?utf-8?q?builds_with_Clang_23?=
Date: Wed, 02 Dec 2026 20:34:54 +0000
Message-ID: <575179.rc4775651862@nixpkgs.nixlore.dev>
In-Reply-To: <575179.patch.1e5719986e9f@nixpkgs.nixlore.dev>
References: <575179@nixpkgs.nixlore.dev> <575179.patch.1e5719986e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575179#discussion_r4775651862
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -35,14 +35,31 @@
> [...]
>  }:
>  
>  let
>    inherit (lib) optional optionals optionalString;
>  
> +  # Backport the benchmark __COUNTER__ warning fix to LLVM 20.
> +  # This warning is fatal due to -pedantic-errors
> +  benchmarkPatches = lib.optionals (lib.versions.major release_version == "20") [

we're running a hydra jobset and seeing this failure for everything llvm 21 and below: https://hydra.nixos.org/eval/1832239?filter=llvmPackages&compare=1832225&full=1#tabs-now-fail. not just 20. can you apply this to `lib.versionOlder release_version "22"`, or something like that? sorry for the delay in reviewing this, i'll try to find some time soon.
