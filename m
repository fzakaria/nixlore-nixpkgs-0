From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 04 Oct 2025 09:12:13 +0000
Message-ID: <447536.rc2403868901@nixpkgs.nixlore.dev>
In-Reply-To: <447536.rc2403259341@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.rc2403259341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2403868901
X-GitHub-Login: yunfachi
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

`makeExtensibleOptionType` is a copy of `lib.makeExtensible` with a custom `.extend` that also extends `__uncall__`.

Yes, `recurseIntoArgs` might be hard to understand at first, but there's a clear explanation. Since the arguments for initializing an option now need to be inside `mkOptionType` and `self` comes first, `recurseIntoArgs` transforms it like this:
```nix
> a = mkOptionType (self: x: {name=x;})
> a
x: mkOptionType (self: {name=x;})
> a "foo"
# mkOptionType (self: {name="foo";})
{name = "foo";}
```

> I don't fully understand the background behind the recurseIntoArgs. Why is this needed?

This is needed to call `(self: x: {name=x;})` in a way that avoids specifying `self`, obtains the "real" arguments (`x: `), and then later calls `(self: x: {name=x;})` with the actual `self` and `x`.

To obtain the argument structure (`x: `), you need to call `argsWithSelf null` from the outside, because the real `self` doesn't exist yet.

Inside `makeExtensibleOptionType`, the real `self` already exists, and that's what `acc` is for - it passes all the arguments except `self` (`x: `).

> Can we use the existing tools provided by lib.fixedPoints this would probably reduce the local complexity

The most I can see with `lib.fixedPoints` is maybe somehow using `lib.fix` here.
But `recurseIntoArgs` would still be needed for the arguments. It's not certain that using `lib.fix` would simplify `makeExtensibleOptionType`.
