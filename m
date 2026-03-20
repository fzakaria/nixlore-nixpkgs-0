From: "jjthiessen" <jjthiessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot: Unconditional aes_generic kernel module references
Date: Fri, 20 Mar 2026 22:02:01 +0000
Message-ID: <501777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501777
X-GitHub-Login: jjthiessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `aes_generic` module has been removed from Linux 7.0+ as part of larger crypto module reorganisation. My understanding is that the generic implementation/existing functionality is accessible via the `aes` module (without needing a separate generic implementation module anymore).

All static references to `aes_generic` (_i.e.,_ in `nixos/modules/system/boot/luksroot.nix` and `nixos/modules/system/boot/stratisroot.nix`) should instead be conditioned on `boot.kernelPackages.kernel.version` for compatibility with mainline/testing kernels.

See logs for details.

### Steps to reproduce

* Use LUKS or Stratis
* Set `boot.kernelPackages = pkgs.linuxPackages_testing;`

### Expected behaviour

IT WORKS!

### Screenshots

_No response_

### Relevant log output

```console
========================================================================================== Stderr ===========================================================================================
nixos-rebuild: warning: --fast is deprecated, use --no-reexec instead
building the system configuration...
these 4 derivations will be built:
  /nix/store/cp18pjpvmdhasrrayj24091y3r1baflv-linux-7.0-rc3-modules-shrunk.drv
  /nix/store/bh51l3mfk9hbxn2lscdaj89n52kln4p0-initrd-linux-7.0-rc3.drv
  /nix/store/mx46k6knx7y4kczyc8qdjs4sq66n0dh8-boot.json.drv
  /nix/store/zf8x68g6npwrhm8qgrfiasyxh8sn22c0-nixos-system-europa-26.05.20260318.b40629e.drv
building '/nix/store/cp18pjpvmdhasrrayj24091y3r1baflv-linux-7.0-rc3-modules-shrunk.drv'...
linux> kernel version is 7.0.0-rc3
linux> root module: aes
linux>   copying dependency: /nix/store/b1zhkk01gzpdlv2d1xdkwhy3lijz6mnd-linux-7.0-rc3-modules/lib/modules/7.0.0-rc3/kernel/arch/x86/crypto/aesni-intel.ko.xz
linux>   copying dependency: /nix/store/b1zhkk01gzpdlv2d1xdkwhy3lijz6mnd-linux-7.0-rc3-modules/lib/modules/7.0.0-rc3/kernel/drivers/crypto/padlock-aes.ko.xz
linux> root module: aes_generic
linux> modprobe: FATAL: Module aes_generic not found in directory /nix/store/b1zhkk01gzpdlv2d1xdkwhy3lijz6mnd-linux-7.0-rc3-modules/lib/modules/7.0.0-rc3
error: Cannot build '/nix/store/cp18pjpvmdhasrrayj24091y3r1baflv-linux-7.0-rc3-modules-shrunk.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bl1nckzf45sysz3as5sb9qkc1czdqmf6-linux-7.0-rc3-modules-shrunk
error: Cannot build '/nix/store/bh51l3mfk9hbxn2lscdaj89n52kln4p0-initrd-linux-7.0-rc3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lx5dagy5bca2cdk4x5fk7kdw82416vm1-initrd-linux-7.0-rc3
error: Cannot build '/nix/store/mx46k6knx7y4kczyc8qdjs4sq66n0dh8-boot.json.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/07242m9bkxlh1c58mmw8cqrhy9a3yjiq-boot.json
error: Cannot build '/nix/store/zf8x68g6npwrhm8qgrfiasyxh8sn22c0-nixos-system-europa-26.05.20260318.b40629e.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/z92ynhlf575bmqyy7nd3y20wnby8401z-nixos-system-europa-26.05.20260318.b40629e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/nix/store/2xc9llxq99b51495llzswx4li62agkmg-source#nixosConfigurations."europa".config.system.build.toplevel' --no-link --option keep-going true --option accept-flake-config true --print-build-logs --show-trace' returned non-zero exit status 1.

Return Code: 1

1 hosts failed with an error. Check the logs above
```

### Additional context

My workaround for LUKS (because I was too lazy to address this properly for everybody and submit a PR).

```
boot.initrd.luks.cryptoModules =
  let
    defaultModules = options.boot.initrd.luks.cryptoModules.default;
    deprecated = lib.optionals (lib.versionAtLeast config.boot.kernelPackages.kernel.version "7.0") [
      "aes_generic"
    ];
  in
  lib.subtractLists deprecated defaultModules;
```

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-rc3, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501777
