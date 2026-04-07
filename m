From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: run upstream test suite
Date: Tue, 07 Apr 2026 04:00:19 +0000
Message-ID: <502025.rc3042787664@nixpkgs.nixlore.dev>
In-Reply-To: <502025.rc3016679780@nixpkgs.nixlore.dev>
References: <502025@nixpkgs.nixlore.dev> <502025.rc3016679780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3042787664
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
> @@ -32,10 +33,29 @@ buildGoModule {
> [...]
>      "-w"
> -    "-X github.com/ory/keto/internal/driver/config.Version=${version}"
> +    "-X github.com/ory/keto/internal/driver/config.Version=v${version}"
>      "-X github.com/ory/keto/internal/driver/config.Commit=${commit}"
>    ];
>  
> +  # 2026-03-30: tests for this package use dynamic port assignment
> +  # which causes failure in sandbox on darwin systems only

looking back at this, going to leave comment as follows:

```
# tests use dynamic port assignment via port `0`
```

as a note to myself
