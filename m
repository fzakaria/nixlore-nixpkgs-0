From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulumi:_3.253.0_=E2=86=92_3.255.0?=
Date: Thu, 30 Jul 2026 11:25:14 +0000
Message-ID: <547072.c5130224964@nixpkgs.nixlore.dev>
In-Reply-To: <547072@nixpkgs.nixlore.dev>
References: <547072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547072#issuecomment-5130224964
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why only use the maintainer team for these specific plugins instead of all of them?

Because those are the ones which are shipped as part of upstream Pulumi, and use the same `src` and `version` attributes, so they can only be updated together.  Since they are tightly-coupled with the `pulumi` drv, they'd benefit from common maintainership.

To be clear, I'm not necessarily opposed to widening the team's scope, but I figured it's easier to start with a minimal core of derivations, and see over time which other drvs could benefit from team maintainership.

> You mentioned something about `by: package-maintainer`, but why is that desirable?

In short, that's a tag which is automatically set on PRs which only (directly) change drvs which are maintained by the PR's author.  Having a team should ensure the automation can consistently flag this, so:
- nixpkgs committers may be more inclined to review and/or merge a PR which has been authored by the drv maintainer, especially if said committer isn't a subject-matter expert; (e.g. someone who isn't an expert on the Pulumi packaging specifically)
- you [can merge][merge-bot] the automated update bot's PR (@r-ryantm) for your own drvs, without needing to be a nixpkgs committer.

[merge-bot]: https://github.com/NixOS/nixpkgs-merge-bot
