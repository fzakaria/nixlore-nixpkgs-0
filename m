From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xtables-addons: init at 3.31 and adjust iptables
Date: Sun, 06 Sep 2026 18:39:38 +0000
Message-ID: <560635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560635
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds iptables addons such as `TARPIT` target which, when configured correctly, is fantastic for teaching web-scrapers some respect ;-]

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Quick start

### Build **without** Kernel modules
```nix
{
  config,
  ...
}:
let
  nixpkgs_xtables-addons = import /home/s0ands0/git/hub/NixOS/nixpkgs/wt/xtables-addons { };

  iptables = nixpkgs_xtables-addons.iptables.override {
    xtablesAddons = true;
  };
in
{
  networking.firewall = {
    enable = true;
    package = iptables;
  };
}
```
### Build **with** Kernel modules
```nix
{
  config,
  ...
}:
let
  nixpkgs_xtables-addons = import /home/s0ands0/git/hub/NixOS/nixpkgs/wt/xtables-addons { };

  xtables-addons = nixpkgs_xtables-addons.xtables-addons.override {
    kernel = config.boot.kernelPackages.kernel;
  };

  iptables = nixpkgs_xtables-addons.iptables.override {
    inherit xtables-addons;
    xtablesAddons = true;
  };
in
{
  networking.firewall = {
    enable = true;
    package = iptables;
  };

  boot.extraModulePackages = [
    xtables-addons
  ];
}
```
______

## Notes

After re-build the following may be useful to check things built correctly;

`modprobe --dry-run --verbose -b /run/current-system/kernel-modules xt_CHAOS`

`modinfo "/run/current-system/kernel-modules/lib/modules/$(uname -r)/updates/xt_CHAOS.ko.xz"`

... Because, by default, `modprobe` (and friends) check `/run/booted-system/kernel-modules` not the `current-system` sub-directory.  Which is a sane default!

After reboot modules _should_ be available without special paths, they were for me :-]

Which means, **after reboot**, it should be possible to auto-load via;
```nix
  boot.kernelModules = [
    "xt_TARPIT"
    # ...
  ];
```
A list of available modules may be generated via;
```bash
ls /run/current-system/kernel-modules/lib/modules/$(uname -r)/updates/xt_*.ko.xz |
  awk 'BEGIN {
    FS="/";
  }
  {
    gsub(".ko.xz$", "");
    print $NF;
  }'
```
... Or via;
```bash
ls ~/git/codeberg/jengelh/xtables-addons.git/wt/master/extensions/xt_*.c |
  awk 'BEGIN {
    FS="/";
  }
  {
    gsub(".c$", "");
    print $NF;
  }'
```
As of 2026-09-06 to load all available modules (which is untested) may require something similar to;
```nix
  boot.kernelModules = [
    "xt_asn"
    "xt_CHAOS"
    "xtondition"
    "xt_DELUDE"
    "xt_DHCPMAC"
    "xt_DNETMAP"
    "xt_ECHO"
    "xt_fuzzy"
    "xt_geoip"
    "xt_ife"
    "xt_IPMARK"
    "xt_ipp2p"
    "xt_ipv4options"
    "xt_length2"
    "xt_LOGMARK"
    "xt_lan"
    "xt_PROTO"
    "xt_psd"
    "xt_quota2"
    "xt_SYSRQ"
    "xt_TARPIT"
  ];
```
______

## Warnings

Using `kernelModuleMakeFlags` within `makeFlags` list results in build errors;
```
/nix/store/<NAR_00>-gcc-15.3.0/bin/gcc  -shared  -o libxt_CHAOS.so libxt_CHAOS.oo -L/nix/store/<NAR_01>-iptables-1.8.13-lib/lib -lxtables ;
/nix/store/<NAR_02>-binutils-2.46/bin/ld.bfd: cannot find crti.o: No such file or directory
/nix/store/<NAR_02>-binutils-2.46/bin/ld.bfd: cannot find -lgcc_s: No such file or directory
```
______

## Attributions

- [Codeberg -- `jengelh/xtables-addons`](https://codeberg.org/jengelh/xtables-addons)
- [GitHub -- NixOS/nixpkgs -- `pkgs/by-name/ch/chipsec/package.nix`](https://github.com/NixOS/nixpkgs/blob/7f546b4208bd576c24a4922bd25198bafbc1bdd0/pkgs/by-name/ch/chipsec/package.nix)
- [NixOS Wiki -- Linux kernel -- Out of tree kernel modules](https://wiki.nixos.org/wiki/Linux_kernel#Out-of-tree_kernel_modules)
- [NixOS discourse -- How to add a local package to `boot.extraModulePackages`](https://discourse.nixos.org/t/how-to-add-a-local-package-to-boot-extramodulepackages/36614)
- [Practicing Pragmatism -- Building kernel modules on NixOS](https://blog.prag.dev/building-kernel-modules-on-nixos)

______

## Edits and updates

### 2026-09-06 20:54

I believe I've satisfied the CI/CD linter(s), however, also believe adjustments to `nixos/modules/services/networking/firewall.nix` may make things somewhat easier for users, so would be open to maybe implementing reasonable suggestions there

Also also, I think `meta.platforms` should be added to `xtables-addons`, and am tempted to yoink this value from `iptables.meta.platforms`, but figured it wise to hold-off on force pushing that change until told that's a bad/good idea

I've tested that `iptables -N test && iptables -A test -p tcp -j TARPIT` executes without errors, but am reasonably certain instructions from [Gist -- flaviovs](https://gist.github.com/flaviovs/103a0dbf62c67ff371ff75fc62fdded3) would be wiser to adopt

### 2026-10-03 16:40

Rebased to latest, and greatest, `origin/nixos-unstable` because recent flake update caused Kernel complaints during firewall compiling/build steps

Oh, and also yoinked `meta.platforms` from base `iptables` package, because my past self failed to do that x-]

Things again seem to be functional at runtime :tada: `iptables -N test && iptables -A test -p tcp -j TARPIT && iptables -L test -vn`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560635
base-commit: 05da7e7f3bbc18d3d8e9faba687483372c053c4d
