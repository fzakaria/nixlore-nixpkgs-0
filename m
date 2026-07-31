From: "stuckj" <stuckj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mkvdup: init at 1.9.1
Date: Fri, 31 Jul 2026 05:17:22 +0000
Message-ID: <547640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547640
X-GitHub-Login: stuckj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkvdup deduplicates MKV files against their source media (DVD ISOs, Blu-ray backups), storing an
MKV as an index into the source plus whatever bytes are unique to it, and exposing the
reconstructed files through FUSE.

- Upstream: https://github.com/stuckj/mkvdup
- Pure Go, no cgo. Tests run in `checkPhase`.
- Runtime dependency on fuse3 for `fusermount3`; a `mount.fuse.mkvdup` helper is installed so the
  filesystem can be mounted from fstab.
- `meta.platforms` is Linux and Darwin, matching what upstream builds and tests.

I am the upstream author and am adding myself to `maintainers/maintainer-list.nix` in this PR.

Assistance disclosure, per the Automation/AI policy: the derivation was drafted with Claude Code
(model Claude Opus 5). I have reviewed it, understand it, and verified it builds and behaves
correctly; the same disclosure appears as an `Assisted-by:` trailer on the commit.

NOTE: I have [another PR](https://github.com/NixOS/nixpkgs/pull/547638) where I added myself as a maintainer as well.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547640
base-commit: fde1581dbdb504f7cdfbcf30a7bc13ece39209b0
