From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] writers: use build binaries in `check` to fix cross compilation
Date: Sun, 25 Oct 2026 11:19:13 +0000
Message-ID: <578753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578753
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
```
$ nix-build --expr '((import ./. {}).pkgsCross.aarch64-multiplatform.nixos {
    services.btrfs.autoScrub.enable = true;
  }).config.systemd.units."btrfs-scrub@.service".unit'
```
which would previously fail like:
```
building '/nix/store/95nbdjsasnira5mdhkz1wk3c8cggflzc-pythoncheck.sh.drv'...
pythoncheck.sh> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 26: /nix/store/ysn4605h6j75l3c9nd4wd4wn5fpbh2in-dash-aarch64-unknown-linux-gnu-0.5.13.5/bin/dash: cannot execute binary file: Exec format error
error: builder for '/nix/store/95nbdjsasnira5mdhkz1wk3c8cggflzc-pythoncheck.sh.drv' failed with exit code 126;
       last 1 log lines:
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 26: /nix/store/ysn4605h6j75l3c9nd4wd4wn5fpbh2in-dash-aarch64-unknown-linux-gnu-0.5.13.5/bin/dash: cannot execute binary file: Exec format error
       For full logs, run:
            nix log /nix/store/95nbdjsasnira5mdhkz1wk3c8cggflzc-pythoncheck.sh.drv
error: 1 dependencies of derivation '/nix/store/j2qs14w9vmvjfnxjm07kfpva9ykphjig-unit-btrfs-scrub-.service.drv' failed to build
```
or a more detached repro:
```
$ nix-build -E "(import ./. {}).pkgsCross.aarch64-multiplatform.writers.writePython3 ''hello'' {} ''
    print('hello world')
  ''"
```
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
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578753
base-commit: 4fa2332e7a9c1e003e83b11477d6a97355199a3a
