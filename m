From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-ofi-nccl: init at 1.19.2
Date: Mon, 22 Jun 2026 19:28:34 +0000
Message-ID: <534262.rc3454912541@nixpkgs.nixlore.dev>
In-Reply-To: <534262.patch.3452a6a0a606@nixpkgs.nixlore.dev>
References: <534262@nixpkgs.nixlore.dev> <534262.patch.3452a6a0a606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534262#discussion_r3454912541
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ++ (with cudaPackages; [
> +    cuda_cudart
> +    nccl
> +  ]);
> +
> +  postPatch = ''
> +    patchShebangs m4
> +    echo "${finalAttrs.version}" > .release_version

When referencing attrs in stdenv, you don't need to use `finalAttrs` as the final attrs are the ones avaliable to stdenv. 
```suggestion
    echo "$version" > .release_version
```
Don't need to change anything if you don't want to though it's just an observation.
