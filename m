From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sat, 01 Nov 2025 19:28:26 +0000
Message-ID: <451324.c3476720712@nixpkgs.nixlore.dev>
In-Reply-To: <451324@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#issuecomment-3476720712
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Some input from a first discussion with \@NixOS/nixpkgs-core:
> - Should we add additional checks on top of just checking the author as `nixpkgs-ci`? For example checking for the head branch to be `backport-*`.

I guess this begs the question: do we want to allow merging backports specifically, or any PR created via automation. Non-backport examples may include things like the GitHub team sync. I'm sure other automated PRs will be added in the future, too.

I think most PRs opened by CI should be eligible for anyone to merge, but it does mean we'd have to consider non-committers whenever we add new pr-opening automations.

> - We might want to turn the checkbox in the backport PR template into just a bold hint - because regular maintainers will never be able to check it.

I don't think the checkox is critical; if someone wants to check it to explicitly demonstrate that they consider it eligible for release, that's great. But if they've _merged_ the PR then that (hopefully) implies they consider it eligible for release, regardless of whether they bothered (or are able to) check the box.

If we really want to be explicit about it, we could require people to _review_ the backport and use that as a place to state "this is eligible for release". Since even non-committers can review.
