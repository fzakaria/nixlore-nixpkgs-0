From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd/initrd: Sporadic boot issues with fsType="auto"
Date: Wed, 05 Aug 2026 08:16:19 +0000
Message-ID: <549440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549440
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

We see sporadic boot issues since the switch from 25.11 (with scripted initrd) to 26.05 (with systemd initrd). This always happens with an `ext4` `/boot` filesystem, but not a `vfat` one.
This is caused by systemd trying to mount the filesystem while the `ext4` kernel module is not yet loaded (it's available to load, but afaik not in the default kernel modules as https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/ext.nix#L25 suggests.
After the mount failure, it drops into the emergency shell where mounting just works and therefore the boot can continue after this manual intervention.

Most of the time, the system boots correctly, but every 10-20th boot it fails.

We use `fsType = auto`, but set `supportedFilesystems` (see below).

### Steps to reproduce

Config:
```
boot.supportedFilesystems = [
  "ext4"
  "vfat"
];
boot.initrd.supportedFilesystems = [
  "ext4"
  "vfat"
];
```

```
fileSystems = {
  "/boot" = {
    device = "/dev/disk/by-label/boot";
    fsType = "auto";
  };
  "/" = {
    device = "/dev/disk/by-label/root";
    fsType = "xfs";
  };
  "/tmp" = {
    device = "/dev/disk/by-label/tmp";
    fsType = "xfs";
    noCheck = true;
  };
};
```

No filesystem on the machine has `ext4` explicitly set.

Reboot multiple times and maybe observe the issue?

### Expected behaviour

systemd loading/triggering the load of the ext4 kernel module and not failing in the mount steps. Maybe also setting `boot.initrd.kernelModules = ["ext4"]` in `nixos/modules/tasks/filesystems/ext.nix` like other filesystems already do.

### Screenshots

_No response_

### Relevant log output

```console
Jul 06 23:06:17 kyle36 mount[1539]: mount: /boot: unknown filesystem type 'ext4'.
Jul 06 23:06:17 kyle36 mount[1539]:        dmesg(1) may have more information after failed mount system call.
Jul 06 23:06:17 kyle36 systemd[1]: boot.mount: Mount process exited, code=exited, status=32/n/a
Jul 06 23:06:17 kyle36 systemd[1]: boot.mount: Failed with result 'exit-code'.
Jul 06 23:06:17 kyle36 systemd[1]: Failed to mount /boot.
Jul 06 23:06:17 kyle36 systemd[1]: Dependency failed for Local File Systems
```

### Additional context

We roll out this filesystem setting to multiple (physical) machines. Ideally we don't want to explicitly set `fsType`, as machines use different filesystems.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.05 (Yarara), 26.05.6977.611e104c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/f1262lp77iqz0kmccbdp6x5fygwn7jld-nixos/nixos/nixpkgs`

### Notify maintainers

@ElvishJerricco  @arianvp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549440
