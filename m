From: "IlyasKhallouki" <IlyasKhallouki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hypruse: init at 0.15.0
Date: Tue, 10 Nov 2026 15:18:31 +0000
Message-ID: <586180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586180
X-GitHub-Login: IlyasKhallouki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hypruse is an MCP server and shell CLI for Hyprland. AI agents use it to read windows and workspaces through hyprctl, take screenshots with grim, type with wtype and press app controls through AT-SPI. I'm the upstream author and I'll maintain the package.

Homepage: https://github.com/IlyasKhallouki/hypruse

Packaging choices:

- hyprctl is left out by default. It has to match the compositor that is running, and a Hyprland session already puts it on PATH. `withHyprctl = true` appends the one from nixpkgs.
- grim, wtype, wl-clipboard, imagemagick and busctl (from systemdMinimal) are appended to PATH, not prepended, so the session's own copies win.
- keymap.py gets the libxkbcommon path substituted in. ctypes.util.find_library returns nothing on NixOS, and without the library, typing keys into a background window refuses every character.
- The unit tests run in the sandbox: 1101 pass and 4 skip. The skipped ones need dbus-daemon or ImageMagick. In the sandbox the first hits a socket path that is too long and the second has no fonts, so I left both out of the check inputs. Upstream's pytest config deselects the tests that need a live Hyprland session.

It was built on x86_64-linux with the sandbox on, and `--version`, `--help`, `doctor` and an MCP initialize plus tools/list were run against the built binary. It has not been built on aarch64-linux.

I used Claude Code (Claude Opus 5.5) to write the package expression and this description, and to build and test the package in a Docker container with Nix, as described above. The package commit has an Assisted-by trailer. I'm responsible for the PR and will answer reviews myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586180
base-commit: 9d728d6a9126894a3d28b84afaeb9be772079b78
