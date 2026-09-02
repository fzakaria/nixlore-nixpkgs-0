From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] forte: init at 1.1.0
Date: Wed, 02 Sep 2026 15:07:01 +0000
Message-ID: <559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559180
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Forte](https://github.com/willfish/forte), a desktop music player. Internet radio works out of the box; a local library plus Subsonic and Jellyfin servers are optional. Playback is built on mpv.

https://github.com/user-attachments/assets/eec038d6-2bb4-47b1-8766-2f8954c1144e

Package the `v1.1.0` release with `buildGoModule` under `pkgs/by-name/fo/forte`. The custom build steps cover the parts that the standard Go builder cannot handle directly:

- Build and embed the Svelte frontend with `buildNpmPackage`.
- Patch the vendored Wails GTK code on Linux and provide the WebView2 embed placeholders required while vendoring.
- Install the desktop entry, application icons and themed tray icons on Linux.
- Build an application bundle and wrapper on Darwin.
- Run the upstream Go tests and `versionCheckHook`.

Changelog: https://github.com/willfish/forte/releases/tag/v1.1.0

Tested on `x86_64-linux` against NixOS/nixpkgs `master` at `b1cf5c8fe0f6`: sandboxed `nix build -f . forte`, upstream Go tests (`ok github.com/willfish/forte`), `versionCheckHook` (`forte 1.1.0`), `forte --help`, installed desktop/icon assets, and `nixpkgs-review rev -r fork -b master HEAD` (one package built: `forte`).

Automation/AI disclosure: OpenAI Codex (`GPT-5`) audited the upstream-authored package expression against current nixpkgs, checked the custom Wails and platform-specific build logic, replayed it onto current `master`, ran the verification above, and assisted with the commit and PR text. The package expression itself was prepared in the Forte upstream repository for transfer into nixpkgs. I reviewed the final contribution, understand the custom build phases, and remain responsible for the submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559180
base-commit: 7fbf3c0e4848662cc6743d28f03c427ee7d95905
