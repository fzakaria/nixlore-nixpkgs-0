From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Fri, 30 Oct 2026 03:00:11 +0000
Message-ID: <523712.c6513873549@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-6513873549
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn I think the mismatch really comes from the fact that we only have two escalation mechanisms:
1. CI can request changes from the _PR author_
2. Evaluation can request changes from the _end-user_

But we're lacking:

3. (something) can request changes from the _package maintainers_

Since we don't have 3., we need to either push the work of the package maintainers to the PR author (1.), which is what `nixpkgsInternalUseAllowed = false` does, or to the end users (2.), which is what `nixpkgsInternalUseAllowed = true` does.

While for the future I'd love something that implements 3.[^1], for now I propose the alternative of having another problem kind like `removal` called e.g. `removalTreewide`, but with `nixpkgsInternalUseAllowed = true`, so that while the default `removal` still notifies the PR author about dependents, they can also choose to use `removalTreewide` for cases where annotating all dependents is infeasible.

[^1]: E.g. by sending emails to maintainers with what they need to do, removing them from maintainers if they don't do it, and removing packages without maintainers (see https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md and https://github.com/NixOS/nixpkgs/pull/531180)

---

> a bug in the problems implementation preventing that (namely, that `nom-build -E 'let pkgs = import ./. { config.problems.matchers = [ { kind = "removal"; handler = "ignore"; } ]; }; in pkgs.gtk2'` doesn't actually silence any warnings when it's supposed to

That's expected behavior, see [the original RFC](https://github.com/NixOS/rfcs/blob/32c871cae67fec997c9af2bf15f4a9e41d885109/rfcs/0127-issues-warnings.md?plain=1#L105) and https://github.com/NixOS/nixpkgs/blob/d66a886bedab4858179def8a6ea8208411a2fdd7/doc/using/configuration.chapter.md?plain=1#L255-L256
