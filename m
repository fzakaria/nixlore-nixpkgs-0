From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:40:41 +0000
Message-ID: <480141.rc2694656369@nixpkgs.nixlore.dev>
In-Reply-To: <480141.rc2694547307@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.rc2694547307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694656369
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -44,15 +45,38 @@ jobs:
> [...]
> +            echo "Please ensure only a single commit modifies ci/pinned.json for accurate version matrix evaluation."
> +            exit 1
> +          fi
> +
> +          PINNED_COMMIT=$(echo "$COMMITS" | head -n1)
> +          echo "pinnedCommit=$PINNED_COMMIT" >> "$GITHUB_OUTPUT"
> +          echo "Found pinned.json commit: $PINNED_COMMIT"
> +

I think we'd want to tackle this as a dedicated PR, that way:

1. _this_ PR can fully benefit from it, once merged
2. it can get the proper attention it deserves in review

> does this approach makes sense

I'm just going over it now, and reminding myself how the `eval / report` job works... Looks like a reasonable approach, thanks for implementing it!

Interesting that it has already resolved the issue, _without_ the workflow changes needing to be present on the target base branch already.

It'll be easier to review, merge, & backport, (etc) as a dedicated PR, but it _definitely_ makes sense to have developed/tested it here first.
