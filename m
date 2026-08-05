From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] litestream: 0.5.15 -> 0.5.16
Date: Wed, 05 Aug 2026 15:31:19 +0000
Message-ID: <549567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549567
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/benbjohnson/litestream/releases/tag/v0.5.16

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] — `nixosTests.litestream` passes on aarch64-darwin (30.4s, including the disaster-recovery subtest).
  - [x] [Package tests] at `passthru.tests` — `tests.version` passes on both platforms.
- [x] Ran `nixpkgs-review` on this PR — 1 package built, 0 failed, on both x86_64-linux and aarch64-darwin.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` — `litestream version` reports `0.5.16` on both platforms.

`cmd/litestream-vfs` fails its Go test setup (`build constraints exclude all Go files`) on both platforms. This reproduces identically on 0.5.15 (verified with `nix-build --check`), so it is pre-existing upstream rather than a regression from this bump.

cc @cideM @konradmalik

---

Version and hash changes were produced by `nix-update`. This pull request description was drafted with Claude Code (Opus 5) and reviewed by me before submission.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549567
base-commit: 32775db197d40b100a436aca0d5d212cd3719c0e
