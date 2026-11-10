From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geph: 0.2.102 -> 5.9.1, gephgui-wry: 5.7.2 -> 5.9.1
Date: Tue, 10 Nov 2026 09:12:38 +0000
Message-ID: <586008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586008
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps both packages to Geph 5.9.1.

In 5.9 the engine moved out of the GUI: `gephgui-wry` now only talks to a privileged `geph5` manager over a control socket. `geph` therefore builds the `geph5` submodule pinned by gephgui-pkg v5.9.1, and `gephgui-wry` reuses that package instead of building the workspace twice. The GUI also drops its own updater and `pac-cmd`.

The NixOS service is proxy-only now, and `services.geph.manager` is added for the desktop application and full-tunnel VPN. macOS support is dropped from `gephgui-wry`, since upstream's signed installer already sets up the privileged daemon there.

Note that `geph5-client` now rejects configuration files containing unknown keys, so configs written for older versions (which may still carry `vpn:` or `vpn_fd:`) have to be cleaned up. VPN mode is no longer handled by the client service either; it requires `services.geph.manager` to be enabled.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/586008
base-commit: dc76b9c21f50f058ef066b84bef0dfc47272325b
