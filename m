From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Mon, 08 Sep 2025 09:46:44 +0000
Message-ID: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This documents the `gitlab-runner` service with a concret example which works out of the box.
The `gitlab-runner.nix` has been moved to `gitlab-runner/runner.nix` with a VM tests with the following runner

- `shell-runner`
- `podman-runner,` which is documented as an example in the NixOS manual under `gitlab` which comprises of a full blown `/nix/store` shared Gitlab runner which can be taken as reference and reused.

:heart:  NixCon25 was awesome and talking to @Nebucatnetzer gave me enthusiasm to share this documentation and extend it with a example which works. As CI with Nix is a really important cornerstone to make adoption greater. This is used here: https://gitlab.com/data-custodian/custodian
and took quite some while to figure out how to do it etc. We are using that setup since 1 year.
The NixOS wiki on the gitlab-runner is also outdated and not so nice.

**Status**:

- [x] VM test partially done. @Nebucatnetzer thanks for your kind help.
  - [x] Shell executor runner works.
  - [x] Container executor.
- [x] Documentation partially done.
  - [x] Clean up etc and make CI happy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant. (**no module changes but mention documentation for gitlab-runner etc**).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/441161
base-commit: e883cb96c5b7f5030d197fc0108fcf0d1229eddb
