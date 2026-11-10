From: "e-jigsaw" <e-jigsaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] codatum-cli: init at 0.52.0
Date: Tue, 10 Nov 2026 05:24:34 +0000
Message-ID: <585923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585923
X-GitHub-Login: e-jigsaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add Codatum CLI (`cdm`) 0.52.0 and register e-jigsaw as its maintainer in a separate commit.

Codatum CLI provides terminal access to Codatum notebooks, catalogs, and SQL queries.

- Homepage: https://codatum.jp/cli
- Documentation: https://cli-docs.codatum.com/
- Changelog: https://cli-docs.codatum.com/cli/changelog
- Fetch version-pinned binaries directly from the official distribution server, with per-platform SHA256 hashes.
- Mark the package as `unfree` and `binaryNativeCode`; no CLI-specific license file is bundled in the inspected archive. The contributor, who works at PLAID (the provider of Codatum), has confirmed that there is no licensing concern with submitting this package definition, which fetches binaries directly from the official distribution server. This does not imply a grant of binary redistribution rights.
- Use `autoPatchelfHook` on Linux and preserve the embedded binary payload with `dontStrip`.
- Check `cdm --version` during installation. Updates should be managed through Nix, not `cdm update`.

### Validation

- aarch64-darwin: built from this nixpkgs checkout; `cdm --version` and `cdm --help` passed.
- x86_64-linux: the initial package definition was built and installed on an Ubuntu host using Nix with a different nixpkgs revision; version and help commands passed. The submitted definition has been evaluated, but has not yet been rebuilt there against this PR's base revision.
- aarch64-linux: evaluation only; not built or run.
- `nixfmt --check` and `git diff --check` passed.
- Authentication and service API operations have not been tested.
- At head `df047a984711b376e9e424d3642e09e5b21fd3e0`, the PR workflow passed, including commit lint and nixpkgs-vet. The separate Test workflow is awaiting approval (`action_required`), so it is not yet verified.

### Automation disclosure

The package definition, maintainer entry, commit messages, and this PR description were prepared with Pi using OpenAI gpt-6-astra. Both commits include an `Assisted-by:` trailer. Validation used Nix builds/evaluation, the package's version check hook, CLI smoke checks, nixfmt, and git diff checks. The contributor has completed their review and confirmed that there are no outstanding human-review or licensing blockers to requesting review.

Commit subjects now follow the Nixpkgs commit conventions.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585923
base-commit: 4f0bf23e22fdaefaaa10b50360e14a0cac749156
