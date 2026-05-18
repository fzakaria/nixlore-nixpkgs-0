From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: do not leak outputName out of loop
Date: Mon, 18 May 2026 12:45:46 +0000
Message-ID: <521547.rc3258985016@nixpkgs.nixlore.dev>
In-Reply-To: <521547.patch.fea908fde99e@nixpkgs.nixlore.dev>
References: <521547@nixpkgs.nixlore.dev> <521547.patch.fea908fde99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521547#discussion_r3258985016
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -29,10 +29,11 @@ if [[ -n "${NIX_ATTRS_JSON_FILE:-}" ]]; then
> [...]
>  
> -    for outputName in "${!outputs[@]}"; do
> +    for outputName_ in "${!outputs[@]}"; do
>          # ex: out=/nix/store/...
> -        export "$outputName=${outputs[$outputName]}"
> +        export "${outputName_}=${outputs[${outputName_}]}"
>      done
> +    unset outputName_

Worth pulling out a function so it could be local?
