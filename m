From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages.system76{,-io}: install modules through modules_install
Date: Sun, 18 Oct 2026 19:27:25 +0000
Message-ID: <575724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575724
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxPackages.system76` and `linuxPackages.system76-io` copy their modules into `$out` by hand, bypassing the Kbuild module installation.  Since #571181, `kernelModuleMakeFlags` makes Kbuild sign each module with kmodigest during `modules_install`, which also writes `<module>.ko.cer` next to it, and `aggregateModules` merges the certificates of all external modules into `modules.cer`.  The hand-copied modules have no certificates, so building a NixOS system with `hardware.system76.enableAll` fails:
```
cat: misc/system76-thelio-io.ko.cer: No such file or directory
cat: misc/system76-io.ko.cer: No such file or directory
cat: misc/system76.ko.cer: No such file or directory
```
Neither upstream Makefile has an install target, so both packages now call the Kbuild `modules_install` target directly, as @emilazy suggested for `zenpower` in https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6235759112.  Kbuild strips, signs, and compresses the modules and writes their certificates.  The modules stay under `misc/`, and `DEPMOD=true` leaves depmod to `aggregateModules`.

`INSTALL_MOD_STRIP=1` keeps the modules stripped.  They used to be installed uncompressed, so the stdenv strip phase removed their debug information, but they are now compressed during installation, before that phase runs.  Without it, `system76.ko.xz` grows from about 15 KB to 131 KB on 7.3-rc7.

Ref #575192

## Testing

On x86_64-linux, I built `config.system.modulesTree` of a minimal NixOS configuration with `hardware.system76.enableAll = true` for `linuxPackages` (6.18.57) and `linuxPackages_latest` (7.2.11):

- On master (0f871d272eae), both fail with the error above.
- With this PR, both build.  Every System76 module is signed, stripped, and compressed, and its certificate is merged into `modules.cer`.

The same change, applied as an override in my own configuration, also fixes its module tree build with `linuxPackages_testing` (7.3-rc7).

cc @ahoneybun

This PR was prepared with Claude (claude-opus-5-5); I reviewed and tested the changes myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575724
base-commit: a251471680da92c13937f13e613dad61e78d94c4
