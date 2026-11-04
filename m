From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openjdk: fix cross compiling
Date: Wed, 04 Nov 2026 20:16:58 +0000
Message-ID: <583311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583311
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes cross compilation of `openjdk` for every supported version.

A few issues came up.

- We need to pull `jre-generate-cacerts` from `buildPackages` so it host binaries don't try to run locally.
- We need to use `lib.getExe'` for `keytool` rather than pulling it from the environment.
- We need to always pass `--build`/`--host` to `configure`.
- We need to use the `--with-build-jdk` flag.

With this PR, built on `x86_64-linux`, the following command works now, and native doesn't regress.

```bash
nix-build -A pkgsCross.aarch64-multiplatform.jdk8
nix-build -A pkgsCross.aarch64-multiplatform.jdk11
nix-build -A pkgsCross.aarch64-multiplatform.jdk17
nix-build -A pkgsCross.aarch64-multiplatform.jdk21
nix-build -A pkgsCross.aarch64-multiplatform.jdk25
nix-build -A pkgsCross.aarch64-multiplatform-musl.jdk17
nix-build -A pkgsCross.aarch64-multiplatform-musl.jdk21
nix-build -A pkgsCross.aarch64-multiplatform-musl.jdk25
```

I tested the resulting binaries on aarch64 and they pass my smoketests.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583311
base-commit: 83c414a502be16324fe76de3e95e791c743138cd
