From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Wed, 03 Dec 2025 03:20:11 +0000
Message-ID: <455933.rc2583489078@nixpkgs.nixlore.dev>
In-Reply-To: <455933.rc2579946846@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.rc2579946846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2583489078
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,30 +8,41 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-iVgX2Lu06t1pCQl5ZGgl3+lTv4HAPKbD/83STDtYhdU=";
> +    hash = "sha256-aJyKVMg/yI2CmAx5TxN0w670Rq26ESdLzESgh8Jr4nE=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    bashInteractive

Updated. With `strictDeps`, these are needed at native (build) time. bashInteractive is also needed in `buildInputs` due to it being patched in to the shebangs.

That's my understand at least, and it doesn't build without both.
