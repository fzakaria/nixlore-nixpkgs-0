From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/shadow: apply `UMASK` setting using `pam_umask` by default
Date: Sun, 11 Jan 2026 20:47:28 +0000
Message-ID: <479143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479143
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/346922. See https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3707761083 for the background on this change.

Although some option defaults are changing, this does not change any default behavior. The new test asserts the default behavior, and it passes both before and after the change. This is technically a breaking change for users who have explicitly configured `UMASK` to control home directory creation mode or enabled the (very new) `enableUMask` option expecting the `077` default to apply.

The test should fail if you configure the test machine with a different mask, e.g. `security.loginDefs.settings.UMASK = "027"`. But it currently doesn't, because the `su` PAM service doesn't have `enableUMask` set. That's why this pull request is a draft.

I had thought that enabling `pam_umask` for any service that sets `startSession` would be enough, but it apparently isn't. I would like input from reviewers on how to find the right set of services to enable the rule.

While it would be possible to enable the rule by default, I'm reluctant to do this because there are many rules enabled by default. In general, being explicit would make the PAM module simpler to manage. I think we should have a compelling justification for enabling `pam_umask` (or any other rule) for every possible service.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
    - [ ] `umask` (but the test still passes when it should fail)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/479143
base-commit: cc6de6502de1aa192e4e4144b115d3aeb4f7a8a3
