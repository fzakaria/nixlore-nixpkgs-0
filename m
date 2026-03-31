From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Tue, 31 Mar 2026 15:27:02 +0000
Message-ID: <502030.rc3016659330@nixpkgs.nixlore.dev>
In-Reply-To: <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev> <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#discussion_r3016659330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -32,10 +33,30 @@ buildGoModule {
> [...]
>      "-w"
> -    "-X github.com/ory/oathkeeper/x.Version=${version}"
> +    "-X github.com/ory/oathkeeper/x.Version=v${version}"
>      "-X github.com/ory/oathkeeper/x.Commit=${commit}"
>    ];
>  
> +  # 2026-03-30: tests for this package use dynamic port assignment
> +  # which causes failure in sandbox on darwin systems only

```suggestion
```
local networking requires that and a lot of packages set that.
