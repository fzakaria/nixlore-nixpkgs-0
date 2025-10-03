From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Fri, 03 Oct 2025 20:09:30 +0000
Message-ID: <447536.rc2403234488@nixpkgs.nixlore.dev>
In-Reply-To: <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2403234488
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -160,118 +163,180 @@ let
> [...]
> +            # The deprecation message to display when this type is used by an option
> +            # If null, the type isn't deprecated
> +            deprecationMessage ? null,
> +            # The types that occur in the definition of this type. This is used to
> +            # issue deprecation warnings recursively. Can also be used to reuse
> +            # nested types
> +            nestedTypes ? { },
> +            __uncall__,

i'd rather name this different:

for example `__origin__` 

`fix'` adds `__unfix__` already. (In contrast to `fix`) however `__unfix__` was never referenced here
So i would either use `fix` or use `__unfix__` which is already provided by `fix'`

If we where to rename the `__unfix__` personally i would favour `__origin___` or `__constructor__`
