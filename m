From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-scheduler-hook: 0.8.0 -> 0.11.0
Date: Tue, 06 Oct 2026 19:44:03 +0000
Message-ID: <571000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571000
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream releases: https://codeberg.org/lisanna/nix-scheduler-hook/releases

Changes since 0.8.0:

- **v0.9.0**: support for multiple systems. **Breaking:** the `system` setting in `nsh.conf` was renamed to `systems`. The new `slurm-system-params` setting sets job parameters per system.
- **v0.10.0**: new settings `ssh-user`, `ssh-port`, `submit-env` and `submit-dir`. Adds Slurm job parameter merging, and SSH connections now use the Slurm node address instead of the node name. Fixes a conflict when two Slurm jobs build the same derivation: the job ID is now part of the state-dir files.
- **v0.11.0**: new `early-accept` and remote-building options. Fixes a deadlock in the daemon connection, plus various Slurm (REST) backend fixes.

Packaging changes:

- Upstream moved the top-level `meson.build` from `src/` to the repo root, so I dropped `sourceRoot = "source/src"` and now install `src/nsh`.
- `meta.homepage` now points to Codeberg, where the project lives.
- Separate commit: build with `clangStdenv` to match upstream's `default.nix`. The GCC stdenv also builds fine.

No NixOS module or other package in nixpkgs references nix-scheduler-hook, so the `system` -> `systems` rename only affects users' own `nsh.conf`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571000
base-commit: 43220a35b28bd4156785b9b286b7aed78340c630
