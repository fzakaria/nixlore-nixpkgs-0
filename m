From: "witchwildterror" <witchwildterror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: doesn't install bootloader if launched with --sudo flag
Date: Wed, 18 Feb 2026 00:20:37 +0000
Message-ID: <491557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491557
X-GitHub-Login: witchwildterror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

if nixos-rebuild-ng is launched as a regular user as `nixos-rebuild --install-bootloader --sudo switch` it doesn't actually install bootloader (systemd-boot in my case). if launched as `sudo nixos-rebuild --install-bootloader switch` everything works fine.

### Steps to reproduce

1. run `nixos-rebuild --install-bootloader --sudo switch` as regular user
2. systemd-boot isn't installed

### Expected behaviour

systemd-boot is installed

### Screenshots

_No response_

### Relevant log output

```console
~ $ nixos-rebuild -v --sudo --install-bootloader switch
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."sss".config.system.build.nixos-rebuild', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/5mgwsa4z0fsz3p5mqvcr047anlq0pns3-nixos-rebuild-ng-26.05\n', stderr=None
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."sss".config.system.build.toplevel', '--no-link', '-v'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['test', '-f', PosixPath('/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3/nixos-version')], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['sudo', 'nix-env', '-p', PosixPath('/nix/var/nix/profiles/system'), '--set', PosixPath('/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3')], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['test', '-d', '/run/systemd/system'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['sudo', 'systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '-E', 'NIXOS_NO_CHECK', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', PosixPath('/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3/bin/switch-to-configuration'), 'switch'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '1'}
Checking switch inhibitors... done
activating the configuration...
setting up /etc...
reloading user units for pk...
restarting sysinit-reactivation.target
Done. The new configuration is /nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3
~ $ sudo nixos-rebuild -v --install-bootloader switch
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."sss".config.system.build.nixos-rebuild', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/5mgwsa4z0fsz3p5mqvcr047anlq0pns3-nixos-rebuild-ng-26.05\n', stderr=None
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."sss".config.system.build.toplevel', '--no-link', '-v'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['test', '-f', PosixPath('/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3/nixos-version')], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['nix-env', '-p', PosixPath('/nix/var/nix/profiles/system'), '--set', PosixPath('/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3')], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['test', '-d', '/run/systemd/system'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '-E', 'NIXOS_NO_CHECK', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', PosixPath('/nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3/bin/switch-to-configuration'), 'switch'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '1'}
Checking switch inhibitors... done
Copied "/nix/store/5j9cg6adv3d2l403fcfklz4lmf9fd0l8-systemd-258.3/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/5j9cg6adv3d2l403fcfklz4lmf9fd0l8-systemd-258.3/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Random seed file /boot/loader/random-seed successfully refreshed (32 bytes).
Created EFI boot entry "Linux Boot Manager".
activating the configuration...
setting up /etc...
reloading user units for pk...
restarting sysinit-reactivation.target
Done. The new configuration is /nix/store/czgr77d1v2g682lf3845yl62hnp2cj95-nixos-system-sss-26.05.20260213.a82ccc3
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`
```

### Notify maintainers

@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491557
