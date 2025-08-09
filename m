From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_6_15: ath12k_pci fails to init
Date: Sat, 09 Aug 2025 14:46:34 +0000
Message-ID: <432280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432280
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When booting 6.15.8 from nixpkgs rev 59e69648d345d6e8fef86158c555730fa12af9de, the firmware fails to initialize ath12k_pci, resulting in this error:
```
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: failed to receive wmi unified ready event: -110
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: failed to start core: -110
Aug 09 09:30:58 snail kernel: failed to send QMI message
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: qmi failed to send mode request, mode: 4, err = -5
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: qmi failed to send wlan mode off
```

Based on comments from https://bugzilla.kernel.org/show_bug.cgi?id=220108 this may be fixed in 6.16-rc, and there is a backport of the necessary patches to 6.15 in https://lists.infradead.org/pipermail/ath12k/2025-May/007078.html. I have not tested them and I don't know why they weren't backported to a 6.15 dot release upstream. Note that this is not the issue first discussed in that bug as that one is fixed by the new firmware version 00284.1, which I am using.

https://bugzilla.kernel.org/show_bug.cgi?id=220254 is the actual upstream bug, but it has less information.

That's also the firmware version I was previously using with 6.13.12 as it was in the linux-firmware 20250509 tag, which confirms that this is the driver bug and not the firmware bug, though I believe that the firmware team is also doing a new release as it can be fixed on either side.

Arch solved this by downgrading the firmware temporarily.

### Steps to reproduce

- Boot
- Or load the module (`modprobe -r ath12k_pci; modprobe ath12k_pci`)

### Expected behaviour

wifi works

### Screenshots

_No response_

### Relevant log output

```console
Aug 09 09:30:52 snail kernel: Linux version 6.15.8 (nixbld@localhost) (gcc (GCC) 14.2.1 20250322, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Thu Jul 24 06:58:43 UTC 2025
Aug 09 09:30:52 snail kernel: Command line: initrd=\EFI\nixos\r9rck5k3iq1wzrib75dcg17qwszqrikg-initrd-linux-6.15.8-initrd.efi init=/nix/store/my91l3bi113xjvi0rbxcp421z5qbw5j8-nixos-system-snail-25.05.20250801.59e6964/init split_lock_detect=off nohibernate loglevel=4 lsm=landlock,yama,bpf nvidia-drm.modeset=1 nvidia-drm.fbdev=1 nvidia.NVreg_OpenRmEnableUnsupportedGpus=1
[...]
Aug 09 09:30:52 snail kernel: ath12k_pci 0000:08:00.0: BAR 0 [mem 0xdc800000-0xdc9fffff 64bit]: assigned
Aug 09 09:30:52 snail kernel: ath12k_pci 0000:08:00.0: enabling device (0000 -> 0002)
Aug 09 09:30:52 snail kernel: ath12k_pci 0000:08:00.0: MSI vectors: 16
Aug 09 09:30:52 snail kernel: ath12k_pci 0000:08:00.0: Hardware name: wcn7850 hw2.0
[...]
Aug 09 09:30:53 snail kernel: ath12k_pci 0000:08:00.0: chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
Aug 09 09:30:53 snail kernel: ath12k_pci 0000:08:00.0: fw_version 0x1108811c fw_build_timestamp 2025-05-17 00:21 fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c5-00284.1-QCAHMTSWPL_V1.0_V2.0_SILICONZ-3
[...]
Aug 09 09:30:53 snail kernel: ath12k_pci 0000:08:00.0: ignore reset dev flags 0x212
[...]
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: failed to receive wmi unified ready event: -110
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: failed to start core: -110
Aug 09 09:30:58 snail kernel: failed to send QMI message
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: qmi failed to send mode request, mode: 4, err = -5
Aug 09 09:30:58 snail kernel: ath12k_pci 0000:08:00.0: qmi failed to send wlan mode off
```

### Additional context

Motherboard: MSI PRO X870-P WIFI

This system has a ZFS root filesystem so I can't easily test kernels that don't work with ZFS.

### System metadata

is there some way to run this on a system other than the booted one? this is from the working system with network

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.05 (Warbler), 25.05.20250712.650e572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3y2jb4nbmrxx5qwhja3njvvxhjs1bxla-source`

### Notify maintainers

@thoughtpolice @TredwellGit @K900 @Ma27 @NeQuissimus @alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432280
