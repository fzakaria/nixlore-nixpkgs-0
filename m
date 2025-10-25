From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 25 Oct 2025 07:47:56 +0000
Message-ID: <447536.rc2462647968@nixpkgs.nixlore.dev>
In-Reply-To: <447536.rc2462644620@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.rc2462644620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2462647968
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

In my opinion, this is a stylistic change that slightly alters the logic but does not change the outcome*.

The thing is, if a `__constructor__` has no arguments, a new `mkOptionType` is created for it, which is logically reasonable in principle. However, this does not work on https://github.com/NixOS/nix/blob/648714cd44e19aeed8aa87ed066c675fc3c1c392/src/libexpr/print-ambiguous.cc#L36 ,
and therefore `:p someOptionWithoutConstructorArgs` will infinitely print `__constructor__` inside `__constructor__`, instead of being replaced with `«repeated»` as is usually done in such cases. I solved this in the following way. 

\* - I could not find any problems that the new solution would create, but I also did not explicitly prove their absence.
