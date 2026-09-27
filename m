From: "evanscastonguay" <evanscastonguay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] omac: init at 1.4.7
Date: Sun, 27 Sep 2026 17:12:11 +0000
Message-ID: <567564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567564
X-GitHub-Login: evanscastonguay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Omac](https://github.com/evanscastonguay/omac), a keyboard-driven tiling window manager for macOS: windows sit side by side, never overlap, and are driven from the keyboard with [Omarchy](https://omarchy.org)'s keybindings. It is an unofficial project, not affiliated with Omarchy. MIT license.

Release notes for this version: https://github.com/evanscastonguay/omac/releases/tag/v1.4.7

#### Why a binary package

This installs the upstream release archive, like `aerospace` does (`sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`).

- The app is signed with the upstream Developer ID. macOS ties the Accessibility permission a window manager needs to the app's designated requirement. A build from source would be ad-hoc signed, so the permission would not carry over from one rebuild to the next. `dontFixup = true` keeps the bundle byte for byte. The store copy passes `codesign --verify --deep --strict` and has the same CDHash as the release archive extracted with `ditto`.
- The source is not public yet. I will publish it in the same repository, github.com/evanscastonguay/omac, with the first release after the open-source cutover, planned for mid-October 2026. Today that repository holds the release binaries, the installer, the README, the MIT `LICENSE` and `THIRD_PARTY_NOTICES.md`. The same two files ship inside the bundle, in `Contents/Resources`.

#### Packaging notes

- The package is `aarch64-darwin` only because upstream ships one arm64 build. The app needs macOS 14 or later.
- It uses `fetchurl` and `unzip` with an explicit `sourceRoot` instead of `fetchzip`. The archive has two top-level entries, the app folder and ditto's `__MACOSX/`. With `fetchurl`, the hash is the `Omac-arm64.zip.sha256` the release publishes.
- The release is signed but not notarized. Store paths carry no quarantine attribute, so Gatekeeper does not assess them, and the app launches from the store (tested below).
- `bin/omac` is a symlink to the CLI inside the bundle (`Contents/Helpers/omac`). This release has no `--version` flag. `versionCheckHook` finds `omac 1.4.7` in the usage text that `omac --version` prints.
- `passthru.updateScript = nix-update-script { }`. After rewinding the file to 1.4.6, running `maintainers/scripts/update.nix --argstr package omac` gives back this file byte for byte.
- The Accessibility grant is keyed to the signature, not the path, so it survives upgrades to a new store path. For a stable app path, the copies that nix-darwin makes (`/Applications/Nix Apps`) and home-manager makes also work, and they keep the login item pointing at a live bundle after garbage collection. Both were checked on a hosted runner ([run](https://github.com/evanscastonguay/omac-ci-probe/actions/runs/36284523183)).

#### How it was tested

The tests ran with this diff applied to `master` (bedf38b33b7a), on a GitHub-hosted `macos-26` runner (macOS 26.6.2, Nix 2.35.2, `sandbox = true`) and on `ubuntu-24.04-arm` runners:

- `nix-build -A omac` and `nix build .#omac` produce the same store path. The closure is the package alone (8.5 MiB, no runtime references).
- `codesign --verify --deep --strict` passes, and the designated requirement and CDHash match the release. The store copy has no quarantine xattr.
- `result/bin/omac --help`, `spec-path`, `default-spec` and `version` run. `open result/Applications/Omac.app` starts the app from the store, and the CLI reaches it (`agent 1.4.7 running`). After an Accessibility grant (written into the runner's TCC database), `omac status` shows `accessibility true` and `tap true`, and `omac bindings` lists the bindings.
- These upstream CI checks, run the same way outside NixOS/nixpkgs, all pass:
  - `nixfmt --check` on both files
  - `nix-build ci -A fmt.check` (0 files changed)
  - `nix-build ci -A parse`
  - `nix-build ci -A nixpkgs-vet` against the base ("Validated successfully")
  - `lib/tests/maintainers.nix`
  - `ci/eval` on aarch64-darwin, aarch64-linux and x86_64-linux, with diff and compare. The result is 1 package added on darwin, 0 Linux rebuilds, labels `10.rebuild-darwin: 1-10` and `10.rebuild-linux: 0`.
- `nixpkgs-review wip --staged` on aarch64-darwin built 1 package: `omac`. nixpkgs-review 4.0.0 also lists `vm-test-run-testers-lychee-link-check-run` as removed. This diff does not touch it, and `ci/eval` reports 0 removed packages on every system.

Workflow and logs: https://github.com/evanscastonguay/omac-ci-probe/actions/runs/36322809121 (branch `f13-nixpkgs`).

This is my first contribution to Nixpkgs, so `maintainers: add evanscastonguay` comes first. I am the upstream author and will maintain the package.

#### Automation/AI disclosure

I prepared this PR with Claude Code (Claude Opus 5.5). It wrote the package expression, the maintainer entry, both commit messages, this description, and the CI workflow that checked them (linked above). I have reviewed the diff and this description, and I am responsible for this contribution. Both commits carry an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [ ] x86_64-linux (not applicable: `meta.platforms = [ "aarch64-darwin" ]`. Eval on this system passes and adds nothing.)
  - [ ] aarch64-linux (not applicable, for the same reason. Eval passes and adds nothing.)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (not applicable: macOS application)
  - [ ] [Package tests] at `passthru.tests`. (none: the `versionCheckHook` install check runs in every build instead)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (not applicable; `lib/tests/maintainers.nix` passes with the new entry)
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (`wip --staged` on this exact diff, before opening)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (not applicable: new package)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. (not applicable)
  - [ ] Module update: when the change is significant. (not applicable)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567564
base-commit: e2113362f466b1d6c0c1b06bdf1438d14cbc0cd2
