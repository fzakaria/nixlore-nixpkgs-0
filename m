From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 02:51:35 +0000
Message-ID: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we realized today, target branch bot was not flagging mass rebuilds on
staging-nixos. This series solves this policy gap.

The buggy code is a bit convoluted plus lacks tests, so this series first
prepares it by extracting policy decision as a pure function. Then it adds
tests that reflect the current policy (with all its bugs and quirks). Finally,
it adjusts the policy to flag mass rebuilds on staging-nixos.

The series also adds a new github-script step that runs the newly added tests for
`github-script` package.

Note: there are probably more policy issues. For example, the xanmod kernel
exempt seems too broad: I think it was added to avoid "probable" mass rebuilds
comments, but it applies to any mass rebuilds, so if it ever spills above the
hard 1000 limit, we would not flag it.

Regardless whether it's a bug or not, this series leaves the rest of the policy
as is, and only adds the staging-nixos mass rebuilds check.

Commits:
- **ci/github-script/check-target-branch: extract review helpers**
- **ci/github-script/check-target-branch: extract policy decision**
- **ci/github-script/check-target-branch: add policy tests**
- **ci/github-script/check-target-branch: simplify policy decisions**
- **.github: test github-script package in CI**
- **ci/github-script/check-target-branch: check staging-nixos mass rebuilds**
- **ci/github-script/check-target-branch: evaluate exemptions in policy**

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553786
base-commit: 633621504f932d7a8f29713a8909d05e40e2d482
