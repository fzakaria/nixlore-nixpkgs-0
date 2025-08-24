From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Sun, 24 Aug 2025 10:17:27 +0000
Message-ID: <435596.c3217997006@nixpkgs.nixlore.dev>
In-Reply-To: <435596@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#issuecomment-3217997006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we exclude the `head_ref` if the PR's repo owner is the same as the workflow's repo owner (i.e. not a PR from a fork)?

No, that won't be enough. I tried this at first, but this would still break on staging-next, which includes commits from staging, but merges into master. For that case, the script would still suggest staging as the best fit.

I found no other way than to say "if merging between development branches, don't check", which is what I implemented as "only check if the head branch is WIP". Note that every branch that is not a development or channel branch is a WIP branch. That includes not only the `wip-` prefixed branches, but also all *other* branches in the nixpkgs repo (`revert-`, `backport-`, all those branches without special meaning, e.g `python-updates` now), but also *all* branches from forks (no matter the name).
