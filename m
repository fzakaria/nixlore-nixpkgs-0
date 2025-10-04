From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 04 Oct 2025 08:52:21 +0000
Message-ID: <447536.rc2403860246@nixpkgs.nixlore.dev>
In-Reply-To: <447536.rc2403234488@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.rc2403234488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2403860246
X-GitHub-Login: yunfachi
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

Hmm, I'm not sure if it makes sense to reuse `__unfix__`.
`__unfix__`, in the usual meaning of `makeExtensible`, only takes `self`, while `__uncall__` doesn’t take `self` - it takes all arguments that come after `self`.

```nix
> a = mkOptionType (...)
> a.__unfix__
self: ... # unused self
> a.__uncall__
mkOptionType (self: ...) # unused self

> b = mkOptionType (self: {x=1; y=self.x+1;})
> b.__unfix__
self: {x=1; y=self.x+1;}
> b.__uncall__
mkOptionType (self: {x=1; y=self.x+1;})

> c' = mkOptionType (self: x: {x=x; y=self.x+1;})
> c = c' 1
> c.__unfix__
self: {x=1; y=self.x+1;}
> c.__uncall__
mkOptionType (self: x: {x=x; y=self.x+1;})
```

I think `__constructor__` would be the best **alternative for `__uncall__`**.
