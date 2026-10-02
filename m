From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify and document team creation
Date: Fri, 02 Oct 2026 12:43:52 +0000
Message-ID: <569160.c5952593241@nixpkgs.nixlore.dev>
In-Reply-To: <569160@nixpkgs.nixlore.dev>
References: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160#issuecomment-5952593241
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole process is currently unclear at best, and intimidating at worst. For example, see this comment, even someone who already created a GitHub team wasn't aware of what to do next: https://github.com/NixOS/nixpkgs/issues/569224#issuecomment-5947441451

Before starting the Gaming team init PR, I looked at `github-teams.json` and `.github/workflows/teams.yml`, so I had a rough idea it would take at least the weekly automated sync after acceptance. However, actually creating the team was quite confusing. Even though I tried to create it within the right hierarchy, it was placed at the root, and I had to manually request for it to become a nixpkgs-maintainers child.

Unless I missed something, that makes it a 2-step process even if you hit the "Create team" button on the correct page (I do wonder if this can be done via the `gh` CLI).

The human bottleneck is what I was completely unaware of. Personally, if I had known about it beforehand, I would have created the team silently, waited for org acceptance, and only reached out to other maintainers after it was approved.

I also didn't receive any notification when it was accepted. Unless I was checking it frequently or someone pinged me, I would have had no idea.

Is there an open issue or Discourse thread with a call for teams?

TL;DR:
Things I feel are currently lacking:

- Documentation: Document the entire process, including expected timelines and who it's okay to ping after a certain amount of time has passed.
- Awareness: Announce that this system exists and why, explain how it works, and clarify when to use lib.teams versus GitHub team pings. When and how often to ping a team, which ones are okay to in the first place? `darwin-maintainers` is one team used mostly for pings, but I only found 2 lines in code comments [mentioning it](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+darwin-maintainers&type=code). Gaming team follows a similar idea, since game and gaming related packages can often stale or need specific fixes.
