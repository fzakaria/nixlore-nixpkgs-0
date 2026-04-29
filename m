From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Wed, 29 Apr 2026 02:57:01 +0000
Message-ID: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

I've tested `kotlin-lsp` on my NixOS (x86_64) and my work mac (aarch64), both in Neovim, it seems to work well!

Build with `NIXPKGS_ALLOW_UNFREE=1 nix build .#kotlin-lsp --impure`

Replaces #435169 & #492163, improving them by:
- fixing the license
- avoid depending on X11/Wayland packages (the lsp is headless, it has no need for graphical stuff!)
- does not use the deprecated `kotlin-lsp.sh` launcher, but properly wraps the `intellij-server` as instructed in upstream project
- adding support for `.sit` archives used for MacOS (👉 should I move the unpack hook out of the package?)
- adding version check to ensure the binary works in `installCheck` phase

---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514623
base-commit: ce92d77f045a17c8e934ed60447c997e2c34e9a9
