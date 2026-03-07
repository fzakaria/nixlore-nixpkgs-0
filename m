From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Sat, 07 Mar 2026 00:06:30 +0000
Message-ID: <495531.rc2898453951@nixpkgs.nixlore.dev>
In-Reply-To: <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2898453951
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
> @@ -0,0 +1,111 @@
> [...]
> +  return await execFile('git', args)
> +}
> +
> +/**
> + * Gets the SHA, subject and changed files for each commit in the given PR.
> + *
> + * Don't use GitHub API at all: the "list commits on PR" endpoint has a limit
> + * of 250 commits and doesn't return the changed files.

I know I pushed in this direction, but I'm also cautious of the performance cost of ditching GH API in the "typical" scenario. I was kinda hoping that GH API would include a "files" list in the commit payload. Sorry for not checking!

IIUC, every `git fetch` is relatively expensive. If we could fetch lazily, only when we actually _need_ more information about a commit, that may perform better for "good" PRs.

E.g., we could use the old strategy to get commit SHAs & summaries, then fetch only _suspicious_ commits (`git fetch --depth=1 origin SHA1 SHA2 SHA3`). In most cases, that'd mean not fetching at all. In other cases, we at least get to use `--depth=1`, since we know the exact commit objects to fetch.

---

I appreciate that adds complexity, and means we'd need to identify suspicious commits before confirming in an extra step...

Maybe we'll decide unconditionally fetching all PR commits for all PR events is fine. Personally don't feel confident making that call without more information on the performance/usage implications.
