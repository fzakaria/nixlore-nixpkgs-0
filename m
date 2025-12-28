From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: Broken symlinks in /etc/zfs/zed.d
Date: Sun, 28 Dec 2025 18:14:53 +0000
Message-ID: <474855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474855
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Since zfs version 2.4.0, the `pool_import-led.sh`, `statechange-led.sh`, `vdev_attach-led.sh`, and `vdev_clear-led.sh` scripts are no longer installed, so the corresponding symlinks in `/etc/zfs/zed.d` are now broken. This causes the below error messages to be printed when `zfs-zed.service` starts.

### Steps to reproduce

1) Set `boot.supportedFilesystems.zfs = true`
2) Reboot or start `zfs-zed.service`

### Expected behaviour

The broken symlinks should not be created

### Screenshots

_No response_

### Relevant log output

```console
zed[3168]: Failed to stat "/etc/zfs/zed.d/pool_import-led.sh": No such file or directory
zed[3168]: Failed to stat "/etc/zfs/zed.d/statechange-led.sh": No such file or directory
zed[3168]: Failed to stat "/etc/zfs/zed.d/vdev_attach-led.sh": No such file or directory
zed[3168]: Failed to stat "/etc/zfs/zed.d/vdev_clear-led.sh": No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source`

### Notify maintainers


@adamcstephens @amarshall 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474855
