From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: use Rust where possible
Date: Tue, 27 Jan 2026 09:39:55 +0000
Message-ID: <484324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484324
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Future versions of Git are going to require Rust, and Rust was added as a "test balloon" in v2.52.0 so downstream distributions -- such as ourselves -- can start ironing out the problems.  Support for this was added as an option in #476300 / 0869356f401a (git: add rust opt-in, 2025-12-31), but the default packaging wasn't changed at that time.

To get as much exposure for that as possible, default to enabling compilation with Rust where possible.  There are two exceptions that don't currently work:

- gitMinimal, which is currently required to build Rust, so cannot depend on it without creating a circular dependency.  Fixing that bootstrap issue is a future project.
- Platforms that don't have any support for Rust.  There's not much we can do about those, but add a warning when detecting Rust support so users affected are hopefully not caught *completely* off-guard when Git mandates Rust.

I've verified the full bootstrap works on aarch64-linux, including checking FODs can still be built correctly, by doing a bootstrap build of gitMinimal, git, gitSVN and gitFull:

1.  Create an empty directory with `mktemp -d --tmpdir nix-store-test.XXXXX`
2.  Build each package in turn with `nix-build -A <package> --no-substitute --store <test-store-dir>`

I have also – with the benefit of the public binary cache – run the full suite of tests in `git.passthru.tests`, which includes `tests.fetchgit` and `nixosTests.buildbot`.

I haven't included a release note, as this shouldn't be a breaking change and I don't think it counts as "major", but I'd be very happy to write one if others disagree.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484324
base-commit: cc50849d32d7bcc66d95fabc20a96c5990227ec6
