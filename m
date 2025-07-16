From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 16:59:53 +0000
Message-ID: <425831.rc2210984957@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2210942049@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2210942049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2210984957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> -
> -[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
> -[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
> +- Tested:
> +  - [ ] [NixOS test][1] in [nixos/tests][2]
> +  - [ ] [package tests][3] at `passthru.tests`
> +  - [ ] tests in [lib/tests][4] or [pkgs/test][5] for functions and "core" functionality
> +- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage][7].

Uhm, `staging` is actually the thing that worried me the most - I was thinking about adding an *exception* for that. That's because you will get *a lot* of rebuilds that way - surely not something that first-time contributors should accidentally run into.

Seeing a `nixpkgs-review` (or nowadays even better `nixpkgs-review-gha` across all platforms) is one of *the* best ways to get early feedback for a contributor about problems in other packages that they are causing downstream or on other platforms. I think this should be a hard requirement.

I mean.. the only reason we don't do this in CI is because we can't afford the resources for ~staging~building. Thus, it's *very* important, but we must offload it to resources controlled by the author.
