From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider auditing pushes to PR branches in CI
Date: Mon, 27 Apr 2026 05:27:04 +0000
Message-ID: <513833.c4324395462@nixpkgs.nixlore.dev>
In-Reply-To: <513833@nixpkgs.nixlore.dev>
References: <513833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513833#issuecomment-4324395462
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> As far as I'm aware [...] there isn't a good way (that I know of) to get the PR from a merge queue event.

You can use the search endpoint and [query for commit hashes](https://docs.github.com/en/search-github/searching-on-github/searching-issues-and-pull-requests#search-by-commit-sha).

I'm unsure whether a SHA-hash search can also return false positives, such as PRs that _reference_ the commit. Maybe we'd need to make a second request (per result) [getting the PR's commits](https://docs.github.com/en/rest/pulls/pulls#list-commits-on-a-pull-request)?

The search endpoint also has [its own ratelimit](https://docs.github.com/en/rest/search/search#rate-limit) (30/min), separate from other endpoints.
