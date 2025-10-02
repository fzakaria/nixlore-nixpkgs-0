From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 09:57:32 +0000
Message-ID: <447514.c3360247271@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3360247271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To manage the workload better, we would like to assign a team as a package maintainer, and use the advanced [code review settings](https://docs.github.com/en/organizations/organizing-members-into-teams/managing-code-review-settings-for-your-team) (such as round-robin assignments).

Right - that's new information. And very valid. I think we *want* support for this in Nixpkgs, no matter how we deal with company teams. This can be used for non-company teams well.

We also *want* support for requesting GitHub teams for review for other reasons, for example to make it more visible for PRs with multiple relevant teams, which teams have signed off and which haven't.

We don't need to fully go "GitHub-managed only" for this, though. I can see a few options:
- Only support team members via GitHub teams (the proposal here, IIUC) - the `members` field would be removed.
- Support *either* `githubTeams = [ ... ]` *or* `members = ...`, but not both. Still a single source of truth, but no requirement to create GitHub teams.
- Support both, as we do right now, but manage one list via the other list - for example auto-sync the team-list file to GitHub, or the other way around.
- Support both, without syncing, as we do right now.

The first two options would need to consider other consumers of the maintainers field as well. IIRC, repology consumes the maintainers fields of packages, but doesn't support teams, yet. Without support for GitHub-teams, this won't work. I have no idea where and how that happens.

The 2nd to 4th options require supporting both styles of teams for review requests. The last option poses the additional challenge of whether to ping additional members in `members`, who are not in the github team, too - or not.

---

Of course there is an entirely different alternative, too: Re-implementing the special GitHub features for reviews *in our code*, without a requirement for GitHub teams.

---

> If `@NixOS/<company>` is not acceptable, we're also open to having either `@NixOS/external-organisation/<company>` or even making the name opaque with `@NixOS/external-organization/<hash of the company name>`. The goal is not to get publicity for the company, but rather to get notifications in a controlled manner.

We should treat this as a separate issue to deal with. I don't think the hash stuff is going to work nicely, because that will be what shows up in review requests, too. I am not sure if `@NixOS/<xxx>/<yyy>` is even possible - did you test having `/` as part of the name?

In general, I don't really see a problem with `@NixOS/<company>`, if the team-list also contains `company` as a team. I'm not too concerned about the additional visibility.

There is a general question to be asked, though, whether we want company teams *at all*. From my own perspective, dealing with company teams was, so far, always negative: In reality *one* of the members of the team is active and maintaining packages - and most other members are just sitting idle, but not really doing anyone. Now, that might not be true for every company, but a company team, by definition, has a much higher chance of ending up like this: Members are not subscribed to the team because of *interest in maintaining certain packages*, but because of *belonging to that company*.

Also, there is a certain other risk. What if Anduril suddenly wants to create a team in `team-list.nix`? We have multiple people working there in the community, so this is not unthinkable. But this would immediately be a big controversy - other people would certainly feel uncomfortable having a review request for an anduril team in their PRs.

There is an argument to be made to just keep Nixpkgs-the-code, clean of these commercial influences entirely. I'm not sure whether we can achieve this ideal for practical reasons, but I feel like we should explore the solution space on the technical side entirely first, to have a better idea of whether we need to compromise here.
