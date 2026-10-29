From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hokum: init at 0.1.3
Date: Thu, 29 Oct 2026 16:18:24 +0000
Message-ID: <580575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580575
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Hokum](https://github.com/anomalyco/hokum), a freedesktop notification daemon for Wayland drawn with Rune, at its latest stable release, **0.1.3**.

- Builds from source using `rustPlatform.buildRustPackage`.
- Installs the upstream desktop entry, D-Bus activation file, and systemd user unit with Nix store paths.
- Uses `copyDesktopItems`, `makeBinaryWrapper`, and `autoPatchelfHook` for integration and runtime dependencies.
- Configures `passthru.updateScript` with `nix-update-script` to track stable `vX.Y.Z` releases and update source/Cargo hashes.
- Lists the submitter, `dtvillafana`, as maintainer.

Release: https://github.com/anomalyco/hokum/releases/tag/v0.1.3

### Validation and draft status

Validation completed on **x86_64-linux**:

- `nix fmt -- pkgs/by-name/ho/hokum/package.nix` passes.
- Metadata evaluation with `config.checkMeta = true` and update-script evaluation pass.
- `nix-build -A hokum --option sandbox true --no-out-link` succeeds.
- All **37 upstream tests pass**, with none skipped.
- The installed executable passes `hokum --version`, `hokum --help`, and `hokum check <upstream themes/capsule.kdl>`.
- The executable's own dynamic loader resolves all linked libraries; installed desktop, D-Bus, and user-service files were inspected.

`nixpkgs-review pr 580575 --checkout commit --eval local --package hokum --tests --systems x86_64-linux --no-shell --option sandbox true` passes on the single squashed commit `cbc49abf984e48816a661b3fea9406bf6ee3c1d9`. The results were posted with `nixpkgs-review post-result`. Local `nixpkgs-vet` also passes.

Additional tests pass in an isolated headless Sway/private D-Bus session using Vulkan lavapipe: notification delivery, dismiss/invoke/dismiss-all controls, DND read/on/JSON/toggle with saved configuration, settings-window forwarding, and headless settings/card rendering. The installed desktop file passes `desktop-file-validate`, and the user service passes `systemd-analyze --user verify --man=no`.

No other architectures or NixOS VM tests were run locally. `passthru.tests`, global `tests.hokum`, and `nixosTests.hokum` do not exist; core-library tests are not applicable. Darwin is unsupported by this Linux-only package. The user's normal notification daemon was not replaced, and manual interaction on the normal desktop is not claimed.

Commit history is one logical addition, `hokum: init at 0.1.3`, retaining the required assistance trailer. Squashing did not change the file tree.

This PR remains a **draft** pending the submitter's final manual review before marking ready for review.

### Automation disclosure

The package definition, commit message, and this PR description were prepared with **OpenCode using OpenAI GPT-6.1 Sol**. The commit includes `Assisted-by: OpenCode (GPT-6.1 Sol)`. Validation uses nixpkgs' formatter, Nix evaluation, and sandboxed Nix builds. The submitter remains responsible for reviewing and understanding the contribution before marking it ready.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580575
base-commit: 7c038e96f294e97d197e9d5d91e13da562343629
