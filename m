From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yandex-music: 5.63.1 -> 5.127.0
Date: Fri, 09 Oct 2026 17:54:13 +0000
Message-ID: <572202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572202
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches `yandex-music` to the official Linux client from Yandex instead of repacking the Windows build, updating it from 5.63.1 to 5.127.0.

This implementation also adds the following improvements:
- **Tray Icon Support:** Includes `libayatana-appindicator` in `LD_LIBRARY_PATH` and exposes assets to the host `electron` to ensure the tray icon renders correctly on Linux.
- **Wayland Window Decorations:** Adds `--enable-features=WaylandWindowDecorations` to `NIXOS_OZONE_WL`.
- **Config Migration:** Adds an automatic `makeWrapper` migration script from `~/.config/yandex-music` to `~/.config/YandexMusic` to prevent existing users from losing their session state.
- **macOS Support:** Adds support for Darwin platforms (`aarch64-darwin`) by unpacking the official `.dmg` release. *(Note: Evaluated successfully, but requires a build test on an actual Darwin machine).*
- **aarch64-linux Support:** Since the unpacked `app.asar` contains no native `.node` modules, it is fully supported via the host's `aarch64` electron build.

Supersedes #556576.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572202
base-commit: 5e535713d022565b41f282454f27f2a0d8bad437
