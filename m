From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] openroad: fix liberty float parsing on darwin
Date: Sun, 01 Nov 2026 03:35:37 +0000
Message-ID: <581637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581637
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, openroad 26Q2's OpenSTA can't read numbers from liberty files. The a5921d1 patch we apply makes `stringFloat` fall back to `strtof` where libc++ doesn't advertise `std::from_chars`, and that fallback treats every successful parse as a failure. With `src/sta/examples/example1.v` and `nangate45_typ.lib.gz`, `sta` prints 463,605 "is not a float" warnings and then crashes in `Table::findValueOrder2` on the empty tables. `openroad` crashes the same way.

This adds OpenSTA's two follow-ups, 48febcf and ee5021d (both only `util/StringUtil.cc`), next to a5921d1. With them, `sta` and `openroad` print no warnings and report a slack of 9.83 ns (MET), the same as on Linux. Linux uses `std::from_chars` and is unaffected. Darwin doesn't run the test suite (`doCheck`), so nothing caught this.

master has been on 26Q3 since #551828, and its OpenSTA already has all three commits, so there's nothing to cherry-pick. Two patches are the smallest fix for a stable branch, and librelane depends on openroad here.

AI disclosure: made and tested with Claude Code (Claude Opus 5.5); I reviewed it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581637
base-commit: 09611e4033049305ee19f570894cccd5fb020280
