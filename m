From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 03 Mar 2026 21:34:55 +0000
Message-ID: <454333.c3993675667@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3993675667
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i demonstrated which data can get extracted with this patch some time ago: [#421125 (comment)](https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3389895319)

Thank you, it's very helpful to have a concrete example to talk about.

As you know (but repeating for new readers), the main current use case for purls is SBOMs, and there are two general techniques for extracting the dependency relationships from nix trees: evaluating the the nix sources 'in nix', and parsing the `drv`s from the nix store. Both have their downsides: evaluating 'in nix' currently makes some subtrees unreachable due to https://github.com/NixOS/nix/issues/4677 , while parsing `drv` files misses useful information from the `meta` fields until something like https://github.com/NixOS/nixpkgs/pull/420575 or https://github.com/NixOS/nixpkgs/pull/466932 would happen.

AFAICT "the jury is still out" on which approach we will land on. Until that time, I think we should not yet merge this PR as-is, as its complex/controversial bits (the propagation between meta and src.meta) only seem useful/necessary for the 'in nix' approach. If we'd land on the drv parsing approach, this propagation is not necessary: I made a small PoC showing that at https://codeberg.org/raboof/nix-build-sbom/src/branch/purl-experiment . Of course that PoC is horrible for several reasons, I'm definitely not suggesting anyone should use that directly, but it does show there are approaches where it's possible to derive purls without having the meta propagation - so it might be premature to introduce it.

The introduction of `meta.identifiers.purl`/`meta.identifiers.purls`/`drv.src.meta.identifiers.v1.purl`(`s`) in this PR seems more directly useful: for example, for `python312Packages.pixelmatch` we currently infer something like `pkg:generic/pixelmatch-py?vcs_url=https://github.com/whtsky/pixelmatch-py.git@v0.3.0` or `pkg:github/whtsky/pixelmatch-py@v0.3.0` as purl, while in fact `pkgs:pypi/pixelmatch:0.3.0` would be more accurate. I don't think that information can currently be reasonably inferred, and IMHO it would be great if we could encode that knowledge in `meta`. This would benefit us immediately for nix-eval-based construction of SBOMs, and also for `drv`-based construction once we land on a way to expose `meta` to such tools.

(I have not digested the design decisions of that part of this PR, but it seems to me it might help to discuss those changes in isolation in their own PR, which we might be able to merge more quickly?)
