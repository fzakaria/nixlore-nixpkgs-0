From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sun, 26 Jul 2026 12:24:52 +0000
Message-ID: <544831.c5083454141@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5083454141
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, I think we're mostly on the same page now

> I would be in support of preserving the existing implementation with something like a package argument

Making `useFHSEnv = false` select the existing `autoPatchelf` derivation would preserve it as a usable alternative. I was already in favor of keeping that implementation available; my remaining disagreement is about making FHS the default immediately

This is more than an internal refactor. `buildFHSEnv` produces an outer launcher which [runs the application through `bubblewrap`](https://github.com/NixOS/nixpkgs/blob/324c1103d8fb903c945f0564a6be22993191c419/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L294-L338), and top-level `overrideAttrs` therefore applies to that outer derivation instead of the application. Those are meaningful changes to the Linux package interface and runtime

I still prefer introducing `discord-fhs` first as a rollout mechanism, not a permanent fork. It can become `discord` later if that works well. I'd like the other maintainers' opinions on that too

> To be clear, I do personally see it as a bug [...]

I understand calling it a bug from the user's perspective, but I still think that description is imprecise here. Discord [deliberately disables Krisp](https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1320781446) when validation against the running executable fails, and the current `autoPatchelf` package changes that executable

FHS removes the limitation by leaving the executable unmodified, but it does so by replacing the Linux runtime packaging. That is why I don't think describing this simply as "fixing a bug" settles whether FHS should immediately become the default

I only referenced #506089 because it removed the same limitation without replacing the runtime packaging. Its implementation follows Discord internals that could change, but that was a maintenance concern rather than an existing failure, and I still use it in my own project. I also don't see its potential ToS concern as meaningfully different from the other optional client modifications already exposed by this package, especially since it narrowly restores Krisp and does not unlock paid functionality. I'm not proposing that approach again here

> I'm pretty sure passthru is intentionally unaffected by overrides

Not quite. [`overrideAttrs` merges the replacement attributes over the previous `mkDerivation` attributes](https://github.com/NixOS/nixpkgs/blob/324c1103d8fb903c945f0564a6be22993191c419/pkgs/stdenv/generic/make-derivation.nix#L243-L305). Attributes which are not replaced are retained, including `passthru`, but `passthru` itself can be overridden

On Darwin, the replacement application is created from `pkgs.discord.unwrapped.overrideAttrs`, so it retains the original application's `passthru.unwrapped`. The wrapper then returns that replacement directly, meaning nothing reconstructs `passthru` with the newly selected application

This is the test I used:

```nix
addMarker = package: marker:
  package.overrideAttrs (old: {
    postFixup = (old.postFixup or "") + ''
      touch "$out/${marker}"
    '';
  });

first = pkgs.discord.override {
  unwrapped = addMarker pkgs.discord.unwrapped "first";
};

second = first.override {
  unwrapped = addMarker first.unwrapped "second";
};
```

On Linux, `second.unwrapped` contains both markers. On Darwin, it only contains `second`, because `first.unwrapped` points back to the original derivation rather than the application selected by the first override

A minimal outer derivation on Darwin sounds like the cleanest fix. It would give the package a distinct outer object whose `passthru.unwrapped` can consistently point to the selected application without creating a self-reference

> I also believe you can chain overrides by doing something like this

That can be made to work, but there are two issues with the example

First, this:

```nix
prev: {
  let
    ...
  in
    ...
}
```

does not parse. It needs to be:

```nix
prev:
let
  ...
in
{
  ...
}
```

Second, the [`override` callback receives the previous package-function arguments](https://github.com/NixOS/nixpkgs/blob/324c1103d8fb903c945f0564a6be22993191c419/doc/using/overrides.chapter.md#L7-L50). `lib.makeOverridable` [re-calls the function by merging the callback result into those original arguments](https://github.com/NixOS/nixpkgs/blob/324c1103d8fb903c945f0564a6be22993191c419/lib/customisation.nix#L151-L191). Because `unwrapped` originally used its default rather than being supplied as an argument, it is absent from the first `prev`

The working version therefore needs:

```nix
prevUnwrapped =
  if (prev.unwrapped or null) != null then
    prev.unwrapped
  else
    pkgs.discord.unwrapped;
```

I tested that corrected version on Linux and Darwin and it does chain. It works because the next `override` callback remembers the explicitly supplied `unwrapped` argument, but it still works around the stale `first.unwrapped` rather than fixing it. I would prefer the outer Darwin wrapper
