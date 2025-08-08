From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Fri, 08 Aug 2025 12:07:07 +0000
Message-ID: <427723.rc2262785151@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2262785151
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,248 @@
> [...]
> +        ];
> +      };
> +    };
> +
> +    assertions = lib.singleton {
> +      assertion = cfg.walletAddress != "";
> +      message = ''
> +        A wallet address must be specified.

```suggestion
        A wallet address must be specified. It's recommended to set `services.p2pool.walletAddress` to an environment variable of your choosing and provide a filepath to `services.p2pool.environmentFile` with the corresponding variable and value.
```

(Formatting of this suggestion may need some work)

Or at least a mention of `services.p2pool.walletAddress` if the changes to `walletAddress` docs already suggest using the env file.
