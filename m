From: "mradalbert" <mradalbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Fri, 14 Nov 2025 19:47:05 +0000
Message-ID: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After update from 25.05 to current [nixos-unstable](https://github.com/NixOS/nixpkgs/commit/c5ae371f1a6a7fd27823bc500d9390b38c05fa55) (systemd 257.10 -> 258.1) `nixos-rebuild switch` fails with provided output if `/boot/loader/random-seed` does not exist and systemd-boot is used.

`$ NIXOS_INSTALL_BOOTLOADER=1 /nix/var/nix/profiles/system/bin/switch-to-configuration boot` fixes the issue but removing said file introduces problem again.

### Steps to reproduce

Remove `/boot/loader/random-seed` and try to `nixos-rebuild switch`

### Expected behaviour

Module allows to handle this issue

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 452, in <module>
    main()
    ~~~~^^
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 435, in main
    install_bootloader(args)
    ~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 339, in install_bootloader
    installed_out = run(
                    ~~~^
        [f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}", "status"],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        stdout=subprocess.PIPE,
        ^^^^^^^^^^^^^^^^^^^^^^^
    ).stdout
    ^
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 58, in run
    return subprocess.run(cmd, check=True, text=True, stdout=stdout)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/2gcl8s7879s6pa9jyvvf2n3ak0f3wpfk-systemd-258.1/bin/bootctl', '--esp-path=/boot', 'status']' returned non-zero exit status 1.
Failed to install bootloader
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/ah37wi4xgy08a6bpmdim7k3yrhg0hl7v-nixos-system-tuf-25.11.20251112.c5ae371/bin/switch-to-configuration switch' returned non-zero exit status 1.
```
### Additional context

Why does it matter? My setup uses Self Encrypting Drive to lock boot partition read-only until password is provided during initramfs stage. This provides extra security in multiboot environments. Unfortunately systemd-boot [fails to boot if it can't overwrite this file](https://github.com/systemd/systemd/issues/30462). The solution is to remove this file and disable `systemd-boot-random-seed.service` from generating it after boot. This workaround served me well since over a year. After update to current `nixos-unstable` this is no longer viable. Maybe new flag (`--random-seed=yes/no`) introduced to `bootctl` of https://github.com/systemd/systemd/pull/32802 could be used to solve this issue?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@julienmalka

---
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461676
