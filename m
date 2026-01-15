From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 18:40:44 +0000
Message-ID: <480395.c3756333870@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#issuecomment-3756333870
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I assume there’s no way to fetch only history *since* the base commit?)

Git can't fetch a `base..head` range, but for PRs we can use the GH API:

1. `fetch-depth: 1`
2. Get the PR commit SHAs from the GitHub API:
   ```yml
   env:
     commits_url: ${{ github.event.pull_request.commits_url }}
   ```
   ```sh
   mapfile -t pr_commits < <(
     gh api "$commits_url" --paginate --jq '.[].sha'
   )
   ```
3. Fetch just those commits:
   ```sh
   git fetch origin "${pr_commits[@]}"
   ```
This fetches exactly the commits that belong to the PR, without pulling branch history.

At Nixpkgs' scale, I'd expect this to perform better than `fetch-depth: 0`.
