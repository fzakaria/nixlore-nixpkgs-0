From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Thu, 16 Jul 2026 02:38:23 +0000
Message-ID: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a tool that builds keymaps for various OSs. As such, it should be usable in a derivation to build these keymaps. Adding a setup hook allows for that.

This can be useful to prepare keymap files for use with `services.xserver.xkb.extraLayouts` in a nicer `TOML` format (see sources in the test given below for how much nicer it is). I intend to write a flake to wrap all those things together as I'm unsure it has its place in general NixOS modules.

~A test can be found here: https://git.sr.ht/~xaltsc/kalamine-builder-test/ (don't forget to `nix flake update` if I force push changes).~ Tests are now within this package.

I didn't quite know where to put the documentation for how to use the package as a `nativeBuildInput`, so I put it as a commentary above `setupHooks`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`. (Binaries were not touched, but functionality of the setup hook has been tested)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542443
base-commit: 3035ece35cb85e8c4b9a8d5d71408c4dc6b0b17b
