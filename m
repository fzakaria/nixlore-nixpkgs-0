From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 04 Oct 2025 09:20:27 +0000
Message-ID: <447536.c3368063408@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#issuecomment-3368063408
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should split the various fixes outside of lib/ into a seperate pr.

You're right.
I think the commits in this PR can be divided into:
1. Introducing the extensibility
2. Using `self` in `defaultFunctor` + updating deprecated usages in `lib/types.nix` (around 7 cases)
3. Refactoring all types in `lib/types.nix`
4. Refactoring all types in `nixos/modules`

Do you want only items 1-3 to stay in this PR, and move item 4 into a separate one?

> Do we want to use an overlay system for types?

I think that’s the best and most proven option.

> If yes: we should reduce the complexity of "makeExtensibleOptionType"

Hmm, `makeExtensibleOptionType` is a copy of `makeExtensible`, but its `.extend` also applies the overlays to `__uncall__`.

The only potential improvement I can see is to get rid of
```nix
// lib.optionalAttrs (!(f self' (rattrs self') ? __uncall__)) {
```

However, that's currently needed so that if an overlay redefines `__uncall__`, it's allowed to do so.
Still, I don't really see any clear use cases for this. It's more of an internal mechanism for unusual edge cases. Normally, doing
```nix
// { __uncall__ = ...; }
```
to override it directly isn't a good idea, since that bypasses the extension system and doesn't update `__unfix__`.

Edit: I don't see any clear reason to keep the ability to set or override `__uncall__`, at least because `__unfix__` doesn't have this. What are your thoughts?
