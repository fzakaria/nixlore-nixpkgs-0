From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Fri, 03 Oct 2025 20:21:38 +0000
Message-ID: <447536.rc2403259341@nixpkgs.nixlore.dev>
In-Reply-To: <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2403259341
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -160,118 +163,180 @@ let
> [...]
> +                  };
> +                }
> +              else
> +                functor;
> +            description = if description == null then self.name else description;
> +          };
> +
> +        makeExtensibleOptionType =

I have a bit of hard time reading this. I wonder if we could simplify this? For example using:

`lib.makeExtensible`

I don't fully understand the background behind the `recurseIntoArgs`. Why is this needed?
Can we use the existing tools provided by `lib.fixedPoints` this would probably reduce the local complexity
