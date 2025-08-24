From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] log4brains: init at 1.1.0
Date: Sun, 24 Aug 2025 22:42:01 +0000
Message-ID: <436597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `log4brains` ([source](https://github.com/thomvaill/log4brains), [demo](https://thomvaill.github.io/log4brains/adr/)), a tool to manage and view Architecture Decision Records (ADRs).

The packaging is based on the usual yarn (lockfile v1) toolchain, but requires additional tinkerting:

- source root is a workspace, so switch directory to make yarnInstallHook pick up the correct `package.json`
- copy node_modules from build time, as upstream apparently does not define their dependencies compatible to yarnInstallHook
- inject yarn, node & node_modules path at runtime via wrapper; otherwise the `log4brains` binary fails to run with weird errors
- patch the `log4brains build` command, as upstream expects `node_modules` to be writeable. The patch copies the required part from `node_modules` (in the nix store) to the tempdir. (Also replace a failing check for `package.json`.)

There is a basic test scenario included. (fingers crossed ofborg picks it up, this is my first time testing in nixpkgs)

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/436597
base-commit: c226823ef678c6be3919019944869cdf4ea0f957
