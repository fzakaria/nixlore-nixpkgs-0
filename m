From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 15:34:52 +0000
Message-ID: <447514.c3361896157@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3361896157
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty opposed to making any of this be related to "sponsoring or not". I don't want Nixpkgs-the-code to even appear as driven by that.

This is the core of my discomfort with making the existing metadata more "real" through the use of GitHub teams for corporations or agencies. `@NixOS/tweag` appears to be NixOS giving the agency Tweag some standing.

@balsoft and @infinisil, I absolutely see the problem you're trying to solve, and I agree that having something that requests a single person to review code both fights review fatigue and produces a compounding result.

Have you considered something that's not hosted in the NixOS repo to solve it? For instance, consider if there's a `@tweagbot` that's in the maintainers, who when requested for review, unassigns themselves and assigns someone inside Tweag?

While this doesn't make use of the GitHub native round-robin assignment, it does two IMO excellent things:

1. The logic for which people are inside Tweag is Tweag's business. It's not possible to claim to be part of the team erroneously -- the tweagbot owns that decision. And it can implement fallbacks: if the person isn't part of Nixpkgs, rather than requesting the review, it can mention them in the issue, which puts the notification there in a similar way.
2. If released as an open-source project, it becomes a pattern for other organizations to use to perform their own sort of maintenance throughout the Nixpkgs tree without putting specific people into maintainers.

The pattern for teams inside Nixpkgs that I like is associated with the project, not with the organization. As an example, let's suppose we gain Windows support. I would absolutely support having a Windows team with people from Microsoft in it, but would _not_ support having a Microsoft team under the NixOS organization that Microsoft effectively owned.

Hopefully this makes more clear my discomfort with the existing company-based teams and proposes a path forward.
