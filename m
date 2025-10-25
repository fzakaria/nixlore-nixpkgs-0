From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.aiotarfile: 0.5.1 -> 0.5.2
Date: Sat, 25 Oct 2025 08:49:57 +0000
Message-ID: <455330.c3446281879@nixpkgs.nixlore.dev>
In-Reply-To: <455330@nixpkgs.nixlore.dev>
References: <455330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455330#issuecomment-3446281879
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen this in other repos, too. I have no idea how GitHub decides to mark this a parent. Things I checked, so far:
- The first parent of this PR's [head commit](https://github.com/NixOS/nixpkgs/commit/0cbd15ae9c242f19fbe09469be3f39eb25685d2b) is https://github.com/NixOS/nixpkgs/commit/35b8d97d79ba8bbe6b4453c459176cbb614ceda7. :x:
- The first parent of the temporary merge commit in the CI run that opened the PR was 35b8d97d79ba8bbe6b4453c459176cbb614ceda7. :x:
- The first parent of the temporary merge commit that the API returns right now is https://github.com/NixOS/nixpkgs/commit/5abf96abe08d35f48489b8b8d627798d6d295c24. :x:
- The REST API does not return any information about that parent.

Observations:
- The very same issue is shown as parent for all PRs created by nixpkgs-ci to release-25.05, i.e. all automated backport - even for PRs created before that parent PR was merged.
- No PR is shown as parent for all manually created PRs to release-25.05, *except* #454871.
- I also see a parent PR (but a different one) for #452254, which merges into staging.
- I have not seen this for any PR targeting the default branch of a repo, yet.

This stuff is... odd to say the least.
