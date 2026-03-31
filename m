From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: run upstream test suite
Date: Tue, 31 Mar 2026 15:30:42 +0000
Message-ID: <502025.rc3016681797@nixpkgs.nixlore.dev>
In-Reply-To: <502025.patch.dd0f81ecb061@nixpkgs.nixlore.dev>
References: <502025@nixpkgs.nixlore.dev> <502025.patch.dd0f81ecb061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3016681797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
> @@ -32,10 +33,29 @@ buildGoModule {
> [...]
>    ];
>  
> +  # 2026-03-30: tests for this package use dynamic port assignment
> +  # which causes failure in sandbox on darwin systems only
> +  __darwinAllowLocalNetworking = true;
> +
> +  preCheck = ''
> +    export version='v${version}'

```suggestion
    export version='${src.tag}'
```
