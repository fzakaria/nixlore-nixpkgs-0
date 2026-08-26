From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.8.6 -> 0.8.7
Date: Wed, 26 Aug 2026 22:56:49 +0000
Message-ID: <555143.rc3867352153@nixpkgs.nixlore.dev>
In-Reply-To: <555143.patch.cbf5c7866dbc@nixpkgs.nixlore.dev>
References: <555143@nixpkgs.nixlore.dev> <555143.patch.cbf5c7866dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555143#discussion_r3867352153
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
> @@ -35,10 +35,9 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
>    npmDepsFetcherVersion = 2;
> -  npmDepsHash = "sha256-Y+oC9eigwzL8jei5Hs4YOf32oFgULPmHrSDApxPKh+0=";
> +  npmDepsHash = "sha256-U2DzvfzKCmAYLFG0FbFcng5goj1mYCjTpJuQ36fVNuA=";
>  
> -  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
> -  nodejs = nodejs_22;
> +  nodejs = nodejs_24;

We can use the latest version by unsetting it, when `nodejs_26` will be the default, the package will use that automatically without code changes:
```suggestion
```

(Also I was curious when was this fixed, after bisecting it to the first fixed stagin-next merge, most likely nodejs 24.13.0 -> 24.13.1 fixed this in February.)
