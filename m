From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.virtualbox: enable module signing during install
Date: Sat, 17 Oct 2026 20:24:59 +0000
Message-ID: <575381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575381
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the virtualbox module in a NixOS configuration fails with the following error:
```
structuredAttrs is enabled
created 16 symlinks in user environment
structuredAttrs is enabled
kernel version is 6.18.57
cat: misc/vboxnetflt.ko.cer: No such file or directory
cat: misc/vboxnetadp.ko.cer: No such file or directory
cat: misc/vboxdrv.ko.cer: No such file or directory
```
This happens, because the bundled `Makefile-footer.gmk` passes `CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL=` to the kernel's modules_install, so the modules were installed unsigned and without the per-module certificate that the kmod aggregator expects next to every external module since PR #571181.

Set `VBOX_ALLOW_MODULE_SIGNING=1` and propagate `kernelModuleMakeFlags` (which routes the signing rule to the deterministic `kmodigest`), so `modinst` signs the modules and emits `vboxdrv.ko.cer` and friends alongside them.

Assisted-by: Kilo Code (GLM-5.3-Flash)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested with
```
nix build --impure --expr '
  ((import ./. {}).nixos ({ config, ... }: {
    boot.extraModulePackages = [ config.boot.kernelPackages.virtualbox ];
  })).config.system.modulesTree
'
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575381
base-commit: bbc2d0b08757e872014f7304fdedc447837c1370
