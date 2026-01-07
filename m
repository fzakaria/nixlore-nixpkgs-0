From: "drafolin" <drafolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome: Page flip failed: drmModeAtomicCommit: Invalid argument since early december
Date: Wed, 07 Jan 2026 10:11:29 +0000
Message-ID: <477690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477690
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Sometimes, my external display goes blank and i get the following message in journalctl:
```
Page flip failed: drmModeAtomicCommit: Invalid argument
```

### Steps to reproduce

it appears to happen rather randomly. My setup is that the external display is connected through a usb-c docking station, into its HDMI port.

I can get it rather consistently when setting the monitor to HDR on, then rebooting. To recover, i'll need to connect the monitor directly to my laptop, which works, set the HDR to off, then reboot.

### Expected behaviour

No error and display on

### Screenshots

_No response_

### Relevant log output

```console
Jan 07 11:05:33 rawrch-nemesis kernel: Registered IR keymap rc-cec
Jan 07 11:05:33 rawrch-nemesis kernel: rc rc0: DP-2 as /devices/pci0000:00/0000:00:02.0/rc/rc0
Jan 07 11:05:33 rawrch-nemesis kernel: input: DP-2 as /devices/pci0000:00/0000:00:02.0/rc/rc0/input40
Jan 07 11:05:33 rawrch-nemesis systemd-logind[1005]: Watching system buttons on /dev/input/event12 (DP-2)
Jan 07 11:05:33 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:33 rawrch-nemesis gnome-shell[2491]: Direct scanout page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:33 rawrch-nemesis gnome-shell[2491]: Failed to post KMS update: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:33 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:40 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:40 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:40 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:40 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
Jan 07 11:05:40 rawrch-nemesis gnome-shell[2491]: Page flip failed: drmModeAtomicCommit: Invalid argument
// ...
```

### Additional context

My setup is an Intel i5 11th gen (i5-1135G7), iGPU Intel Iris Xe Graphics. My docking station is [this one from digitec.ch](https://www.digitec.ch/fr/s1/product/digitec-hub-usb-c-8-ports-usb-c-8-ports-station-daccueil-hub-usb-41472365).

This issue has been happening since i've ran `nix flake update` in early/mid-december. Checking the difference with nvd at the time, i saw that mesa had been updated.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3-zen1, NixOS, 26.05 (Yarara), 26.05.20260105.9f0c42f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/0yj36irhwn225ywy1saz0gf5wr2ciz50-source`
```

### Notify maintainers

@NixOS/gnome 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477690
