From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-${version}-modules: postBuild doesn't handle monolithic kernels correctly
Date: Sat, 05 Dec 2026 17:17:43 +0000
Message-ID: <598031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598031
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

The post-build script for `linux-<kver>-modules` (which seems to come directly from https://github.com/NixOS/nixpkgs/blob/release-26.11/pkgs/os-specific/linux/kmod/aggregator.nix ) has this code in it to handle monolithic kernels (`CONFIG_MODULES=n`):
```sh
if ! test -d "$out/lib/modules"; then
  echo "No modules found."
  # To support a kernel without modules
  exit 0
fi
```
With the current default kernel for 26.11 (6.18, I think) a monolithic kernel build creates the directory `$out/lib/modules` but _leaves it empty_, so this check fails to detect a kernel without modules. The script then goes on to the next step:
```sh
kernelVersion=$(cd $out/lib/modules && ls -d *)
if test "$(echo $kernelVersion | wc -w)" != 1; then
   echo "inconsistent kernel versions: $kernelVersion"
   exit 1
fi
```
I'm not sure exactly how, but the first line of this winds up setting `kernelVersion` to `.` (yes, literally the one-character string "`.`") ... which passes the test, so it goes ahead and tries to run `depmod`, which crashes because it (correctly) does not consider `.` to be a valid Linux kernel version number.

The full build log is just
```
created 0 symlinks in user environment
kernel version is .
depmod: ERROR: Bad version passed .
```
### Steps to reproduce

`nix build` the reproducer flake below, you should get the following error (after a lot of build log spew):
```
kernel-modules> created 0 symlinks in user environment
kernel-modules> kernel version is .
kernel-modules> depmod: ERROR: Bad version passed .
error: builder for '/nix/store/522107x2rqbrdn0xiqkw6vp4ybmg07qg-kernel-modules.drv' failed with exit code 1;
       last 3 log lines:
       > created 0 symlinks in user environment
       > kernel version is .
       > depmod: ERROR: Bad version passed .
       For full logs, run:
             nix log /nix/store/522107x2rqbrdn0xiqkw6vp4ybmg07qg-kernel-modules.drv
```
### Minimal reproducer
```nix
{
  # Sat, 05 Dec 2026 11:49:54 -0500
  # https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst ->
  # https://releases.nixos.org/nixos/26.11/nixos-26.11.937.dd3cfcafd316/nixexprs.tar.zst?lastModified=1796288735&rev=dd3cfcafd3168dacca0c76edcb40f60247041ade
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/dd3cfcafd3168dacca0c76edcb40f60247041ade";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      # NB this config produces a kernel that isn't useful for anything
      #  besides demonstrating the problem with the modules derivation
      kconfig = pkgs.writeTextFile {
        name = "minimal.kconf";
        text = ''
          CONFIG_BLK_DEV_INITRD=n
          CONFIG_FW_LOADER=n
          CONFIG_MODULES=n
          CONFIG_RUST=n
          CONFIG_SWAP=n
          CONFIG_TMPFS=n
        '';
      };
    in
      {
        # I believe this is what system.modulesTree winds up being evaluated
        # to, in a complete nixos build that sets boot.kernelPackages to the
        # pkgs.linuxPackagesFor expression embedded in this expression
        packages.${system}.default =
          pkgs.aggregateModules [
            (nixpkgs.lib.getOutput "modules"
              (pkgs.linuxPackagesFor
                (pkgs.linuxManualConfig {
                  inherit (pkgs.linuxKernel.packageAliases.linux_default.kernel)
                    src version modDirVersion;
                  configfile = kconfig;
                  # the handful of settings that need to be known at eval time
                  # are not accurately computed from `configfile` due to a
                  # disagreement between the NixOS modules for building kernels
                  # and the actual Kconfig program about what "=n" means, so
                  # we have to restate them here
                  config = {
                    CONFIG_BLK_DEV_INITRD = "n";
                    CONFIG_FW_LOADER = "n";
                    CONFIG_MODULES = "n";
                    CONFIG_RUST = "n";
                    CONFIG_SWAP = "n";
                    CONFIG_TMPFS = "n";
                  };
                })).kernel
            )
          ];
      };
}
```
### Expected behaviour

Build should succeed

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
fetching github input 'github:NixOS/nixpkgs/nixpkgs-unstable'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65-gentoo, Gentoo, 2.18, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/zack/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vp8af34wgdp0yci449aaifqihvc1g9pz-lix-2.95.4/share`
 - nixpkgs: `/nix/store/xq4ak5n54ijwm70j6z20pmicvfkjmz0f-source`

### Notify maintainers

@ElvishJerricco

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598031
