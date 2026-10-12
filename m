From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] chatgpt: validate artifacts and write update metadata atomically
Date: Mon, 12 Oct 2026 23:45:27 +0000
Message-ID: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Validate release metadata and downloaded artifacts before publishing source.json. Select exactly one chatgpt record for each Linux architecture; reject missing, empty or duplicate required fields. Check Linux SHA256, size and Debian package/version/architecture, expected artifact URLs, and Darwin archive size. Write JSON beside its destination and rename only after successful generation.

The unchanged-release check compares Linux metadata hashes and requires a well-formed Darwin hash pin. Malformed pins trigger a refresh.

## Related discussion

- [The original Linux updater discussion](https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5385878511) describes release maintenance requirements.
- [The alternative Linux package proposal](https://github.com/NixOS/nixpkgs/pull/571829) discusses mutable artifact availability. It closed without merging and does not supersede this updater validation.
- [The historical update-platform discussion](https://discourse.nixos.org/t/proposal-skip-packages-unsupported-on-the-build-platform-for-r-ryantm/75952) concerns the former Darwin-only package. The current updater maintains both Linux architectures and Darwin.

## Validation

- Earlier ARM fixture validation passed before this final merge review. In the final review, all 18 fixture tests pass on x86_64-linux and aarch64-darwin; the ARM dependency limitation is recorded below. Fixtures use real Debian control archives, XML, JSON and Nix hash tooling; release fetching and prefetching use local stubs.
- Tests cover valid and unchanged updates, unrelated/ambiguous package paragraphs, duplicate fields including empty trailing duplicates and duplicates with absent or tab spacing, cross-record field borrowing, malformed Darwin pins, bad digest/size/control fields, invalid archives, unexpected URLs, JSON generation failure and temporary-file cleanup.
- The original updater accepts a checksum mismatch and truncates source.json after failed generation; both regressions are rejected without changing the original file after this patch.
- No version bump or live release update was made. These checks compare artifacts with feed metadata; APT or Sparkle signature authentication is outside this change.

## nixpkgs-review

Reviewed head `5dc23b44a95f` with nixpkgs-review 4.0.0, the merge checkout and `--tests`, explicitly targeting `chatgpt` on x86_64-linux, aarch64-linux and aarch64-darwin. The default-backend app builds on all three systems. All 18 updater fixtures pass on x86_64-linux and aarch64-darwin.

The ARM fixture cannot build its Nix 2.34.8 dependency: that dependency's util, expression and store test runners fail before the updater fixtures execute. A separate `--checkout base --package nix --systems aarch64-linux` review reproduces the same failures in the exact same Nix derivation, `/nix/store/3jsijx5mdc8ibfi6wm2ba95y7qq7xp7g-nix-2.34.8.drv`, without this PR. This is a baseline dependency limitation, not a successful ARM fixture run. No failures or dependency checks were ignored or disabled.

GHA comparison reports zero package rebuilds. nixpkgs-review 4.0.0 treats this legitimate empty result as unavailable data, so GHA evidence was inspected separately and the package/tests review used explicit local target evaluation. The test now selects `lib.getBin nix` so only the CLI output is requested, instead of implicitly selecting Nix's development output. This does not bypass Nix's own checks when its CLI must be built from source.

## Merge danger

Stricter validation intentionally rejects unexpected future artifact layouts. The change affects release maintenance and is reversible.

Prepared with Codex using GPT-6.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573416
base-commit: 267cf2c647cb6c99bac1764dd1dabda9bd99f76c
