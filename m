From: "igorvolocRC" <igorvolocRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Mon, 27 Jul 2026 21:28:50 +0000
Message-ID: <546440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440
X-GitHub-Login: igorvolocRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the OpenCode CLI and desktop client from 1.18.4 to 1.18.7.

In addition to refreshing the source and Bun dependency hashes, this:

- aligns the desktop package with upstream's Electron 42 major version;
- repairs the Darwin CLI build by re-signing Bun's generated Mach-O before it is executed; and
- fixes the Darwin desktop launcher so Electron can find its helper applications inside the app bundle.

Upstream release notes:

- https://github.com/anomalyco/opencode/releases/tag/v1.18.5
- https://github.com/anomalyco/opencode/releases/tag/v1.18.6
- https://github.com/anomalyco/opencode/releases/tag/v1.18.7

Additional verification:

- `opencode --version` reports `1.18.7`.
- CLI completion generation and Darwin signature verification pass.
- `opencode-desktop` starts, launches its sidecar, and reaches `server ready`.
- Both packages evaluate for `x86_64-linux` and `aarch64-linux`; they were not built on Linux locally.
- `nixfmt --check` and `git diff --check` pass.

Automation disclosure: OpenCode using `openai/gpt-5.6-sol` assisted with implementation, testing, commit preparation, and this PR description. The changes and test results were reviewed during the working session.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (`opencode` and `opencode-desktop` built on `aarch64-darwin`.)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546440
base-commit: 30397cda72ca5d9585f388bd922262e232840406
