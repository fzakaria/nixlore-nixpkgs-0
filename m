From: "milas0" <milas0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/antigravity: add new module
Date: Mon, 23 Mar 2026 10:42:18 +0000
Message-ID: <502511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502511
X-GitHub-Login: milas0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a new nixos module for the Antigravity code editor.

The module closely follows the existing `programs.vscode` module and provides the following functionality:
- `programs.antigravity.enable`
- `programs.antigravity.defaultEditor`
- `programs.antigravity.package`
- `programs.antigravity.extensions`
- `programs.antigravity.finalPackage`

It uses `vscode-with-extensions.override` to customize the Antigravity package with extensions, mirroring the behavior of the VS Code module. This allows users to declaratively install extensions and optionally set Antigravity as the default editor.

### Example configuration
This enables the application, sets it as the default editor and installs the pkgs.vscode-extensions.bbenoist.nix VScode plugin.
```nix
{
  programs.antigravity = {
    enable = true;
    defaultEditor = true;
    extensions = with pkgs.vscode-extensions; [
      bbenoist.nix
    ];
  };
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Verified $EDITOR override when defaultEditor = true
- [x] Verified module loads correctly via nixos-option
- [x] Verified extensions loads and works correctly.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502511
base-commit: 3b4e1cfcb7dbfa53cdff2ec7d80a56e2c3a88017
