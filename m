From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codiff: init at 1.20.0
Date: Tue, 03 Nov 2026 15:06:50 +0000
Message-ID: <582711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582711
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Codiff](https://github.com/nkzw-tech/codiff) is a minimal local diff viewer for reviewing and committing Git changes, built on Electron.

Built from source on the system `electron_45`, with `node-pty` and `native-keymap` rebuilt against its headers. Notes for reviewers:

- `bin/codiff` is the CLI (opens the current directory), and the desktop entry starts the app directly so it reopens the last repository.
- The in-app updater is a no-op on the system Electron (`app.isPackaged` is false). The local dev-server probe is patched out.
- `withAutoHideMenuBar ? false` opt-in hides the Linux menu bar the way upstream does on other platforms.
- Only `x86_64-linux` is listed because it is only the platform I have to build and test on. `aarch64-linux` and Darwin are not attempted yet, if anyone interested to try and build on other platform I would be very appreciated.
- [`pahole`](https://search.nixos.org/packages?channel=unstable&show=pahole&query=pahole) also ships a `bin/codiff`, so the two collide when installed together. Not sure if I need to do anything with this.
- The in-app "Install Terminal Helper" is patched to link the wrapped `bin/codiff` instead of the bare `bin/codiff.js`, which needs a system `node`. It isn't needed when `codiff` is already on `PATH`.
- The in-app "Install Skill" symlinks the agent skills into this store path, so the links break once it is garbage-collected. Linking them declaratively avoids that, e.g. with Home Manager:
  ```nix
  home.file.".claude/skills/codiff".source = "${pkgs.codiff}/lib/codiff/claude/skills/codiff";
  ```
AI disclosure: this package and PR description were drafted with Claude Code (Claude Opus 5.5), and I reviewed, tested, and daily drive the package for a few weeks. The commit carries the `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/582711
base-commit: 709a54766773a5517e3160a9af3427b0b32e32af
