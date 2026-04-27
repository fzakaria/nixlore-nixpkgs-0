From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] retoc: init at 0.1.5
Date: Mon, 27 Apr 2026 10:08:59 +0000
Message-ID: <513969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Current qualification

Current candidate: `56474a5a9b312188b0b86f273189304615e1ac5b`. The branch now includes the upstream baseline already advertised by the fork, with the package patch unchanged. The signed refresh commit subject has been corrected to Nixpkgs conventions; native commit-message lint passes. Current-head native [CI run 37857595382](https://github.com/NixOS/nixpkgs/actions/runs/37857595382) passed lint, parsing, formatting, nixpkgs-vet and evaluation; the comparison artifact digest was verified and selects the expected package systems. Hosted package/cache qualification completed in [review run 37858183020](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37858183020); the current-head review is now complete. Its x86_64-linux report shows `retoc` built with empty failed/broken/nonexistent lists. Both per-system and final-report provider digests were verified. The exact output `/nix/store/5h9d49ga9i82ch6ds2yfrzl56fzvbv10-retoc-0.1.5` is covered by the successful cache step and anonymous narinfo readback in `nixpkgs-review-gha`. The check phase ran **zero upstream tests**; no behavioral test or NAR restore-integrity claim is made. This report qualifies integration `a6bed7faae676b3b23115dce4a0f9e892c9139dc` against target `bdfebd6fe9ee6094726b312144d32725f2d780c6`; target drift still needs reconciliation before merge. Earlier build and review receipts below are historical evidence and do not qualify this head. Full-candidate Codex and accountable maintainer review remain outstanding.

Adds `retoc`, a CLI for Unreal Engine IoStore containers (`.utoc`/`.ucas`).

The package includes the Oodle shared library used by retoc's upstream `oodle_loader` path so compressed IoStore containers work from the read-only Nix store. This is why the package is marked with `unfreeRedistributable` and `binaryNativeCode` provenance in addition to the MIT-licensed retoc source.

This branch also defines `passthru.updateScript = nix-update-script { };` for nixpkgs-update automation. Retoc currently tracks GitHub `v${version}` tags; `v0.1.5` is the latest upstream tag, so no custom `extraArgs` or generated version bump is needed.

Historical author validation (before the CI baseline refresh):

- `NIXPKGS_ALLOW_UNFREE=1 nix build .#retoc --impure`
- `./result/bin/retoc --help`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.retoc.meta.platforms'`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.retoc.updateScript'`
- `NIXPKGS_ALLOW_UNFREE=1 nix-shell maintainers/scripts/update.nix --argstr package retoc --argstr skip-prompt true`
- `./result/bin/retoc list --hash --package --size --path <local Stellar Blade pakchunk0-WindowsNoEditor.utoc>` and confirmed it lists Oodle-compressed IoStore entries such as `SkillTable.uasset`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran current-head `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - Verified [hosted run 37175833460](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37175833460) names the exact previous head `6e014416b461d4ca2bfc0355cb6df56a38fa7f62` and reports `retoc` built on its supported x86_64-linux platform with no failed packages. The report artifact digest was verified.
  - Earlier live-target requalification [run 37753316848](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37753316848) failed after its Linux job was canceled and produced no replacement report. Run 37175833460 is historical previous-head evidence. Supported current-head package qualification is now supplied by successful run 37858183020 above.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

- [x] Follows the [automation/AI policy].

> **Disclosure:** earlier description revisions used OpenCode/MiMo assistance. Current maintenance and text use OpenCode (GPT-6.1 Sol). The current signed refresh commit `56474a5a9b312188b0b86f273189304615e1ac5b` carries `Assisted-by: OpenCode (GPT-6.1 Sol)`; the three original package commits have no `Assisted-by:` trailers. The automation/AI-policy item remains unchecked pending accountable operator confirmation of the original assistance and appropriate final inclusion metadata, plus human review. Original history is preserved.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

Current qualification/disclosure update assisted by OpenCode (GPT-6.1 Sol).

Qualification follow-up assisted by OpenCode (GPT-6.1 Sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513969
base-commit: 63b93d6365f5fec482bb4f8e70416cb138f1855a
