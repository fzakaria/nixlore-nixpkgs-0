From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 01:15:03 +0000
Message-ID: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements the basis of https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3366610483 by:
- Adding a workflow that runs weekly to synchronise all teams with Nixpkgs access to the `maintainers/github-teams.json` file
- Populating the `.members`, `.shortName` and `.description` of `lib.teams` that have `.github` set based on `github-teams.json`
- Adding an automatically populated `.githubMaintainer` field containing contact information of the GitHub team maintainers, making it easier to know who to ask to join such a team

In order to bring the state of `lib.teams` in sync with GitHub, I compared the outputs of the two and made two commits to update either `lib.teams` or `github-teams.json`, see commit messages for details.

## TODO

- [x] Test the workflow: https://github.com/infinisil-test-org/nixpkgs/pull/47
- [x] Make all the changes listed in the "maintainers/github-teams.json: Manual adjustment of necessary changes" commit subject
- [x] Make sure `lib/tests/teams.nix` works
- [x] Code owners (especially for `maintainers/github-teams.json`, somebody needs to merge the updates)
- [x] Docs
- [x] Check performance
- [x] Test that CI fails when a GitHub user part of a team doesn't have a maintainers entry 

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450864
base-commit: 7eef49b53a6dcae362ce38eec8e8db232243b802
