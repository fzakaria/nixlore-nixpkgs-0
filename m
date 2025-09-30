From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: First-class GitHub team support for review requests
Date: Tue, 30 Sep 2025 16:09:56 +0000
Message-ID: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Context

Who to request for reviews on PRs can be specified on a per-file basis (using [`ci/OWNERS`](https://github.com/NixOS/nixpkgs/blob/master/ci/OWNERS)) and per-package basis (using `meta.maintainers`/`meta.teams`). Both of these already support specifying both individual users and teams: For `ci/OWNERS` via GitHub teams, and for `meta.teams` (very new, see https://github.com/NixOS/nixpkgs/pull/394797, https://github.com/NixOS/nixpkgs/pull/400458, https://github.com/NixOS/nixpkgs/pull/402991) with [`team-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix). Reviews are requested individually from each team member however.

### Problem

- Team membership needs to be managed in multiple places: Both in the GitHub team and the `team-list.nix`. This leads to membership often being desynchronised between the two.
- Teams cannot make use of GitHub's [advanced code review settings](https://docs.github.com/en/organizations/organizing-members-into-teams/managing-code-review-settings-for-your-team), such as round-robin assignment and more:

  https://github.com/user-attachments/assets/1c8e4455-1890-4a0e-9ad0-4cb95d0eca1c

### Proposal

- Change the code review mechanisms to also request reviews directly from GitHub teams instead of just the individual members.
- Do a one-time sync from `team-list.nix` to GitHub teams, creating missing teams and adding team members when necessary.
- Deprecate the `members` field of `team-list.nix` and remove all remaining uses of it in Nixpkgs.
- Change the code review mechanisms to only request reviews directly from GitHub teams instead of also the individual members.

Me and @balsoft will work to implement this. While there's some tricky implementation details, we don't expect this overall idea to be controversial, so we'll go ahead without any formal approval

CC @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447514
