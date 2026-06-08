From: "Lubsch" <Lubsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/etc-overlay: reimplement `build-composefs-dump.py` in Rust
Date: Mon, 08 Jun 2026 08:06:20 +0000
Message-ID: <529425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529425
X-GitHub-Login: Lubsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

While profiling NixOS rebuilds, I noticed that `build-composefs-dump.py` takes a measurable amount of time (around 100ms). If a user has etc as overlayfs enabled, the script is executed every time they modify anything in `/etc`. I think this makes it significant enough to want to avoid this delay, so I rewrote the script in Rust. The new implementation closely mirrors the previous one and it has exactly the same output. On my machine with 180 entries in `/etc`, it takes less than 10ms.

I took inspiration from `switch-to-configuration-ng` and includes the source directly in nixpkgs next to its `package.nix`. The package includes NixOS tests for etc as overlayfs which the old python script didn't.

Possible disadvantages:
- The package must be present to rebuild a system (556KB vs. 7KB for the old script assuming python is present)
- This script may not be appropriate to be included as a package
- May be harder to read or modify

I've been daily driving this successfully for a few months and got the idea to upstream it. I'd really appreciate feedback.

@nikstur (original author of `build-composefs-dump.py`)

- - -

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `cd654afe019f5665fb694a4531eb06356ef3f931`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- build-composefs-dump

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529425
base-commit: dab201c0a2168068f3092cc723cc45f0f36adbe8
