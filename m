From: "takeaship" <takeaship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apm-cli: remove runtime script workaround
Date: Fri, 20 Nov 2026 10:10:12 +0000
Message-ID: <590795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590795
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the Nixpkgs-specific runtime script workaround (`postPatch`, `postInstall`, and `postInstallCheck`) from `apm-cli`.

### Motivation

#558404 added a downstream workaround (`postPatch`, `postInstall`, and `postInstallCheck`) because the upstream Python wheel omits `scripts/runtime/*` and `scripts/github-token-helper.sh`, which are only used by `apm runtime setup` (via `RuntimeManager`), not by APM's package-management features.

Keeping this workaround in Nixpkgs is unnecessary and brittle:

- Upstream's product direction is to deprecate the experimental `apm run` / `apm runtime setup` execution paths and not package the runtime setup scripts in the Python wheel (ref: https://github.com/microsoft/apm/issues/3084#issuecomment-6772155086).
- `apm runtime setup` downloads external tools via npm, pip, or GitHub Releases into `~/.apm/runtimes` (and may edit shell configuration), which is a poor fit for Nix environments where those CLIs are better managed declaratively.
- Removing the workaround aligns `apm-cli` with the official upstream wheel and avoids future build/update breakage from `substituteInPlace --replace-fail`, manual script installation, and `postInstallCheck` as upstream deprecates or removes these paths.

`pythonImportsCheck` and `versionCheckHook` (`doInstallCheck = true`) remain enabled.

### Verification

- `nixfmt --check pkgs/by-name/ap/apm-cli/package.nix`
- `nix build --no-link --print-out-paths .#apm-cli` (passed `pythonImportsCheck` and `versionCheckHook`)
- Installed `.#apm-cli` into an isolated temporary Nix profile (`nix profile add --profile <tmp>/profile .#apm-cli`):
  - Verified `<tmp>/profile/share/apm-cli` is not present
  - Verified `apm --version` reports `Agent Package Manager (APM) CLI version 0.35.0`
  - Verified `apm --help` and `apm runtime list` succeed
  - Verified `apm init --yes` creates `apm.yml` and `apm list` succeeds in a temporary directory

### Automation disclosure

This change, commit message, and PR description were prepared with Antigravity (Gemini), and the isolated-profile verification was run with OpenAI Codex. The author reviewed the diff, PR text, and verification results.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590795
base-commit: 442319e5331ba78e69b2d8cd08f790601a736a1a
