From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] antigravity-hub: add darwin support
Date: Thu, 24 Sep 2026 10:42:46 +0000
Message-ID: <566473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566473
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `aarch64-darwin` support for `antigravity-hub`.

Google publishes signed `Antigravity.app` zip archives alongside the Linux tarballs. This change:
- Adds the `aarch64-darwin` source (`x86_64-darwin` is no longer supported by Nixpkgs).
- On Darwin, installs `Antigravity.app` into `$out/Applications` with a `makeWrapper` launcher at `$out/bin/antigravity`; fixup is skipped to keep the code signature intact.
- Makes `update.sh` read the macOS manifest as well, update the Darwin hash, and refuse to update when the Linux and macOS releases differ.

The Linux derivation only gains `dontFixup = false` (checked with `nix-diff`), so Linux behaviour is unchanged.

Known limitation on Darwin: the app's built-in auto-updater still runs and, when a newer release exists, prompts for a password to install a helper tool. The update cannot apply to the read-only store path. The default lives in `app.asar`, which is covered by the bundle's code signature and Electron's asar integrity check, so it cannot be patched without breaking the signature. Users can turn it off with the auto-update toggle in the app's settings, which stores `"autoCheckForUpdates": "false"` in `~/Library/Application Support/Antigravity/app_storage.json`.

*Disclosure: packaging and PR summary assisted by Claude Code (Claude Opus 5.5).*

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566473
base-commit: 7110cd7e531493ac84c63866678f03f2e8bd1308
