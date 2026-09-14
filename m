From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] devenv: include proxy binary and use mold on Linux
Date: Mon, 14 Sep 2026 15:39:10 +0000
Message-ID: <563261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563261
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include `devenv-proxy` in the explicit Cargo build targets so the package installs the proxy binary alongside `devenv` and `devenv-run-tests`. Keep the existing test package selection and disable vendored OpenSSL to use the packaged library.

Use the existing `useMoldLinker` stdenv adapter on Linux to speed up heavy linking. Other platforms retain their default linker.

Fixes https://github.com/cachix/devenv/issues/3186

Validation on x86_64-linux:
- `nix-build -A devenv --no-out-link` and `nix-build -A devenv.tests --no-out-link` succeeded using existing store results; no fresh compilation was performed during this validation.
- `devenv version`, `devenv-proxy --help`, `devenv-run-tests --help`, and `secretspec --help` succeeded.
- This checkout's `nixfmt --check` and `git diff --check` passed.

AI disclosure: Codex (GPT-6) assisted with the changes, commit preparation, validation, and this PR description. Both commits include `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563261
base-commit: 880ea9cc9bcd6bc9a88b82fedbeb5a7ff10d1b51
