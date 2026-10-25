From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages.nvtx: build from source; python3Packages.nvtx: init at 0.2.16; cudaPackages.rmm: use nvtx
Date: Sun, 25 Oct 2026 21:00:46 +0000
Message-ID: <573836.rc4372398074@nixpkgs.nixlore.dev>
In-Reply-To: <573836.rc4370362447@nixpkgs.nixlore.dev>
References: <573836@nixpkgs.nixlore.dev> <573836.rc4370362447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836#discussion_r4372398074
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12410,6 +12412,12 @@ self: super: with self; {
>  
>    nvmath-python = callPackage ../development/python-modules/nvmath-python { };
>  
> +  nvtx = callPackage ../development/python-modules/nvtx {
> +    # Only for its source and versions. Every CUDA package set from 12.9 on has the same source build, while earlier
> +    # ones (possibly the default cudaPackages) use the redistributable.
> +    nvtx = pkgs.cudaPackages_13.nvtx;

That’s correct. Generally when people override default versions they’re just changing the alias. They should also always use final instead of prev.
This should actually have been just cudaPackages instead of a versioned one so it breaks appropriately, I wasn’t thinking when I changed this one (my bad).
