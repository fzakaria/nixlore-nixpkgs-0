From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Wed, 05 Nov 2025 17:19:12 +0000
Message-ID: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

1. Add the rust advisory database
2. Add the `rustPlatform.cargoAuditHook` hook
3. Modify `rustPlatform.buildRustPackage` to use the hook

There is a problem with Rust packages in Nixpkgs. Or maybe several.

1. Nixpkgs does not supply security-critical packages

RustTLS is pretty common to use in Rust projects because it integrates well with the Cargo build system. When Nixpkgs builds a crate, it uses whatever version is in the lockfile, not the latest semver-compatible version. So for the packages in Nixpkgs that have not updated their lockfiles, or have not been updated in general, in years, they may have several CVEs that could be exploited.

2. Nixpkgs has no way to know

Currently packages are built with `cargo-auditable` by default. This is great because it embeds audit information into the binaries. But currently there is no tooling to actually use that info. This is the tooling. Running `cargo-audit` at build time means that if packages are insecure, we can let people know. It also means that since every Rust package is built at minimum every Rust compiler version bump, it means that Rust packages will be regularly rebuilt and checked.

## The Plan

1. Run cargo-audit by default, but do not fail the builds
2. In the future, fail the builds.

For the second step we may need to adjust the auditing so builds aren't failed for silly reasons.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458881
base-commit: c3c33234f07b97d4ae61546cefce02503cae782b
