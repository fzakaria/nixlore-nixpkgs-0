From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/periodic-merge: update haskell-updates PR's base branch
Date: Sun, 24 May 2026 22:01:27 +0000
Message-ID: <523160.rc3295375850@nixpkgs.nixlore.dev>
In-Reply-To: <523160.rc3295355244@nixpkgs.nixlore.dev>
References: <523160@nixpkgs.nixlore.dev> <523160.rc3295355244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523160#discussion_r3295375850
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
> @@ -49,3 +49,34 @@ jobs:
> [...]
> +          script: |
> +            // There will at most be a single haskell-updates PR anyway, so no need to paginate.
> +            await Promise.all(
> +              (
> +                await github.rest.pulls.list({
> +                  ...context.repo,
> +                  state: 'open',
> +                  head: `${context.owner}:haskell-updates`,

Yeah, that's right. This would return an empty API response that way.

That means... my test must have also been inconclusive. The workflow did at least not throw an error, but I probably did not test whether the branch was reset at all. Odd, my test PR did not show any of the merged-in commits. hmmm
