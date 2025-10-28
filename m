From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Reverted] First-class GitHub team reviews
Date: Tue, 28 Oct 2025 00:53:40 +0000
Message-ID: <456341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
> This one was reverted in https://github.com/NixOS/nixpkgs/pull/456391
> New PR: https://github.com/NixOS/nixpkgs/pull/456481

This changes automation to request reviews from listed GitHub teams instead of their individual members when possible, allowing the team maintainers to make use of GitHub's advanced [code review settings](https://docs.github.com/en/organizations/organizing-members-into-teams/managing-code-review-settings-for-your-team) and making the `team-review-requested:NixOS/someTeam` PR filter more useful.

This applies for:
- `lib.teams` that are listed as a package maintainer using the new `meta.teams` (thanks to https://github.com/NixOS/nixpkgs/pull/394797), with `lib.teams.*.github` being set to the matching GitHub team:
  ```nix
  meta = {
    teams = with lib.teams; [ someTeam ];
  };
  ```
- GitHub teams that are listed as a code owner in [`ci/OWNERS`](https://github.com/NixOS/nixpkgs/blob/master/ci/OWNERS):
  ```CODEOWNER
  someFile @NixOS/someTeam
  ```

This pretty much implements https://github.com/NixOS/nixpkgs/issues/447514 after the preparatory work of https://github.com/NixOS/nixpkgs/pull/449986 and https://github.com/NixOS/nixpkgs/pull/450864.

## Things done

- [~] Fully tested -> Almost, I can't replicate the PR comparison check in my repo anymore, but all individual scripts are tested

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456341
base-commit: fa374cfff06cc2dfc4ccb33db4497c168fd92012
