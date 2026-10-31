From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] [26.05] croc: 10.4.3 -> 11.6.5
Date: Sat, 31 Oct 2026 14:49:25 +0000
Message-ID: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-119298 on `release-26.05`. Tracker issue: #581354

`release-26.05` is on 10.4.3. Upstream fixed this only on the 11.x line (11.5.2), so this backports all `croc` commits from `master` (10.4.4 -> 11.6.5) one by one with `git cherry-pick -x`, as requested in review. The result is identical to `master` for `pkgs/by-name/cr/croc`, `nixos/tests/croc.nix` and the `croc` module.

Tested on aarch64-darwin with a local relay, using the built `result/bin/croc` (11.6.5):

- `nix-build -A croc` succeeds, including the package's Go tests and the version check.
- A sender-offered `croc-stdin-victim` no longer replaces an existing file: the receiver prompts and skips on `n`.
- `croc send --text` still works.
`passthru.tests.local-relay` is marked broken on Darwin and the NixOS test is Linux-only, so I did not run them locally.

Changelog: https://github.com/schollz/croc/releases/tag/v11.6.5

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests` **++ Note that I ran these only on linux, it's still broken on Darwin;**
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581426
base-commit: 296ab5497e3a155346eba355b36cd9ee8f25048d
