From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Thu, 15 Jan 2026 16:47:49 +0000
Message-ID: <444257.c3755837785@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3755837785
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW: there is some effort here to support Rocq stuff, e.g. https://github.com/NixOS/nixpkgs/pull/444257/changes#diff-f871e8da6b098cacf1b1a880764f3a09240936060c950f4a794eec3796f533ebR30.

Yes, I've reviewed the code, but I was rather talking about the presence of the new function within `coqPackages.coq` vs `rocqPackages.rocq-core`.

> When I first looked at this, I was confused at the state of the Coq/Rocq transition. For example, `pkgs/top-level/coq-packages.nix` actually imports various `rocqPackages`, and defines things like `coqPackages_9_0` in terms of `rocqPackages_9_0`. Since the default `coq` is actually `coq_9_0`, doing `coq.withPackages` currently does employ `rocqPackages`, right?

There is a logic behind this, but since there is no documentation, it's not easy to grasp if you are not in the loop:

The logic is the same one as in the (official) opam repo for Rocq, i.e., `coq` is just a wrapper around `rocq-core` which provides compatibility binaries. Any package in the Rocq ecosystem that still requires the compatibility binaries should be in `coqPackages` as opposed to `rocqPackages` (in opam, it should start with `coq-` instead of `rocq-`). But the consequence of this is that `coqPackages` is always going to be a superset of `rocqPackages`. Furthermore, there is a difference between opam and Nix. In opam, any transitive dependency pollutes your environment: as long as one of your dependencies require the compatibility binaries, then you will get them in your environment. In Nix, this is not the case, so maybe having made this distinction between `coqPackages` and `rocqPackages` didn't really make sense in the end.

> There is currently nothing in the Nixpkgs manual about Rocq, only Coq.

Yes, that's really unfortunate.

> There is no top-level `rocq` attribute; only `rocq-core`. So presumably we'd have to add one if we wanted to add `rocq.withPackages`?

I very strongly opposed the addition of a `rocq` attribute, and this is what led to the current situation. The logic is to follow the official recommendations (also implemented in opam) which are:

- the official full name is the Rocq Prover, not Rocq,
- the packages should be the following: `rocq-core` which is just the Rocq binaries (and the minimal `Corelib`), `rocq-prover` which is `rocq-core` + `stdlib`.

So probably, we shouldn't have exposed `rocq-core` at toplevel at all. Furthermore, your work should eventually enable to provide a proper `rocq-prover` package, defined as `rocqPackages.rocq-core.withPackages (p: [ p.stdlib ])`. This is what I was talking about in [this comment](https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3501102084).

> I don't know what the plan is, but it appears that `coq`/`coqPackages` currently continue to represent the Coq ecosystem up through version 9.1. And perhaps all we need migration-wise is an alias that defines `rocq` = `coq`?

I hope that it is now clearer from my explanation above why this is not what we need.
