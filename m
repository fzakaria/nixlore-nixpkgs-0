From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 19:15:19 +0000
Message-ID: <425831.rc2211340410@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2210942049@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2210942049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2211340410
X-GitHub-Login: MattSturgeon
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

> I don't think `nixpkgs-review` is very helpful.

I strongly disagree.

Nixpkgs' CI checks which packages produce a different derivation because of the PR, but it doesn't check that any of those derivations actually build. This is what nixpkgs-review is for; checking that the affected derivations still build.

Too often I come across PRs that broke packages but were merged anyway, because no one thought to check something like nixpkgs-review.

---

Sidenote: in addition to the eval CI that checks which packages are modified, there is also the ofgorg CI that checks a few specific derivations build. However, the packages checked by ofborg are determined by parsing the commit message, **not** by checking the list of affected packages.

Even then, few committers actually wait for ofborg to finish, because it sometimes takes a long time for the queued builds to actually start.
