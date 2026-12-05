From: "annejan" <annejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtpass: 1.8.3 -> 1.8.5
Date: Sat, 05 Dec 2026 11:22:10 +0000
Message-ID: <597895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597895
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream maintainer here. Updates qtpass from 1.8.3 to 1.8.5 and supersedes the bot's #579363 (1.8.4).

1.8.5 is a security release on the 1.8 line: 33 fixes, published as one advisory, no CVE requested.
https://github.com/IJHack/QtPass/security/advisories/GHSA-49w6-cc9g-2vg6

Most fixes are about stores shared over Git, where someone with push access could get an entry encrypted to their own key.

Changelog: https://github.com/IJHack/QtPass/blob/v1.8.5/CHANGELOG.md

Only `version` and `hash` change. The `postPatch` target (`/usr/bin/qrencode` in `src/qtpass.cpp`) is still there in 1.8.5.

I have no Nix on this machine, so this is not built locally. The hash is the NAR hash of the unpacked tag, computed with a script that reproduces the 1.8.3 and 1.8.4 hashes.

A backport to the stable release would be good, given the security fixes.

AI disclosure: the commit and the hash script were made with Claude Code (claude-fable-5-2). I reviewed the diff.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597895
base-commit: 12bf036a2663c56f8a5f22e7a5233046f5944bd7
