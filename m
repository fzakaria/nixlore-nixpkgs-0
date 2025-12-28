From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: add missing runtime dependencies
Date: Sun, 28 Dec 2025 20:07:02 +0000
Message-ID: <474676.rc2649902857@nixpkgs.nixlore.dev>
In-Reply-To: <474676.rc2649809966@nixpkgs.nixlore.dev>
References: <474676@nixpkgs.nixlore.dev> <474676.rc2649809966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474676#discussion_r2649902857
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
> @@ -12,6 +12,7 @@
>    fixDarwinDylibNames,
>  
>    cudaSupport ? config.cudaSupport,
> +  cudaPackages_13,

It's because the binary being downloaded from torch's website is the cuda 13 version. 

see https://github.com/collinarnett/nixpkgs/blob/bd8c806f7fb8d89256729c3d058915af715bf3db/pkgs/development/libraries/science/math/libtorch/prefetch.sh#L9

If there is a good pattern having mulitple cuda versions in the prefetch script, I'd be happy to implement it.
