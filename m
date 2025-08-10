From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:07:38 +0000
Message-ID: <428076.c3172520742@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3172520742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have **not** compared full nixpkgs to Nix 2.3, yet.
>
> I have tried to do this now: It's not easily possible, if at all.
>
> Nix 2.3's nix-env / nix-instantiate does not support:
>
>     * `--option eval-system`, thus we'd have to run this eval on 4 different GitHub actions runners instead of `ubuntu-24.04-arm`. This is not going to work well, especially for darwin.
>
>     * `--out-path` + `--json` - that was only implemented in 2.6: [NixOS/nix@6525761](https://github.com/NixOS/nix/commit/65257614ea77437a75447c3b5936f240e581ede9) - we'd need to rewrite the script to not produce and consume JSON anymore.
>
>     * `--option restrict-eval true` + `-I <path-to-nixpkgs>` behaves differently and just throws an error the way we use it for the attrpaths step right now. We could remove this for an initial verification, but not keep it that way, I think.
>
>
> It would require significant changes to our Eval workflow to even be _able_ to run it with Nix 2.3. And then we'd still need to get it from somewhere, if it's not available from within the pinned nixpkgs we have.
>
> This does not mean that Nixpkgs actually evals differently, far from it - but the tooling we have just doesn't allow checking it.
>
> With the exceptions mentioned in [#428076 (comment)](https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3169049246) Nixpkgs currently still evaluates the same with the different Lix and Nix versions available in `pkgs`. We can keep validating this with the ratchet-style workflow that I will open a PR for soon. (Edit: #427724)
>
> TLDR for this PR:
>
>     * Nix 2.3 is not supposed to be used by users, thus the package itself can be removed.
>
>     * We can only validate Nixpkgs evaluating properly with Nix 2.3 with a lot of work for the various reasons outlined above and earlier in this PR.
>
>     * Raising minver to 2.18 should not be a practical problem for any upgrades: NixOS 23.11 was already on Nix 2.18 by default. If somebody was still running something older and would like to update, they can do that step by step.
>
>     * The theoretical concern whether we are actually testing minver or not is not worsened by this PR at all, in fact the opposite is true: The gap between what we currently test and what minver is at, is narrowing with this PR.
>
>
> At this point we should just call it a day and merge this PR.
>
> We can then still discuss in a follow up:
>
>     * Do we want to keep or replace the concept of "minver"?
>
>     * If we keep "minver": Do we need to Eval _with the exact minimum version_, at least sometimes?
>
>
> **Barring objections, I'd like to merge this PR within the next week.** If you, the reader, would like to object, feel free to downvote this comment for quick feedback, but please eventually elaborate on:
>
>     * What exactly you're objecting to and
>
>     * What you're proposing to do instead and
>
>     * Whether you'd be ready to implement your proposal yourself or not.

Sounds good.
