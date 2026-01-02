From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Fri, 02 Jan 2026 17:17:51 +0000
Message-ID: <475582.c3705843208@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3705843208
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Updates provided by r-ryantm can appear fast, but that's not a guarantee and with browsers we need to ship them fast consistently.
> > The migration path for existing users would be the librewolf source package, that currently has two committers.
> 
> Which as mentioned above, is not getting updated on-time despite having two committers. 1-2 weeks or longer for a version bump is not what I would consider "consistently fast", especially for a browser, and they are also relying on r-ryantm or non-maintainers.

I ended up proposing #471969 because:
* the package was outdated with 0 interactions on the PR after the report of a crash during a test
* the previous discussion in #416711 seemed to indicate that the active maintainers of `librewolf` mostly cared about the `-bin` variant to spot issues

The fact that other packages might be in worse condition does not justify bypassing the existing policy. We should strive to do better overall and not worse.

> If consistency is really the point, then both librewolf and librewolf-bin should be removed from nixpkgs.

Given what has been stated in #475727 regarding upstream current capacity to absorb Firefox changes, I suppose that yes we might come to that.

Do we need to expose both the bin and src variants to the end-users? It appears we already have a hard time keeping up with one variant, we might want to focus our efforts.

> Clearly blocking security updates is a great way to have security 👍

At this stage, I'm not fundamentally against merging the upgrade with an adjustment of the message as suggested here: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3703139139

@DominicWrege For your crash, by any chances are you using a NVIDIA GPU? I remember having similar crashes a long time ago on FF when I was still using a NVIDIA card.


I do not think any of us enjoy having to play the policy card with these browser/security-critical package discussions (it’s more demoralizing than anything). This rule exists to try to keep the package set as maintainable and as secure as possible.

> How long do knownVulnerabilities persist before a package is removed?

There are no strict rules around that at this time but a package that has been flagged for a whole release cycle is a good sign that either:
* upstream is dead or does not care about the security issues
* there is not enough interest or time to deal with it in nixpkgs

> Must all knownVulnerabilities of a package be fixed in a single pull request?

No, we sometimes only remove some of the issues when, for example, we upgrade to a new version with only some of the issues fixed or we can only backport some of the patches
