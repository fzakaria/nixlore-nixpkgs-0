From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fuse: fileSystems entries fail after fuse2 removal: nothing provides mount.fuse
Date: Mon, 07 Dec 2026 12:19:23 +0000
Message-ID: <598736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598736
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

After fuse2 was removed (#526161, #578828), fileSystems entries using the fuse.<program> type no longer mount:

mount: /mnt/shared: fsconfig() failed: fuse: Unknown parameter 'umask'.

util-linux resolves fuse.<program> to the helper mount.fuse. That came only from fuse2. fuse3 ships mount.fuse3, and programs.fuse doesn't provide a mount.fuse alias. With no helper, mount falls back to the kernel, which rejects the FUSE-program options.

Setting ` fsType` to `fuse3./run...` doesn't work either, because mount.fuse3 only accepts the `fuse.` prefix.

Workaround: symlink mount.fuse → ${fuse3}/bin/mount.fuse3. It handles fuse.<program> correctly.
```nix
systemPackages = [
  (pkgs.runCommand "mount-fuse" { } ''
    mkdir -p $out/bin
    ln -s ${lib.getBin pkgs.fuse3}/bin/mount.fuse3 $out/bin/mount.fuse
  '')
];

```
### Steps to reproduce
```nix
programs.fuse.enable = true;

fileSystems."/mnt/shared" = {
    device = ".host:/";
    fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
    options = [ "umask=22" "allow_other" ];
};
```
### Minimal reproducer
```nix

```
### Expected behaviour

The file system that I was mounting previously keeps working

### Screenshots

_No response_

### Relevant log output
```console
Generated `/etc/fstab`:

.host:/ /mnt/shared fuse./run/current-system/sw/bin/vmhgfs-fuse umask=22,uid=1000,gid=100,allow_other,defaults,auto_unmount 0 2


### Failure (journalctl -u mnt-shared.mount)

2026-12-07T11:02:55 devbox mount[542]: mount: /mnt/shared: fsconfig() failed: fuse: Unknown parameter 'umask'.
2026-12-07T11:02:55 devbox mount[542]:        dmesg(1) may have more information after failed mount system call.
2026-12-07T11:02:55 devbox systemd[1]: mnt-shared.mount: Mount process exited, code=exited, status=32/n/a
2026-12-07T11:02:55 devbox systemd[1]: mnt-shared.mount: Failed with result 'exit-code'.
2026-12-07T11:02:55 devbox systemd[1]: Failed to mount /mnt/shared.
```
### Additional context

Related issues:

- #536590
- #581265

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.66, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598736
