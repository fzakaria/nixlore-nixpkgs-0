From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: /dev/root is not available with systemd stage 1
Date: Sun, 31 May 2026 10:32:21 +0000
Message-ID: <526285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526285
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

NixOS 26.05 makes systemd stage 1 / initrd the default, and the release notes document several non-automatically-detectable incompatibilities. However, I could not find a migration note for configurations that rely on `/dev/root`.

With the old scripted stage 1, `/dev/root` was created by the stage 1 init script from the `root=` kernel command line. With systemd stage 1, this compatibility path is not available in the same way. Machines with configurations that mount `/dev/root` directly **can stop booting** after switching to systemd stage 1.

This seems worth documenting because nixpkgs itself appears to have needed this migration for installation media. In `nixos/modules/installer/cd-dvd/iso-image.nix`, the `/iso` filesystem now uses `/dev/disk/by-label/${config.isoImage.volumeID}` when `config.boot.initrd.systemd.enable` is true, and only uses `/dev/root` for the non-systemd initrd path:

https://github.com/NixOS/nixpkgs/blob/c16db5827622adb804336437d250df477a30994a/nixos/modules/installer/cd-dvd/iso-image.nix#L795-L798

The nearby comment also says that `/dev/root` is created in the stage 1 init script:

https://github.com/NixOS/nixpkgs/blob/c16db5827622adb804336437d250df477a30994a/nixos/modules/installer/cd-dvd/iso-image.nix#L791-L793

The scripted stage 1 init script still contains the compatibility symlink creation:

https://github.com/NixOS/nixpkgs/blob/c16db5827622adb804336437d250df477a30994a/nixos/modules/system/boot/stage-1-init.sh#L230-L243

There is also a previous issue showing this exact failure mode for ISO images with systemd stage 1:

https://github.com/NixOS/nixpkgs/issues/327187

In my own configuration, the required migration was to replace `/dev/root` with a stable device path, for example `/dev/disk/by-label/nixos`:

https://github.com/rcambrj/dotfiles/commit/d082630edee0a0feb4deb72433212a4390ecfad0#diff-edf34d58eccea1d69562cd98e09950b05719e48898d94348dfc9c189f3fa063eL46-R49 (please forgive my noisy commit)

The current 26.05 release notes mention that systemd stage 1 is now default, but the listed caveats do not mention `/dev/root`:

https://nixos.org/manual/nixos/unstable/release-notes#sec-release-26.05

Expected documentation:

The 26.05 release notes, or the systemd stage-1 migration documentation, should explicitly mention that configurations should not rely on `/dev/root` when using systemd stage 1, and should instead use a stable device reference such as:

* `/dev/disk/by-label/...`
* `/dev/disk/by-uuid/...`
* the appropriate `/dev/mapper/...` path
* another stable device path appropriate for the system

### Proposed solution

```markdown
Configurations should not rely on `/dev/root` when using systemd stage 1. In the old scripted stage 1, `/dev/root` was a symlink created by the init script from the `root=` kernel command line. With systemd stage 1, this symlink is not provided in the same way. If your configuration mounts `/dev/root` directly, for example in `fileSystems.*.device` or other initrd/early-boot mounts, replace it with a stable device path such as `/dev/disk/by-label/...`, `/dev/disk/by-uuid/...`, or the appropriate `/dev/mapper/...` path.
```

### Notify maintainers

cc @yayayayaka @jopejoe1 @NotAShelf @bryanhonof since this concerns a potentially boot-breaking 26.05 migration note.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526285
