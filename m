From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Sun, 18 Jan 2026 02:28:47 +0000
Message-ID: <481205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per discussion in infra matrix channel.

### Commits
- **ci/supportedBranches: export split()**
  Needed for check-target-branch
- **ci/github-script/reviews: rework dismissal/non-posting logic**
  Dismissals are done automatically by commits.js, even for reviews from
  check-target-branches.js. This is not desirable.

  The solution is
  (1) do not decline to post a review because it was already dismissed
      (because it may have not been dismissed by a human, and circumstances may
      have changed), and
  (2) reword the auto-dismissal message to not imply that whatever
      problems were present are fixed.
- **ci/github-script/reviews: allow leaving review comments**
- **{workflows/eval,ci/github-script}: check for mass rebuilds targeting master/release-\* branches**
  Check if a PR was made against the wrong branch based on rebuild amount.

### Screenshots

https://github.com/user-attachments/assets/a0502283-6117-42db-8995-3cd2a2254388

https://github.com/user-attachments/assets/bc915321-f401-49b8-9298-11ddc3375860

https://github.com/user-attachments/assets/1e79b022-146e-4209-8cb2-1ac3b135e9b0

## Things done

- [x] Tested on my [i-can't-believe-it's-not-a-fork](https://github.com/mdaniels5757/unconnected-nixpkgs).
    - mdaniels5757/unconnected-nixpkgs#25
    - mdaniels5757/unconnected-nixpkgs#26
    - mdaniels5757/unconnected-nixpkgs#28
    - mdaniels5757/unconnected-nixpkgs#29
    - mdaniels5757/unconnected-nixpkgs#30
    - mdaniels5757/unconnected-nixpkgs#31
    - mdaniels5757/unconnected-nixpkgs#32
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
GitHub: https://github.com/NixOS/nixpkgs/pull/481205
base-commit: 2e606f2c977dd1f6b607eccfdb57fc249ddedc23
