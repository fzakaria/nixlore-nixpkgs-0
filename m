From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stub-ld: shrink build closure and re-enable i686 version on x86_64
Date: Sat, 07 Mar 2026 14:06:30 +0000
Message-ID: <497575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497575
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When stub-ld was first merged, there were some significant issues caused by the build closure size, which were ultimately mostly solved by #398449, though this was obviously a sub-optimal solution.

While studying the newly-hooked-up minimal bootstrap chain, I realized the `M2` compiler from `stage0-posix` had everything I actually needed to make the stub-ld executables, including for i686 binaries on x86_64 systems, with zero additional build closure beyond what was already needed for stdenv.

Effectively reverts:
- #398449
- #457909

On the systems supported by `stage0-posix` (which includes everything built by hydra):
- Makes no use of secondary nixpkgs instantiations, keeping eval costs small.
- Shares its build closure completely with `stdenv` (even if it didn't, it could be bootstrapped in a few seconds). This is the case even when building the i686 binary on x86_64 systems.

On other systems:
- Uses `pkgsStatic`, as it did before this PR.

Closes #373776

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497575
base-commit: a4dc2309e5fdffae07d3c84d73be287bee7c6536
