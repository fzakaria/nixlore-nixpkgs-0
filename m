From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telegram-for-mac: init at 12.10.282985
Date: Tue, 08 Sep 2026 05:46:12 +0000
Message-ID: <561151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561151
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `telegram-for-mac`: the native Swift Telegram client for macOS ("Telegram for macOS", <https://macos.telegram.org/>, source at <https://github.com/overtake/TelegramSwift>).

This is a different application from the existing [`telegram-desktop`](https://search.nixos.org/packages?channel=unstable&query=telegram-desktop#show=telegram-desktop) (tdesktop, C++/Qt, cross-platform).

Supersedes #403243. Related prior attempt: #326770.

### Notes

- Claude Code (claude-fable-5) assisted with this PR. I reviewed every change and every verification result.
- Building from source is not feasible for this package, due to:
  - It requires the full Xcode, which nixpkgs cannot provide.
  - Source code lags binary release for >1 year (master's last commit: 2025-07-29; current release: 12.10, 2026-08-24). For this reason, this package is tagged as `license = unfree`, even though the git repository is GPL-2.0.
  - Forks must register their own Telegram API credentials.

### Testing

- Built on aarch64-darwin (`sandbox = relaxed`). The bundle is universal (`lipo -archs`: `x86_64 arm64`), and `codesign --verify --deep --strict` passes on the installed app.
- `passthru.updateScript` tested end to end: pinned the package to 12.9.282555 and ran `maintainers/scripts/update.nix`, which bumped it back to 12.10.282985 with the correct hash.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561151
base-commit: 77542989f34bcc2a59853d26c4bbc58a1a5b9c41
