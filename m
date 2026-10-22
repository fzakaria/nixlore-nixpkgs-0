From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncps: 0.10.0 -> 0.10.1
Date: Thu, 22 Oct 2026 02:23:33 +0000
Message-ID: <577158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577158
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kalbasit/ncps/blob/v0.10.1/CHANGELOG.md

Resolves #574569

ncps 0.10.0 fails its check phase on aarch64-linux (Hydra build 349120500): `TestDoRequest_NoBackoffOnFinalAttempt` put a 300ms wall-clock bound on a three-attempt retry run, and a loaded builder took 752ms. 0.10.1 (kalbasit/ncps#1538) makes the upstream retry-backoff tests assert the exact backoff delays requested instead of elapsed time. Runtime behaviour is unchanged.

Built with checkPhase (incl. `-race`) on x86_64-linux and aarch64-linux; `ncps --version` reports `v0.10.1`. All five `passthru.tests` NixOS tests pass on x86_64-linux (`ncps`, `ncps-custom-sqlite-directory`, `ncps-custom-storage-local`, `ncps-ha-pg-redis`, `ncps-ha-pg-redis-cdc`).

Also included are two Go dependency updates (`klauspost/compress` v1.20.3, `minio-go` v7.4.1), so `vendorHash` changes.

**AI disclosure:** this bump and the PR description were prepared with Claude Code (claude-opus-5-5): it computed both hashes from blank values and ran the builds described above. I reviewed the diff, hashes, and build results before submitting. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577158
base-commit: 2afa137d1e5bc312ddeca0b268ea6388bbb968fb
