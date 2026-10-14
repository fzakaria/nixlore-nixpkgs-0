From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Wed, 14 Oct 2026 21:01:56 +0000
Message-ID: <569770.c6178419032@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6178419032
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package v2 separately at first so users can test it side-by-side with v1

We generally avoid having multiple variants of packages in Nixpkgs unless it is absolutely necessary; typically when many packages need to depend on different versions of a dependency we will consider maintaining those versions alongside each other.

For leaf packages with little-to-no dependents, we prefer to have one canonical version packaged. This is much easier to maintain, and also less work for Hydra to build.

If end-users need a particular version, they can:
1. Pin multiple Nixpkgs revisions to use an old revision's package
2. Override the package's `version` and `src` attrs, assuming the rest of the derivation is compatible
3. Vendor the old package themselves, outside of Nixpkgs

---

I can see the argument for having multiple packages when a new (unstable) version is available upstream, and that would have been enough for me to _consider_ merging a `_v2` package. But I also would've been implicitly signing up to help with the eventual deprecations and renames when we eventually drop `_v1` and rename `_v2` back to just `opencode`.

If upstream is now recommending people use v2, then we should **just update the main package** to v2.

---

As v2 is a breaking change, be aware of the [Nixpkgs 26.11 feature freeze timeline](https://github.com/NixOS/nixpkgs/issues/567960); if this doesn't land in the next week and a half, it will need to target 27.05:
> - 2026-10-12 Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
> - 2026-10-26 Restrict all breaking changes
