From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add better ways of handling/changing `nix` implementations
Date: Mon, 25 Aug 2025 23:44:27 +0000
Message-ID: <436936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436936
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> Because this is also inconsistent and confusing:
> - When I say "Nix", I am referring to the repository hosted at `NixOS/nix`
> - When I say `nix`, I am referring to the a generic `nix` binary implementation

## The Problem

Over the last year(s), the community has grown a fair bit and with it, new implementations of `nix` itself have sprung up. This has introduced a problem we haven't really had before: many users in Nixpkgs now want to switch out their `nix`. So how can they do that?

## Current Solutions

I've seen three main ways:

- Set `nix.package` in NixOS/home-manager
  - This (mostly) only changes the default `nix` in your `$PATH`
  - Some programs will respect this, some (most?) won't
  - It avoids rebuilds(!!)
- Overlay `nix`
  - This is the primary approach taken in [lix-project/nixos-module](https://git.lix.systems/lix-project/nixos-module)
  - It's a bit of a force brute method, and can (and has) cause(d) issues with software that uses some of the newer APIs introduced by Nix that aren't present in Lix
  - Vastly improved by introducing the alias `nixForLinking`, which allowed packages to specifically depend on the Nix C API not present in Lix
  - Causes rebuilds(!!)
- Overriding packages
  - Sorta a middleground between both of the above?
  - Inconsistent, as some packages won't take in `nix` as an input
  - Nice for fine-grained control, or patching the effects of the above overlay

## Issues With Them

IMO, much of the above boils down to a question of what exactly is `nix`?

By the pure Nixpkgs definition, it's the latest "stable" version of Nix. This implies that programs which depend on it currently have compatibility with at least v2.28 of Nix

https://github.com/NixOS/nixpkgs/blob/86eba14c1a25b6f54b64121ce2bf599a261a193d/pkgs/top-level/all-packages.nix#L15136

Some packages - even in Nixpkgs itself - make different assumptions though. Namely:

- `nix` is a generic implementation of `nix`
- `nix` is something that's already present in the environment and doesn't need to be listed

These three definitions of what `nix` is and how it's meant to be used create a good amount of inconsistency and confusion. Packagers/developers for example now have to ask questions like if they need to test against other implementations for compatibility, if they need to pin to a specific implementation/version, or if they should even include a `nix` input at all. Likewise, users are faced with multiple, distinct ways of replacing their `nix` implementation that might not replace it everywhere reasonable, could directly break some packages, or isn't possible outside of manipulating `$PATH`

## Better Solutions?

The main point of this issue is to encourage discussion on how to better solve the above, and make it easy enough for most users of Nixpkgs/NixOS to override the version or implementation of `nix` they're using.

An idea I had was to make a more generic `nix` alias (similar to `nixForLinking`) that implies the use of features compatible with Nix 2.18 - as these are mostly shared between Lix and Nix. Most packages could then probably use this `nixGeneric` (placeholder name 😉) in the same way they use `nix` now, hopefully after they've tested for compatibility. This would give `nix` implementation upstreams a nice override target, developers and packagers and nice way to express generic compatibility support, and avoid the pitfalls of not including a `nix` input at all

An alternative would of course be to just document `nix` itself as the "generic implementation", but I think that'd be slightly more breaking and put less emphasis on packagers actually testing to make sure they can use a generic implementation

Regardless, I would really love to find a more consistent and document-able solution to all this here :)

## Related work

https://github.com/NixOS/nixpkgs/pull/384099
https://github.com/NixOS/nixpkgs/pull/391402
https://github.com/NixOS/nixpkgs/pull/396601
https://github.com/NixOS/nixpkgs/pull/396442
https://github.com/NixOS/nixpkgs/pull/433617
https://github.com/NixOS/nixpkgs/pull/436447

[Upstream Nix overlay](https://github.com/NixOS/nix/blob/c1e2396d58cfb62d92a3bcf91a5bc4c95ba70609/flake.nix#L299-L306)
[Upstream Lix overlay](https://git.lix.systems/lix-project/nixos-module/src/branch/main/overlay.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436936
