From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {workflows/lint,ci/github-script}: lint commit messages
Date: Sat, 13 Dec 2025 19:28:43 +0000
Message-ID: <470523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470523
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in the Staging room on Matrix.

This PR adds two rules: every commit's subject must contain a colon, and must not end in a period.

Details:
* This only runs as PRs, not as part of a merge group. Running on merge groups is more difficult (as it's harder to get a list of all commits), and has no benefit I'm aware of (changes to the base branch can't change the head branch's commit messages).
* PRs that are both from and to a development branch (as categorized by [`ci/supportedBranches.js`](https://github.com/NixOS/nixpkgs/blob/master/ci/supportedBranches.js)) are skipped. Therefore, e.g. staging-next to master PRs, and their many merge commits, are unaffected.
* Failure will result in an failure of the job. Because only commits that are added by the PR are checked, if the PR is merged anyways, there are not negative effects on other PRs.

## Things done

- [x] Tested:
  * mdaniels5757/unconnected-nixpkgs#12
  * mdaniels5757/unconnected-nixpkgs#13
  * mdaniels5757/unconnected-nixpkgs#14
  * mdaniels5757/unconnected-nixpkgs#15
  * mdaniels5757/unconnected-nixpkgs#16
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/470523
base-commit: 83d9f516c4b1b710bc78f1654eddb4e6a96a4c6a
