From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/initrd: race condition between devices and systemd-modules-load
Date: Sun, 27 Jul 2025 05:22:36 +0000
Message-ID: <428775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428775
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Devices in `sysroot-nix.mount` do not correctly depend on all the modules needed. This causes a race condition between `systemd-modules-load.service` and the individual device mount targets.


Once in the emergency shell, doing `vgchange -ay` and exiting the shell allows the boot to continue successfully.

This is a LVM on LUKS on LVM(raid) on LVM(linear) setup.

### Steps to reproduce

https://github.com/gauravjuvekar/nixos_common/blob/9484e2ee8ffa91cb59355ba2f79d04333bcbef66/hosts/dt.sc.gjuvekar.com/hardware-configuration.nix#L25-L26


### Expected behaviour

All FS targets depend on systemd-modules-load.

### Screenshots

_No response_

### Relevant log output

```console
Jul 26 00:17:26 dt lvm[737]:   Can't process LV vgRaid1Disks3/raid1Disks3: raid1 target support missing from kernel?
Jul 26 00:17:26 dt lvm[737]:   0 logical volume(s) in volume group "vgRaid1Disks3" now active
Jul 26 00:17:26 dt systemd[1]: lvm-activate-vgRaid1Disks3.service: Main process exited, code=exited, status=5/NOTINSTALLED
Jul 26 00:17:26 dt systemd[1]: lvm-activate-vgRaid1Disks3.service: Failed with result 'exit-code'.
...
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'dm_raid'
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'dm_snapshot'
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'dm_crypt'
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'nls_cp437'
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'nls_iso8859_1'
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'raid1'
Jul 26 00:17:26 dt systemd-modules-load[300]: Inserted module 'vfat'
Jul 26 00:17:26 dt systemd[1]: Finished systemd-modules-load.service.
...
Jul 26 00:17:46 dt systemd[1]: dev-disk-by\x2duuid-cd0dbc3d\x2d7458\x2d4d11\x2d8a00\x2df9ea61baaea8.device: Job dev-disk-by\x2duuid-cd0dbc3d\x2d7458\x2d4d11\x2d8a00\x2df9ea61baaea8.device/start timed out.
Jul 26 00:17:46 dt systemd[1]: Timed out waiting for device dev-disk-by\x2duuid-cd0dbc3d\x2d7458\x2d4d11\x2d8a00\x2df9ea61baaea8.device.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for systemd-cryptsetup@main_os_crypt.service.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for cryptsetup.target.
Jul 26 00:17:46 dt systemd[1]: cryptsetup.target: Job cryptsetup.target/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: systemd-cryptsetup@main_os_crypt.service: Job systemd-cryptsetup@main_os_crypt.service/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: dev-disk-by\x2duuid-cd0dbc3d\x2d7458\x2d4d11\x2d8a00\x2df9ea61baaea8.device: Job dev-disk-by\x2duuid-cd0dbc3d\x2d7458\x2d4d11\x2d8a00\x2df9ea61baaea8.device/start failed with result 'timeout'.
Jul 26 00:17:46 dt systemd[1]: dev-disk-by\x2duuid-e8c01229\x2d6f85\x2d482c\x2da89c\x2d5a15f7b9892b.device: Job dev-disk-by\x2duuid-e8c01229\x2d6f85\x2d482c\x2da89c\x2d5a15f7b9892b.device/start timed out.
Jul 26 00:17:46 dt systemd[1]: Timed out waiting for device dev-disk-by\x2duuid-e8c01229\x2d6f85\x2d482c\x2da89c\x2d5a15f7b9892b.device.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for sysroot-nix.mount.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for initrd-find-nixos-closure.service.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for initrd.target.
Jul 26 00:17:46 dt systemd[1]: initrd.target: Job initrd.target/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: initrd.target: Triggering OnFailure= dependencies.
Jul 26 00:17:46 dt systemd[1]: initrd-find-nixos-closure.service: Job initrd-find-nixos-closure.service/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for initrd-fs.target.
Jul 26 00:17:46 dt systemd[1]: initrd-fs.target: Job initrd-fs.target/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: initrd-fs.target: Triggering OnFailure= dependencies.
Jul 26 00:17:46 dt systemd[1]: sysroot-nix.mount: Job sysroot-nix.mount/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for sysroot-var-log.mount.
Jul 26 00:17:46 dt systemd[1]: sysroot-var-log.mount: Job sysroot-var-log.mount/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for sysroot.mount.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for sysroot-run.mount.
Jul 26 00:17:46 dt systemd[1]: sysroot-run.mount: Job sysroot-run.mount/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for initrd-root-fs.target.
Jul 26 00:17:46 dt systemd[1]: initrd-root-fs.target: Job initrd-root-fs.target/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: initrd-root-fs.target: Triggering OnFailure= dependencies.
Jul 26 00:17:46 dt systemd[1]: sysroot.mount: Job sysroot.mount/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: Dependency failed for initrd-root-device.target.
Jul 26 00:17:46 dt systemd[1]: initrd-root-device.target: Job initrd-root-device.target/start failed with result 'dependency'.
Jul 26 00:17:46 dt systemd[1]: initrd-root-device.target: Triggering OnFailure= dependencies.
Jul 26 00:17:46 dt systemd[1]: dev-disk-by\x2duuid-e8c01229\x2d6f85\x2d482c\x2da89c\x2d5a15f7b9892b.device: Job dev-disk-by\x2duuid-e8c01229\x2d6f85\x2d482c\x2da89c\x2d5a15f7b9892b.device/start failed with result 'timeout'.
Jul 26 00:17:46 dt systemd[1]: systemd-ask-password-console.path: Deactivated successfully.
Jul 26 00:17:46 dt systemd[1]: Stopped systemd-ask-password-console.path.
Jul 26 00:17:46 dt systemd[1]: Started emergency.service.
Jul 26 00:17:46 dt systemd[1]: Reached target emergency.target.
Jul 26 00:17:46 dt systemd[1]: panic-on-fail.service was skipped because no trigger condition checks were met.
Jul 26 00:17:46 dt systemd[1]: Starting systemd-tmpfiles-setup-sysroot.service...
Jul 26 00:17:46 dt systemd[1]: Finished systemd-tmpfiles-setup-sysroot.service.
Jul 26 00:17:46 dt systemd[1]: Startup finished in 19.112s (firmware) + 12.458s (loader) + 1.833s (kernel) + 0 (initrd) + 20.392s (userspace) = 53.796s.
Jul 26 00:17:46 dt systemd[1]: System is tainted: var-run-bad
```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/428775
