From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] [Backport release-26.05] uv: 0.11.21 -> 0.13.7
Date: Sun, 08 Nov 2026 12:37:22 +0000
Message-ID: <584935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584935
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer uv requires Rust 1.97 or newer; 26.05 still defaults to 1.95, so I had to pin it in the package as a separate commit.

Script:
```sh
git log --oneline upstream/master -- pkgs/by-name/uv/uv | head -50 > revs
# manually selected commits only after 0.11.21 and excluded merge commits
cat revs | awk '{ print $1 }' | tac | xargs git cherry-pick -x
```
`revs` file:
```
89e422b84355 uv: 0.13.5 -> 0.13.7
201b20615790 uv: 0.13.4 -> 0.13.5
7bfe60fe75d8 uv: 0.13.1 -> 0.13.4
769f826a5247 uv: 0.13.0 -> 0.13.1
549f9f17781b uv: fix forced system deps
c895e33ac70d uv: 0.12.22 -> 0.13.0
23627ff1b89f uv: 0.12.17 -> 0.12.22
dff0b8f6e729 uv: 0.12.16 -> 0.12.17
8c79448794ea uv: 0.12.11 -> 0.12.16
346381dc0aa8 uv: 0.12.5 -> 0.12.11
3981de61b7cc uv: 0.12.3 -> 0.12.5
9934dad03fe0 uv: 0.12.1 -> 0.12.3
6707c51bb916 uv: 0.12.0 -> 0.12.1
95b444a9aa9e uv: 0.11.32 -> 0.12.0
016e2c79d779 uv: 0.11.28 -> 0.11.32
71135707791b uv: 0.11.26 -> 0.11.28
a1cff0d0d93c uv: 0.11.25 -> 0.11.26
0c51b51468b7 uv: 0.11.22 -> 0.11.25
9e2699a553d4 uv: 0.11.21 -> 0.11.22
```
Excluded these commits:
- d9c529443503 doc/manual: reword 'nixpkgs reference manual' to just 'nixpkgs' manual

  This is a treewide change, which I don't think should be included in this PR
- 22592885d483 uv: use only the system CA store

  Reverted on 26.05, because it is a backward-incompatible change (see https://github.com/NixOS/nixpkgs/pull/580472)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Opus 5.5 did a review, it did not make any changes to this PR
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584935
base-commit: b96fc8655dd42bd465df94b1a4405e70d0301e3a
