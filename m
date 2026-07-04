From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Sat, 04 Jul 2026 01:45:48 +0000
Message-ID: <538143.c4880221661@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#issuecomment-4880221661
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > passthru definitely shouldn't warn in this case IMO
> 
> But the whole point of this function is to warn except for `nix search`, right?

`warnOnInstantiate`'s name does not say this. Nor do its docs; its summary is currently:

> Wrap a derivation such that instantiating it produces a warning.

Although the existing docs mentioned `nix search` in an illustrative example, treating that as the sole exception changes the function's contract from "warn on instantiate" to "warn on everything except search".

---

> Perhaps there's a secondary demand for a _"warn on any kind of use, except nix search metadata"_ function? (Which to me seems unrelated to instantiation)

I'd suggest that if the current behaviour is actually intended in (some) cases, then we ought to move the current implementation to an appropriately named function, with accurate docs.

Some name candidates could include: `warnExceptMeta`, `warnExceptSearch`, `warnPackageDeprecated`...
