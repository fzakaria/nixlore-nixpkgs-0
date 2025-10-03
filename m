From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Fri, 03 Oct 2025 17:36:34 +0000
Message-ID: <447514.c3366610483@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3366610483
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me it seems like syncing `team-list.nix` to GitHub is the best solution then.

I'm not sure about that - I think a sync the other way around might be better. Here's why:
- It requires far fewer privileges - only read on the GitHub side.
- *If* teams want to have separate maintainer and member roles, they can do so on the GitHub side.
- Taking a step back and widening the scope a bit, we can look at `maintainers-list.nix`:

The maintainers list is currently synced from the repo to GitHub team memberships. This has multiple practical problems. First, after merging a new maintainer, they are invited - but might never accept the invite. Later, when a maintainer decides to leave the project, they might leave the team - without removing their maintainer list entry. This creates a difference between the team and the list - which we see daily, when CI can't request reviewers in some PRs. Cleaning this up is annoying, because maintainers need to manually request an invitation again etc.

How about we turn the direction of this around? We could:
- throw the [rfc39](https://github.com/nixos/rfc39) repo away,
- implement a "removal-only sync", which creates PRs to remove maintainers when they are not part of the nixpkgs maintainers team anymore,
- have a CI check to confirm that a new maintainer added in a PR actually *is already member of the nixpkgs maintainers team*,
- make committers maintainers of the nixpkgs maintainers team,
- have committers *invite new maintainers to the maintainer team manually before merging a PR to turn CI green*

(the last two parts could potentially be automated with a bot as well)

This would make the GitHub list the single source of truth, while still maintaining a copy for quick access and visibility in the repo. It would also *ensure* that all maintainers are actually possible to request for review, which is huge.

---

If the maintainers stuff makes sense, then it would make sense to do the same thing for the team-list, for consistency. Source of truth in GitHub, synced into the repo.

We could still keep the GitHub team optional, if we wanted to. The sync script could only work on teams in team-list which have a github team defined.
