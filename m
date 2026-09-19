From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Sat, 19 Sep 2026 17:38:26 +0000
Message-ID: <564994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the Roc nix package from alpha4 (the old compiler written in Rust and Zig) to the latest nightly (new compiler written in Zig). Note that we will not be pushing daily updates of the nightly, we should be producing a 0.1.0 release candidate in the coming weeks.

> For package updates please link to a changelog or describe changes

We are not keeping a changelog from the old to the new compiler. A ton of things have changed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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

AI Disclosure:
I used Claude (code) Opus 5 (xhigh and high) and Opus 5.5 (high).
I asked Claude to write the package.nix and pointed it at the existing nix files in our repo (and roc-overlay) as well as issue  #556391. Claude also debugged any issues that came up.
Claude (Opus 5.5) later moved the package to Zig 0.17.1 and nightly-2026-11-09-9e85de7, and moved the install checks to `passthru.tests`. It verified the update with `nix-build -A roc -A roc.tests` on x86_64-linux, aarch64-linux and aarch64-darwin.
All code has been reviewed by me and I made minor edits.

3. Optional: post the nixpkgs-review result as a PR comment.
It was produced from a local commit with the identical tree (7e14b97de4):
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --tests`
Commit: `33ae69c6eb73bcdc81d775549cd037a3ab06b4b7`

---
### `aarch64-darwin`

  ✅ 3 tests built:

- roc.tests.version
- roc.tests.aotTest
- roc.tests.helloTest

  ✅ 1 package built:

- roc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564994
base-commit: 9011eb6299b1cc284a129580bb0e791e7fa611c2
