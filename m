From: "legacynode" <legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cliamp: align package with upstream Nix definition
Date: Mon, 19 Oct 2026 05:57:32 +0000
Message-ID: <575852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575852
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align cliamp's Nixpkgs package behavior with upstream `nix/package.nix`. Version 2.4.0 is already in master; this PR does not change the version. The standard Go builder on the rebased master uses Go 1.26.10 and builds the package successfully.

- Use `ffmpeg-headless` and retain `yt-dlp` in the runtime wrapper.
- Configure `ALSA_PLUGIN_DIR` with ALSA and PipeWire plugins on Linux.
- Install the canonical upstream `cliamp.desktop` and `Cliamp.png` assets. This covers the same user-facing functionality as #560675 without maintaining duplicate desktop metadata.
- Enable the existing version check during `installCheckPhase`.

Automation disclosure: This contribution was prepared with GPT-5 through Hermes Agent. The original change was manually reviewed; the rebased change awaits human review. On x86_64-linux, the package build, Go test phase, install check, binary version smoke test, wrapper, icon, and desktop entry were verified locally. `nixpkgs-review` was attempted on the previous revision but did not complete: fetching upstream nixpkgs stalled and was cancelled; the rebased revision has not been reviewed with it.

Upstream release: https://github.com/bjarneo/cliamp/releases/tag/v2.4.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575852
base-commit: 41d11e1b44cd563a582376e8f9602e393a2dabf3
