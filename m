From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [do not merge] mono: build from bootstrapped sources
Date: Thu, 21 May 2026 03:47:38 +0000
Message-ID: <522466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522466
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Do not merge: Kept as proof of concept for a mono bootstrap

Adapts the [Guix fully-bootstrapped Mono work](https://guix.gnu.org/en/blog/2024/adding-a-fully-bootstrapped-mono/) to Nixpkgs. This replaces the prebuilt Mono bootstrap tarball with a source-built chain rooted at DotGNU Portable.NET (`pnet`, `pnetlib`, and `treecc`) and uses that chain to build the regular `pkgs.mono` package in place on native Linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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

### Bootstrap chain (native Linux)
```text
DotGNU Portable.NET (treecc, pnet, pnetlib)
  -> Mono 1.2.6
  -> Mono 1.9.1
  -> Mono 2.4.2.3
  -> Mono 2.6.4
  -> Mono 3.0.12
  -> Mono 3.12.1
  -> Mono 4.9.0
  -> Mono 5.1.0
  -> Mono 5.4.0.212
  -> Mono pre-5.8 snapshot (d0f51b4e8340)
  -> Mono 5.8.0.129
  -> Mono pre-5.10 snapshot (3e9d7d6e9cf8)
  -> Mono 5.10.0.179
  -> Mono 6.12.0.206
  -> pkgs.mono / Mono 6.14.1
```
### Patches

- [Guix Mono 5.10 compiler patch](https://codeberg.org/guix/guix/src/commit/09be58292f6c8795d7e9723a58d9b32c8177cf34/gnu/packages/patches/mono-5.10.0-later-mcs-changes.patch)
  - Exclusions: `mcs/nunit24/*`, `msvc/scripts/csproj.tmpl`

### Verification

- `nix-build -A mono6 --no-out-link --option sandbox true`
- Smoke-tested `mono`, `mcs`, `csc`, and `resgen` from the final output.

Prepared with assistance from Codex and Pi (gpt-6.2-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522466
base-commit: 5998c966c3b36c7c7782059ea1c965c9acbe5d92
