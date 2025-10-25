From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 25 Oct 2025 07:39:52 +0000
Message-ID: <447536.rc2462644620@nixpkgs.nixlore.dev>
In-Reply-To: <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2462644620
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -160,118 +163,178 @@ let
> [...]
> -            functor;
> -        description = if description == null then name else description;
> -      };
> +            makeExtensibleOptionType (
> +              self:
> +              mkOptionType' self (acc (argsWithSelf self))
> +              // {
> +                __constructor__ = mkOptionType argsWithSelf;

```suggestion
                __constructor__ = if isFunction (argsWithSelf null) then mkOptionType argsWithSelf else self;
```
