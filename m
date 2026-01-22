From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Thu, 22 Jan 2026 08:47:07 +0000
Message-ID: <481205.c3783232360@nixpkgs.nixlore.dev>
In-Reply-To: <481205@nixpkgs.nixlore.dev>
References: <481205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205#issuecomment-3783232360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice feature!

One thing that I noted on a manual backport PR in https://github.com/NixOS/nixpkgs/pull/482601:

- The first push triggered a regular review comment due to conflict solving.
- Then, there was a second push to add a mass-rebuild commit (pillow). This caused *the first review to be replaced*.

This is a problem, because the author is not notified about the edited comment, so they don't realize there's a(nother) problem.

I think the comments for mass rebuild checks and commit checks should be entirely separate, so that they don't overwrite each other.

I also noticed that labels won't be set for PRs which have the mass-rebuild-review-comment. This is unfortunate.

---

Edit: Also note the edit history on https://github.com/NixOS/nixpkgs/pull/482601#pullrequestreview-3691206192 - the two jobs are editing this comment back and forth! :D
