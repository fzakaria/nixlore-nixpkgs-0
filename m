From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Wed, 14 Oct 2026 20:50:16 +0000
Message-ID: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the new official [Epic Games Launcher for Linux](https://launcher.epicgames.com/).

The launcher is closed source. It's a Tauri 2 app, but since the source isn't available, the Tauri build helpers can't be used.

Epic ships it both as an AppImage and as a `.deb`. The package uses the `.deb`, which only contains Epic's binary, `libEOSSDK` and the `.desktop` file, so everything else comes from nixpkgs. The EOS SDK can't be packaged separately, because it's only downloadable behind a login.

The launcher runs in `steam.buildRuntimeEnv`, like `heroic`. Windows games are run through GE-Proton, which the launcher downloads by itself, and its `proton` script needs `python3` and Steam's multiarch FHS.

I've set `PROTON_USE_WOW64=1` directly, since I think it's a sane default: without it, 32-bit Windows programs would run in Wine's classic mode, which needs 32-bit libraries the env doesn't provide, while the new WoW64 mode only needs the 64-bit ones. nixpkgs has also deprecated the old WoW64 Wine (`wineWowPackages`) in favor of the new one (`wineWow64Packages`).

The public download link always points to the latest build. It redirects to a versioned URL (`Builds/EGLv2/<version>+<build>/…`), so `src` uses that URL. `passthru.updateScript` follows the same redirect to bump `version` and `build`.

## Try it

You're welcome to try it, e.g. log in, download and run a game:
```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:no-mood/nixpkgs/epic-games-launcher-init#epic-games-launcher
```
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

AI disclosure: I used Claude Code (an LLM-based assistant) to inspect the AppImage, draft the derivation and update script, and draft this description. I reviewed everything and tested the package myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574139
base-commit: f426ec118adf7f5903f8fb72bc043422182e47e4
