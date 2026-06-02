From: "ottnorml" <ottnorml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prek: 0.3.13 -> 0.4.4
Date: Tue, 02 Jun 2026 17:23:48 +0000
Message-ID: <527219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527219
X-GitHub-Login: ottnorml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `prek` from `0.3.13` to `0.4.4`.

Notable upstream changes include (see [CHANGELOG.md]):

* `0.4.4` improves `prek run` observability by streaming hook output in the progress UI and showing a live preview for running hooks.
* `0.4.4` adds hook group filters (`groups`, `--group`, `--no-group`) so a single config can support different local, CI, slow-validation, or project-specific workflows.
* `0.4.4` fixes intent-to-add stash restore handling.
* `0.4.2` improves `prek run` performance in large repositories by reducing expensive `git diff` work, skipping diff checks for read-only hooks, optimizing clean-worktree checks, and running same-depth workspace projects concurrently.
* `0.4.1` improves hook/workspace behavior, including pre-push range handling after rebases and skipping installs for hooks that will not run.
* `0.4.0` and `0.4.3` fix runtime/toolchain edge cases, including npm config environment overrides for node hooks and stat-only hook rewrites.
* **Includes narrow breaking changes in `0.4.0`**: generated hook scripts no longer preserve `-q`, `-v`, or `--no-progress` from `prek install`, and `language_version` no longer accepts direct executable paths.

Targeting `staging` because `nixpkgs-branch-check` classified this update as a mass rebuild.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

AI assistance was used to draft this PR description; the package update and test results were reviewed before submission.

## Tests and validation

Tested on `aarch64-darwin`:
```console
$ nix-build -A prek
[...]
/nix/store/dhhylz5ygdiabczdsqk1n1pivmdphhvq-prek-0.4.4

$ ./result/bin/prek --version
prek 0.4.4
```
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CHANGELOG.md]: https://github.com/j178/prek/blob/v0.4.4/CHANGELOG.md
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527219
base-commit: 8197942b2349ca4ce3c2ba16921dd4e23cd41c71
