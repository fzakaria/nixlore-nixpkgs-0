From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell: Fix relative imports to work with nix and lix
Date: Sun, 01 Nov 2026 11:46:14 +0000
Message-ID: <581707.c6557497541@nixpkgs.nixlore.dev>
In-Reply-To: <581707@nixpkgs.nixlore.dev>
References: <581707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581707#issuecomment-6557497541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are you also looking at the follow-up problem with the transitive-broken going wrong?
>
> I am just right now looking at that, yes.

I give up - again.

On my first attempt (https://github.com/NixOS/nixpkgs/pull/572089#discussion_r4239339352), I concluded that `<pkg>.meta.broken` behaves differently, whether `config.allowBroken` is enabled or not.

In my second attempt today, I discovered, that there seems to be a difference between packages using `meta.broken` directly and the new `meta.problems.broken`: The former has changed behavior as described above, the latter does not.

Observe:
- `config.allowBroken = false` (default), `haskellPackages.aasam.meta.broken == true`
- `config.allowBroken = true`, `haskellPackages.aasam.meta.broken == false` (this is the changed behavior after https://github.com/NixOS/nixpkgs/pull/557381)
- `config.allowBroken = false` (default), `gtk2.meta.broken == true`
- `config.allowBroken = true`, `gtk2.meta.broken == true`

`haskellPackages.aasam` uses `meta.broken` directly, like all other hackage packages. `gtk2` uses `meta.problems.broken`.

I think https://github.com/NixOS/nixpkgs/pull/557381 is just faulty.

There's probably a simple way to work around this, but I didn't immediately find it.
