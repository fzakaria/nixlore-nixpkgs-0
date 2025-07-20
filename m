From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sun, 20 Jul 2025 09:32:10 +0000
Message-ID: <426645.rc2217721138@nixpkgs.nixlore.dev>
In-Reply-To: <426645.rc2217328386@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev> <426645.rc2217328386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#discussion_r2217721138
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -70,82 +73,84 @@ let
> [...]
> -      cp -R "$d/lib" "$out/lib/elixir/$d"
> -    done
> -  '';
> +if !config.allowAliases && !bothAssert then
> +  # Don't throw without aliases to not break CI.
> +  null
> +else
> +  assert assertMsg bothAssert compatibilityMsg;

I assume you mean #426642. There is a difference for that: These packages have an unfree license and are filtered out by CI that way. Thus, the lazy throw will never happen.

To achieve the same here, we'd need to mark these packages as `meta.broken`. But that defeats the point of having these throws in the first place: They are a mechanism to work around the fact that `meta.broken` is boolean only and doesn't allow to communicate a *reason* for this brokenness.

The solution to this is `meta.problems` as mentioned [above](https://github.com/NixOS/nixpkgs/pull/426645#issuecomment-3092355006).

So no, the lazy throw approach will not work here.

> they are not the same! that's my point! why are they different?

I looked into this a bit. At first glance it seems possible to move the `throw` in `androidndk-pkgs` to the top, right after the else, too. But it becomes more complicated: There are two different error messages thrown, depending on the specific case. We can't unify these without losing information. I played this through: These multiple throws won't work well with a helper function like this (which I assume you roughly have in mind):

```nix
lib.assertIf config.allowAliases
  bothAssert compatibilityMsg
    stdenv.mkDerivation {
    ...
```

At this stage, I'd rather defer the implementation of helper functions to later. That's because #426629 lists *many* similar problems for other platforms - and I assume there are other special cases to deal with. So it would probably be better to implement this ad-hoc if-else pattern a bit more often and then see which other cases come up, before simplifying. Although, it's arguably also a good idea to implement `meta.problems` first, before spending more time on this - maybe a lot of these cases already go away that way.
