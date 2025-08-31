From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 14:32:17 +0000
Message-ID: <438686.rc2312493250@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312493250
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,22 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
> +This can happen implicitly by applying the suggestion, or explicitly by rejecting it.
> +
> +To make changes on commit structure and commit messages or apply simple suggestions, committers are encouraged to [checkout the PR](https://cli.github.com/manual/gh_pr_checkout) and push directly to the contributor's branch before merging.
> +Contributors should be given reasonable time to resolve those issues themselves before doing so.
> +If a contributor does not want committers to push to their branch, they must uncheck the "Allow edits and access to secrets by maintainers" box explicitly.
> +
> +> [!WARNING]
> +> Committers: Branches created via `gh pr checkout` can't be pushed with `--force-with-lease`, so do a sanity check before pushing.

I don't know if it's worth muddying the water and caveating this wording, but just for the record there are exceptions to this.

Specifically, if you have a remote configured for the repo/fork the PR's branch is on, then you usually _can_ `--force-with-lease` even when using `gh pr checkout`.

Typically, that'll only happen when the PR you're checking out has its branch on the main non-fork repo. Although it's plausible that you also use `gh pr checkout` to clone your own PRs occasionally, or even have remotes configured for some forks you commonly deal with.
