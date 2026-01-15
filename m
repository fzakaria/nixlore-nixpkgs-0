From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:10:45 +0000
Message-ID: <480141.rc2694547307@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694547307
X-GitHub-Login: dyegoaurelio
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

@MattSturgeon I know there are some lint issues with this commit, but does this approach makes sense, or should we just split the diff into two prs (one for the ci/pinned and another one for the treewide nixfmt)?
