From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages.nvtx: build from source; python3Packages.nvtx: init at 0.2.16; cudaPackages.rmm: use nvtx
Date: Sun, 25 Oct 2026 09:37:57 +0000
Message-ID: <573836.rc4370362447@nixpkgs.nixlore.dev>
In-Reply-To: <573836.patch.37da3fce0742@nixpkgs.nixlore.dev>
References: <573836@nixpkgs.nixlore.dev> <573836.patch.37da3fce0742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836#discussion_r4370362447
X-GitHub-Login: GaetanLepage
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

If someone overrides `cudaPackages` globally with, for example:
```nix
cudaPackages = prev.lib.recurseIntoAttrs prev.cudaPackages_13_2;
```
it does not change `cudaPackages_13` (which will still be `cudaPackages_13_4`) and two CTK versions will end up mixed.
Is my analysis correct?
