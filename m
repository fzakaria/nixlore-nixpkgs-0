From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 06:40:30 +0000
Message-ID: <573885.rc4279869617@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.6a0b03d06e4e@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.6a0b03d06e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279869617
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -24,98 +24,140 @@
> [...]
> +  # aborts with a FATAL_ERROR). OpenMP must be built through the runtimes entry
> +  # point (cmake <llvm>/runtimes -DLLVM_ENABLE_RUNTIMES=openmp), which supplies
> +  # the project() call and the LLVM cmake modules. Older LLVMs keep the
> +  # standalone layout.
> +  useRuntimesBuild = lib.versionAtLeast release_version "23";
> +in
> +stdenv.mkDerivation (
> +  finalAttrs:

Undo unnecessary indenting.
