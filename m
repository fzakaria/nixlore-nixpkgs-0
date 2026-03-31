From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Tue, 31 Mar 2026 15:28:25 +0000
Message-ID: <502029.rc3016668229@nixpkgs.nixlore.dev>
In-Reply-To: <502029.patch.4e1d75500f5e@nixpkgs.nixlore.dev>
References: <502029@nixpkgs.nixlore.dev> <502029.patch.4e1d75500f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029#discussion_r3016668229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -33,6 +33,22 @@ buildGoModule (finalAttrs: {
> [...]
>    ];
>  
> +  # 2026-03-30: tests for this package use dynamic port assignment
> +  # which causes failure in sandbox on darwin systems only
> +  __darwinAllowLocalNetworking = true;
> +
> +  preCheck = ''
> +    export version='v${finalAttrs.version}'

```suggestion
    export version='${finalAttrs.src.tag}'
```
and please switch to that pattern in src
