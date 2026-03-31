From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-rebase: add -f to the filter-branch invocation
Date: Tue, 31 Mar 2026 19:06:33 +0000
Message-ID: <432514.rc3017792293@nixpkgs.nixlore.dev>
In-Reply-To: <432514.patch.b5f59f805bda@nixpkgs.nixlore.dev>
References: <432514@nixpkgs.nixlore.dev> <432514.patch.b5f59f805bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432514#discussion_r3017792293
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/auto-rebase/run.sh b/maintainers/scripts/auto-rebase/run.sh
> @@ -45,7 +45,7 @@ for line in "${autoLines[@]}"; do
>      #   commit is unchanged. This is why the following is also necessary:
>      # - The tree filter runs the command on each of our own commits,
>      #   effectively reapplying it.
> -    FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch \
> +    FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch -f \

Personally I'd prefer to use verbose CLI flags in script sources, as they add additional self-documenting context.

```suggestion
    FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch --force \
```
