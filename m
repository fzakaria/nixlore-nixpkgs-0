From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] limine-install-ng: init at 0.1.0
Date: Tue, 17 Nov 2026 13:14:06 +0000
Message-ID: <589509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **nixos/limine: render static global config in Nix**
- **limine-install-ng: init at 0.1.0**
- **nixos/limine: add enableNg option to use limine-install-ng**

Currently, `nixos/modules/system/boot/loader/limine/limine-install.py` requires `python3` (with `psutil`) and `nix-env` at bootloader installation time. This pulls a lot into the closure for every system that uses Limine, which is not ideal.
```
/nix/store/<hash>-nix-2.35.6                                        166.5 MiB
/nix/store/<hash>-limine-12.9.4                                      37.3 MiB
/nix/store/<hash>-limine-install.json                               167.4 MiB
/nix/store/<hash>-python3-3.14.10-env                               214.4 MiB
/nix/store/<hash>-limine-install.py                                 317.6 MiB
/nix/store/<hash>-limine-install.sh                                 317.6 MiB
```
So I think we can use Rust, Go, or any other compiled language to implement the installer, which would be much smaller and faster. I chose Rust because we have already used it in other places, such as `switch-to-configuration-ng`.

Additionally, `limine-install.json` no longer pulls `nix`, `sbctl`, or `efibootmgr` into the closure unless they are actually needed (`enableNg = false`, `secureBoot.enable = true`, or `efiSupport && canTouchEfiVariables && !efiInstallAsRemovable`).

After the rewrite, the default closure size is much smaller:
```
/nix/store/<hash>-bash-5.3p20                                        38.3 MiB
/nix/store/<hash>-limine-install-0.1.0                               47.8 MiB
/nix/store/<hash>-limine-12.9.4                                      37.3 MiB
/nix/store/<hash>-limine-install.json                                37.3 MiB
/nix/store/<hash>-limine-install.sh                                  50.4 MiB
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589509
base-commit: bf725955b2a86f8a35ffc70708f5a884304d5886
