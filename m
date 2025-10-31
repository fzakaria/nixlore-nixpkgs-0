From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/eval: upload maintainer list of all packages as artifact
Date: Fri, 31 Oct 2025 11:00:23 +0000
Message-ID: <456965.c3472529258@nixpkgs.nixlore.dev>
In-Reply-To: <456965@nixpkgs.nixlore.dev>
References: <456965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456965#issuecomment-3472529258
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Asking for all the meta information is going to make our Nix evaluation stats rise a lot.

I would expect these to show up in the Test / PR workflow already: https://github.com/NixOS/nixpkgs/actions/runs/18969147016?pr=456965#summary-54172843200 - but it doesn't look like there are huge changes.

> 2\. The way that the maintainers list is threaded through the process (eval chunk -> jq -> nixpkgs-eval-$system -> combined-eval -> Nix eval for diff.nix -> writeText -> cp) is really convoluted.
> 
> If we were optimizing this, we should apply the `.githubId` filter at the earliest step, in the chunk, and then use that for the maintainers later. It's not at all clear _why_ we're delaying that processing til later.

Right, if we only consider the maintainer case, we should do that as early as possible, that's true. I would like to extend this to do diffs of `meta` soon, though. This will help with all the big refactors for meta stuff, for example the `with lib` things.

This means I want the *full* meta to be available in the `diff` step. That's why I put the extraction of maintainer data in there.

Also note that there is a small mistake in the flow you described there: The `diff` is done before `combine`.

So we do:
- eval chunk `--meta`
- nixpkgs-eval-system `jq`
- diff nix eval
- combine maintainers (so that we get maintainers for all darwin-only and linux-only packages)
- upload
