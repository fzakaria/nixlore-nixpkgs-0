From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whisrs: 0.1.30 -> 0.2.0, fix desktop integration
Date: Thu, 05 Nov 2026 16:06:57 +0000
Message-ID: <583670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583670
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update whisrs from 0.1.30 to 0.2.0, including the packaging adjustments needed for the new agent overlay and NixOS setup flow. Supersedes #583635 and includes the version/hash update with maintainer authorship.

- Declare the embedded Inter fonts' OFL license and install their copyright/license file.
- Use an absolute store path for the daemon in the systemd user unit.
- Provide wl-clipboard on the CLI and daemon PATH for clipboard operations.
- On NixOS, replace the uinput setup repair action with instructions to enable hardware.uinput.enable and configure uinput group membership declaratively. This covers both denied access and a missing device. Other distributions retain upstream behavior.

Upstream releases: [0.1.31](https://github.com/y0sif/whisrs/releases/tag/v0.1.31), [0.1.32](https://github.com/y0sif/whisrs/releases/tag/v0.1.32), [0.2.0](https://github.com/y0sif/whisrs/releases/tag/v0.2.0). These add agent support, local Whisper language and dictation fixes, a configuration TUI, profiles, and speech detection. No configuration migration is required; restart the daemon after upgrading. Agent executables remain user-configured runtime dependencies.

Validation: `nix build -f . whisrs --no-link` passed on x86_64-linux. Both installed binaries report 0.2.0. Verified the installed absolute service path, wl-clipboard wrapper PATH, and font license file. Package evaluation and `git diff --check` passed. Desktop interaction has not been tested. Draft pending maintainer review.

Implementation and this PR description were assisted by Codex (gpt-6.1-sol).

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583670
base-commit: fc15a328dce793e524f3add482ae0c0502f1a35f
