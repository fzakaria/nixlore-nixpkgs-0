From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dioxus-cli: 0.7.6 -> 0.7.7
Date: Sat, 02 May 2026 04:36:35 +0000
Message-ID: <515740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515740
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dioxus-cli: 0.7.6 -> 0.7.7.

Changelog: https://github.com/DioxusLabs/dioxus/releases/tag/v0.7.7

Validation performed:
- Verified latest GitHub release is `v0.7.7`, published 2026-05-01.
- Verified crates.io reports `0.7.7` as the latest stable `dioxus-cli` version.
- Ran `nix eval --raw .#dioxus-cli.version` and got `0.7.7`.
- Prefetched the crates.io source hash with `nix store prefetch-file`.
- Reproduced the `cargoHash` from the packaged `Cargo.lock` vendor-staging tarballs.
- Ran `git diff --check -- pkgs/by-name/di/dioxus-cli/package.nix`.

Validation attempted but not completed:
- `nix build .#dioxus-cli --print-out-paths --print-build-logs` initially failed because the filesystem was full while unpacking a bootstrap dependency.
- Freed about 80 GiB with `nix-collect-garbage`, then retried the build.
- The retry progressed through local bootstrap dependencies but failed before building `dioxus-cli` itself, so I could not run the Nix-built `dx --version` output.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/515740
base-commit: 8c427b0e886088e9470fdae9f3eeffdbb8e452a8
