From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxkernel: TSC issues cause nested guest VM boot hang (Hyper-V, kernel 6.18 and later)
Date: Thu, 08 Oct 2026 19:42:59 +0000
Message-ID: <571838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571838
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With the following setup;
- L0: Windows with Hyper-V on bare metal, nested virtualization enabled.
- L1: NixOS host with kernel 6.18.55 (broken), kvm modules loaded.
- L2: NixOS test VM from nixosTests.login, started by QEMU with KVM acceleration and -cpu max

The L2 guest does not complete its boot out of the box. The guest's vCPU sits in HLT with interrupts enabled; the LAPIC timer is armed in TSC-deadline mode but no interrupt arrives.

Digging deeper the KVM-clock is wrong, freezes and jumps around.

### Steps to reproduce

On top of a Windows host, create a Hyper-V guest. Give it a couple of gigabytes RAM and set boot from ISO (build iso from config below).

Enable nested virtualization on the Hyper-V guest; `Set-VMProcessor -VMName <VMName> -ExposeVirtualizationExtensions $true`

Create from a nix-capable host the bootable ISO (it's a basic install image plus kvm modules);
```nix
let
  pkgs = import <nixpkgs> {};
  nixosSystem = import (<nixpkgs> + "/nixos/lib/eval-config.nix");
in
(nixosSystem {
    modules = [
      (
        {
          modulesPath,
          lib,
          pkgs,
          ...
        }:
        {
          imports = [
            "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"
          ];
          system.stateVersion = "26.05";
          nixpkgs.hostPlatform = "x86_64-linux";

          boot.kernelModules = [
            "kvm-amd"
            "kvm-intel"
          ];

          specialisation = {
            k6_12.configuration = {
              system.nixos.tags = [ "k6_12" ];
              boot.kernelPackages = lib.mkForce (pkgs.linuxPackagesFor pkgs.linuxKernel.kernels.linux_6_12);
            };
            # THIS IS CURRENTLY THE KERNEL DEFAULT
            # k6_18.configuration = {
            #   system.nixos.tags = [ "k6_18" ];
            #   boot.kernelPackages = lib.mkForce (pkgs.linuxPackagesFor pkgs.linuxKernel.kernels.linux_6_18);
            # };
            k7_2.configuration = {
              system.nixos.tags = [ "k7_2" ]; # == kernels.latest
              boot.kernelPackages = lib.mkForce (pkgs.linuxPackagesFor pkgs.linuxKernel.kernels.linux_7_2);
            };
          };

          environment.systemPackages = [
            (pkgs.writeShellApplication {
              name = "dbg-run-test";
              runtimeInputs = [ pkgs.nixosTests.login.driverInteractive ];
              text = ''
                nixos-test-driver
              '';
            })
            (pkgs.writeShellApplication {
              name = "dbg-fix-run-test";
              runtimeInputs = [ pkgs.nixosTests.login.driverInteractive ];
              text = ''
                QEMU_OPTS="-cpu max,-kvmclock" QEMU_KERNEL_PARAMS="lapic=notscdeadline" nixos-test-driver
              '';
            })
          ];
        }
      )
    ];
  }).config.system.build.isoImage
```
Boot all specialisations one by one, for each specialisation execute `dbg-run-test` followed by `start_all()`.
Follow the boot log of the L2 guest.

Observe that only on (booted) L1 kernel 6.12 the L2 guest boot reaches multi-user.target.
The L1 kernels 6.18 and 7.2 cause the L2 guest **to hang** during boot.

### Expected behaviour

L2 guests should boot and reach multi-user.target (as normal) without any special configuration nor consideration.

This expected state is reached on (booted) L1 kernel 6.12 out of the box.

This expected state is reached on L1 kernels 6.18 and 7.2 **with additional QEMU arguments**, see contents of/run command `dbg-fix-run-test` for workaround.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I marked this as an issue with the kernel package without being certain. Please adjust the metadata if this is incorrect.

Claude was used to figure out details between different kernel versions and it summarised the workaround (the QEMU arguments).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11pre1086391.151fa4e8ddfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.11pre1086391.151fa4e8ddfd"`
 - nixpkgs: `/nix/store/x83vh1jjpvx6kmf6bsrk6aa52vznpaw1-nixos-26.11pre1086391.151fa4e8ddfd/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/571838
