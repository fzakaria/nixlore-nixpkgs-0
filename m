From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-mdeditor: drop
Date: Sat, 02 May 2026 11:00:04 +0000
Message-ID: <515503.c4363640539@nixpkgs.nixlore.dev>
In-Reply-To: <515503@nixpkgs.nixlore.dev>
References: <515503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515503#issuecomment-4363640539
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also needs an alias in `pkgs/top-level/python-aliases.nix`.
> 
> Not sure what you mean by this?

When dropping a Python package, we typically add an alias for the dropped package in `python-aliases.nix` that throws when evaluated, see e.g. the changes in #502659. This is done to inform consumers of the removal. (A throw at eval time with a meaningful message is much more informative than the attribute simply not existing.)

> > mark the package as vulnerable now (both on unstable and on stable)
> 
> Makes sense. Can you point to a specific way of doing that? What do you mean by "both on unstable and on stable"; my PR just targets `master`

A package can be marked as vulnerable by setting [`meta.knownVulnerabilities`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-knownVulnerabilities). By "unstable" I'm referring to the `master` branch (which is routinely merged into the `*-unstable` branches), by "stable" I'm referring to the `release-25.11` branch (the current stable branch, which is routinely merged into the `*-25.11` branches). See [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/4f5227c3cd154525a0ccd7de1fe1fb697d5e03d0/CONTRIBUTING.md#flow-of-merged-pull-requests) for more info on the flow of merged PRs.

Also note that we have a [process for backporting changes](https://github.com/NixOS/nixpkgs/blob/4f5227c3cd154525a0ccd7de1fe1fb697d5e03d0/CONTRIBUTING.md#how-to-backport-pull-requests) (i.e., making changes on `release-25.11` that were also made on `master`), so the easiest way to mark this package as vulnerable on both unstable and stable branches would be to

- Open a PR setting `meta.knownVulnerabilities` against `master`
- Once that PR has been merged, add the [backport release-25.11](https://github.com/NixOS/nixpkgs/labels?q=backport) label to the PR and a GitHub Action will open a new PR with the same changes against `release-25.11` after a few minutes.
