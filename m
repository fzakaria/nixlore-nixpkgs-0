From: "takeaship" <takeaship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bws: fix SQLite linking
Date: Mon, 09 Nov 2026 15:25:52 +0000
Message-ID: <585525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585525
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bws` 2.1.0 fails to link with `cannot find -lsqlite3` since the Cargo setup hook started setting `LIBSQLITE3_SYS_USE_PKG_CONFIG=1` (#537108). That makes `libsqlite3-sys` link the system SQLite instead of the bundled copy requested by `bitwarden-state`, but `bws` did not depend on `sqlite`. This adds `sqlite` to `buildInputs` and leaves the shared hook unchanged.

The change and the validation below have been reviewed by a human. Only x86_64-linux was tested; Darwin testing is skipped. `nixpkgs-review` passed on x86_64-linux (1 package built, 0 failed).

Validation
- Base: `112ae63d8a9e7d4fff520c460e26b3c5274bb6d4`. It evaluates to `/nix/store/xxiyhcxj005a2ds7idapqfv1qf9zvg2w-bws-2.1.0.drv`, the same derivation as a previously saved failed build whose log ends with `cannot find -lsqlite3`. The failing build was not rerun.
- To reproduce on the base: `NIXPKGS_ALLOW_UNFREE=1 nix-build -A bws --no-out-link` on x86_64-linux. Hydra does not build `bws` because it is unfree, so there is no Hydra job to link.
- At `8de0331e97d8a30c2d8066f5ee645de633261cca` (the current head `be02912c0d5a`, rebased onto `4b4edfda4fba`, evaluates to the same derivation), `NIXPKGS_ALLOW_UNFREE=1 nix-build -A bws --no-out-link` passes with sandboxing, including the existing Cargo tests (13 passed, 0 failed). Fixed derivation: `/nix/store/f9riik7mrg6rvn9dvg8f9h931wdwhl0n-bws-2.1.0.drv`.
- `bws --version` (prints `2.1.0`) and `bws --help` work.
- `bws completions bash`, `fish`, and `zsh` work, and their output matches the installed completion files.
- `ldd` resolves `libsqlite3.so` to Nix's SQLite 3.54.0.
- `nixfmt --check pkgs/by-name/bw/bws/package.nix` and `git diff --check` pass.
- `NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr 585525 --systems x86_64-linux --eval local --no-shell --no-pr-info --print-result` (nixpkgs-review 4.0.0): passed, 1 package built (`bws`), 0 failed; reused the existing store output.
- Not tested: aarch64-linux, Darwin, and authenticated Bitwarden service operations. The package has no `passthru.tests`.

Automation disclosure: Codex (GPT-6.1) was used for the change, commit message (`Assisted-by:` trailer), validation, and the original PR description; a separate Codex agent reviewed the change and found no issues. Claude Code (Claude Opus 5.5) rewrote this description. The PR author reviewed the change, the validation, and this description.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585525
base-commit: 89b2e42fa993cabbd025e924703e6194a64055d7
