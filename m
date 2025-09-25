From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Thu, 25 Sep 2025 06:24:43 +0000
Message-ID: <445757.rc2377884529@nixpkgs.nixlore.dev>
In-Reply-To: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r2377884529
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -101,6 +160,37 @@ in
> [...]
> +            "prune"
> +            "-f"
> +          ]
> +          ++ cfg.autoPrune.flags
> +        );
> +      };
> +
> +      startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;

```suggestion
      startAt = lib.optional cfg.autoPrune.enable cfg.autoPrune.dates;
```
