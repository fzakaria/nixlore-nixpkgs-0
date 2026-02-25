From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: get supported systems from the target branch
Date: Wed, 25 Feb 2026 22:26:23 +0000
Message-ID: <493997.c3962490534@nixpkgs.nixlore.dev>
In-Reply-To: <493997@nixpkgs.nixlore.dev>
References: <493997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493997#issuecomment-3962490534
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm haven't tested either, but: I suspect that pull-request-target.yml needs some love too. This would be because `pull_request_target` [no longer actually checks out the pull request's target branch](https://github.blog/changelog/2025-11-07-actions-pull_request_target-and-environment-branch-protections-changes/) -- it always checks out the default branch. (`actions/checkout` by default checks out `$GITHUB_SHA`.) So I worry that when prepare.js is run, it would run on master's version, and the JSON file would be from master as well.

If this is a problem, I think giving `actions/checkout` `ref: ${{ github.base_ref || 'master' }}` would fix it?
