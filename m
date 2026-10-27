From: "CLEMENTINATOR" <CLEMENTINATOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moonfin: init at 2.6.0
Date: Tue, 27 Oct 2026 09:37:53 +0000
Message-ID: <579599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579599
X-GitHub-Login: CLEMENTINATOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Moonfin](https://github.com/Moonfin-Client/Moonfin-Core), a Flutter client for Jellyfin and Emby, at 2.6.0.

Changelog: https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/2.6.0

Two commits: `maintainers: add clementinator` and `moonfin: init at 2.6.0`.

### Packaging notes

- Built with `flutter347.buildFlutterApplication`, following `fladder`, `finamp` and `kazumi`. `pubspec.lock.json` (unmodified upstream lock) and `git-hashes.json` are committed, and `passthru.updateScript` regenerates both.
- `git-hashes.json` pins three git deps. `media_kit_video` and the Windows-only `media_kit_libs_windows_video` come from the same fork and commit, so they share one hash. The Windows one is unused on Linux, but the helper requires a hash for every git dep in the lock.
- No patches or custom source builders are needed.
- Installs a desktop entry (with the `x-scheme-handler/moonfin` handler) and the icon.
- GPL-2.0-or-later, per the project README.

### AI disclosure

The package was drafted with the help of Claude Code. I reviewed the result and take responsibility for it. I built it, launched it and played a video on x86_64-linux.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579599
base-commit: d0422fbc8c6a28c9e9b4b5f118f2379178c070e2
