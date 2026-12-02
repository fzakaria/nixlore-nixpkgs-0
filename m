From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Wed, 02 Dec 2026 13:53:35 +0000
Message-ID: <523712.c7347631608@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-7347631608
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so sorry, this feel out of our notifications and we completely forgot to respond.

> But we're lacking:
>
> 3\. (something) can request changes from the _package maintainers_

we think this is only *somewhat* true. sometimes the maintainers are not particularly active, *or* the people who are best equipped to maintain the package aren't in the list, so we're still failing to reach the people we need to reach. we do appreciate the ideas in the footnote; we certainly need to do some of these things as a matter of maintainability and it'd help move towards solving the issues around our maintainer lists at the root. so in the long-term, we certainly agree with you, but i do think eval warnings are the best way to surface errors to consumers in the wild today. (i don't think we're disagreeing on that, but we figured we'd say it explicitly.)


> While for the future I'd love something that implements 3.[1](#user-content-fn-1-37a98880845ebcb65fb50b78c1de20a4), for now I propose the alternative of having another problem kind like `removal` called e.g. `removalTreewide`, but with `nixpkgsInternalUseAllowed = true`, so that while the default `removal` still notifies the PR author about dependents, they can also choose to use `removalTreewide` for cases where annotating all dependents is infeasible.

we think that's quite reasonable. we'll try to put a pr together in the next few days.

> > a bug in the problems implementation preventing that (namely, that `nom-build -E 'let pkgs = import ./. { config.problems.matchers = [ { kind = "removal"; handler = "ignore"; } ]; }; in pkgs.gtk2'` doesn't actually silence any warnings when it's supposed to
> 
> That's expected behavior, see [the original RFC](https://github.com/NixOS/rfcs/blob/32c871cae67fec997c9af2bf15f4a9e41d885109/rfcs/0127-issues-warnings.md?plain=1#L105) and
> 
> https://github.com/NixOS/nixpkgs/blob/d66a886bedab4858179def8a6ea8208411a2fdd7/doc/using/configuration.chapter.md?plain=1#L255-L256

hrm. that feels… odd? is there no mechanism to override those warnings? it seems a bit odd to have warnings that folks can't always immediately action and *also* can't disable trivially. doing it per-package is not particularly satisfying either.
