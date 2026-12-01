From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cider-2: fix StartupWMClass and Wayland wrapper flags
Date: Tue, 01 Dec 2026 06:05:58 +0000
Message-ID: <595957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595957
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes two packaging issues in `cider-2`:

1. **Fix `StartupWMClass` in `cider-2.desktop`**: The upstream `.deb` ships `cider.desktop` with `StartupWMClass=Cider`, while the running Electron window reports `wmclass` as `cider`. Because `package.nix` renames `cider.desktop` to `cider-2.desktop`, desktop environments (such as GNOME / Dash to Dock) fail to match the window to the desktop entry and display a generic placeholder icon. Replacing `StartupWMClass=Cider` with `StartupWMClass=cider` restores icon and dock matching.
2. **Fix shell parameter expansion escaping in `makeWrapper`**: `--add-flags` previously used `\$\{...\}\}` inside a Nix multiline string, which wrote literal `$\{NIXOS_OZONE_WL:+...\}\}` into `bin/cider-2` and passed a malformed `--enable-wayland-ime=true}}` flag to the binary. Switched to the standard `\''${...}` escaping used across nixpkgs.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595957
base-commit: b656a54ab7ae1a483213566a1db9b93530765b69
