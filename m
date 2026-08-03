From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] discourse: 2026.1.4 -> 2026.7.1
Date: Mon, 03 Aug 2026 04:58:37 +0000
Message-ID: <548675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548675
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates discourse to the latest ESR version, from it's previous, outdated and soon-to-be unsupported version. (with a brief stop at an intermediate version v2026.7.0, as v2026.7.1 released after I authored the first part of this PR)

Changes from v2026.1.4 to 2026.7.1 : [official changelog](https://releases.discourse.org/changelog/custom?end=v2026.7.1&start=v2026.1.4)

Resolves https://github.com/NixOS/nixpkgs/issues/548288 and https://github.com/NixOS/nixpkgs/issues/540283 (for the latter, I'm not sure of the exact procedure for closing security tracking issues, should this update be backported?)

A detailed description of the changes can be found in the extended description of the update commit.

**Testing status**: all nixpkgs/nixos tests pass, and the updated version is running the discourse forum I host, with no issues found so far.

## Unresolved / known issues

The (new) option `mini_racer_single_threaded` is disabled by default in the nixos module, while upstream enables it by default. This was done because enabling it causes a segfault on launch, see https://github.com/rubyjs/mini_racer/issues/422 This is a bug, but whether it is the fault of mini_racer, discourse upstream, or this discourse package is TBD.

I don't think this is a reason to block the update, but it is something to keep an eye on.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (no test machine available)
  - [ ] aarch64-darwin (N/A)
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548675
base-commit: 3939c15de1fe3ee41f23f0ae1710c3a375c99f21
