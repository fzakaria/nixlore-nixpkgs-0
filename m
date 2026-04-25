From: "eliezio" <eliezio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zinit: fix installation path of share/ files
Date: Sat, 25 Apr 2026 19:59:31 +0000
Message-ID: <513440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513440
X-GitHub-Login: eliezio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `share/git-process-output.zsh` and `share/rpm2cpio.zsh` files were installed directly into `$out/share/zinit/` instead of the expected `$out/share/zinit/share/` subdirectory. This broke zinit's runtime lookups since it resolves these files relative to `$ZINIT[BIN_DIR]/share/`:

- `share/git-process-output.zsh` is referenced by [`zinit-install.zsh`, line 431](https://github.com/zdharma-continuum/zinit/blob/v3.14.0/zinit-install.zsh#L431) , by [`zinit-autoload.zsh`, line 2007](https://github.com/zdharma-continuum/zinit/blob/v3.14.0/zinit-autoload.zsh#L2007), and by [`scripts/install.sh`, line 104](https://github.com/zdharma-continuum/zinit/blob/v3.14.0/scripts/install.sh#L104).
- `share/rpm2cpio.zsh` is referenced by [`zinit-install.zsh`, line 1703](https://github.com/zdharma-continuum/zinit/blob/v3.14.0/zinit-install.zsh#L1703).

Refs: https://github.com/zdharma-continuum/zinit/blob/v3.14.0

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513440
base-commit: 8e105958c905ac4a5e28f1a7118481d38be6b228
