From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: fix cli args
Date: Sun, 21 Sep 2025 01:56:50 +0000
Message-ID: <444630.rc2365897239@nixpkgs.nixlore.dev>
In-Reply-To: <444630.patch.dedf2939ec88@nixpkgs.nixlore.dev>
References: <444630@nixpkgs.nixlore.dev> <444630.patch.dedf2939ec88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444630#discussion_r2365897239
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -6,39 +6,73 @@
> [...]
> +                "ERROR"
> +                "FATAL"
> +              ];
> +              default = "INFO";
> +              description = "The log level to use.";
> +            };
> +          };
> +        };

```suggestion
        type = cliType;
```
We don't need the value of those options, so a submodule is currently unnecessary.

`attrsOf` is also wrong here, since it's already defined in the `cliType` definition.

Could even rename `cliType` to `type` and use `inherit` here if you fancy that.
