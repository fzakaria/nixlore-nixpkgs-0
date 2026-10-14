From: "Muddyblack" <Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixdatifier, nixdatifier-cli: init at 2.2.0
Date: Wed, 14 Oct 2026 21:49:17 +0000
Message-ID: <574161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [nixdatifier](https://github.com/Muddyblack/nixdatifier), a tool for NixOS generations, package diffs, flake input updates, store cleanup and dev environments. I am the upstream author and add myself as maintainer.

- `nixdatifier`: the Qt window and tray app, which also includes the command line.
- `nixdatifier-cli`: only the command line and interactive terminal view, without Qt. Both install `bin/nixdatifier`, so this one has `meta.priority = 10` and loses to the window app if both are installed.

The shell helpers get their runtime tools appended to `PATH` (`--suffix`), so `nix`, `sudo` and the setuid `pkexec` already on the system always win. `passthru.updateScript` is `nix-update-script`.

Disclosure per the automation/AI policy: the package files, commits and this description were written with Claude Code (claude-opus-5-5); the commits carry `Assisted-by:` trailers. Opened as a draft until I have reviewed it myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574161
base-commit: 7f3165dc6c1df4ba5de2a0e8b434f3dfc473626b
