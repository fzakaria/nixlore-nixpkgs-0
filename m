From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/periodic-merge: update haskell-updates PR's base branch
Date: Sat, 23 May 2026 00:39:53 +0000
Message-ID: <523160.rc3291740642@nixpkgs.nixlore.dev>
In-Reply-To: <523160.patch.543917695099@nixpkgs.nixlore.dev>
References: <523160@nixpkgs.nixlore.dev> <523160.patch.543917695099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523160#discussion_r3291740642
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
> @@ -49,3 +49,32 @@ jobs:
> [...]
> +    needs: periodic-merge
> +    runs-on: ubuntu-slim
> +    steps:
> +      - name: Find PR and update target branch
> +        uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
> +        with:
> +          script: |
> +            // There can be a maximum of one open PR from the same branch anyway, so no need to paginate.

_Technically_ there can be multiple PRs from the same head branch if they target different branches... but there probably aren't enough to cause pagination to be necessary.
