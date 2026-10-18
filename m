From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/switchable-system: binfmt emulation allows switching into system with incompatible bootloader
Date: Sun, 18 Oct 2026 17:27:07 +0000
Message-ID: <575674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575674
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

With `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` active on an x86 system it is possible to build and switch into an ARM configuration (including an ARM bootloader). This system won't be able to boot and roll back any more, and has to be recovered with a live image.

### Steps to reproduce

1. have a system with x86 architecture with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` set
2. `sudo nixos-rebuild switch --flake .#my-aarch64-server` (forgetting `--target-host root@my-aarch64-server` by mistake); this will deploy the ARM server config onto the laptop and kill your desktop environment, forcing you to reboot
3. reboot
4. be unable to boot (see screenshot)

### Expected behaviour

There should be a switch inhibitor to prevent one from doing this.

### Screenshots

https://github.com/user-attachments/assets/c7bb6104-9213-4a4f-b8ff-16adb9861572

### Additional context
This can be used to reproduce my issue. It will produce the above screenshot as build output.
```nix
let
  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/be29768cc24f309d77c467c4e099b9825d22a1b2.tar.gz";
  pkgs = import nixpkgs { system = "x86_64-linux"; };
  arm =
    (import "${nixpkgs}/nixos/lib/eval-config.nix" {
      modules = [
        {
          nixpkgs.hostPlatform = "aarch64-linux";
          boot.loader.systemd-boot.enable = true;
          fileSystems."/" = { device = "/dev/vda"; fsType = "ext4"; };
          system.stateVersion = "26.05";
        }
      ];
    }).config.system.build.toplevel;
in
pkgs.testers.runNixOSTest {
  name = "cpu-family-repro";
  nodes.machine = {
    virtualisation.useBootLoader = true;
    virtualisation.useEFIBoot = true;
    boot.loader.systemd-boot.enable = true;
    boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
    virtualisation.additionalPaths = [ arm ];
  };
  testScript = ''
    machine.wait_for_unit("multi-user.target")
    machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${arm}")
    print(machine.execute("${arm}/bin/switch-to-configuration boot 2>&1")[1])
    print(machine.succeed("ls -R /boot/EFI; cat /boot/loader/loader.conf"))
    machine.shutdown()
    machine.start()
    machine.wait_for_console_text("No bootable option")
    machine.screenshot("broken")
    machine.crash()
  '';
}
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.05 (Yarara), 26.05.20260921.1e8bc65`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/0c7qm6wkgdg9dd3ws34vvg9xacdwa0dq-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575674
