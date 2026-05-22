From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/udev, nixos/stage-1: `hardware.firmwareCompression` and `boot.initrd.compressor` should default based on actual kernel capabilities, not just version
Date: Fri, 22 May 2026 16:15:46 +0000
Message-ID: <523074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523074
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The code that sets the defaults for [`hardware.firmwareCompression`](https://github.com/NixOS/nixpkgs/blob/972cf775315c7fb6b54a60792bc43bff4406c1c4/nixos/modules/services/hardware/udev.nix#L318-L339) and [`boot.initrd.compressor`](https://github.com/NixOS/nixpkgs/blob/972cf775315c7fb6b54a60792bc43bff4406c1c4/nixos/modules/system/boot/stage-1.nix#L625-L641) look only at the version of the selected kernel to decide what compression algorithm to use.  This means that if you use a custom kernel which, for instance, has zstd decompression support configured out, you have to remember to manually set these options.

These options should instead default by querying the actual configuration of the selected kernel (via `boot.kernelPackages.kernel.config`) and picking a compression algorithm that the kernel understands.

### Steps to reproduce

* Build a NixOS system with a custom kernel configured with e.g. `CONFIG_RD_GZIP=y` and all other `CONFIG_RD_*` options set to `n`.  Don't tweak `boot.initrd.compressor`.
* Observe that the initrd is compressed with zstd rather than gzip.
* Observe that the system will not boot.

Similarly for firmware.

### Expected behaviour

The initrd builder should automatically notice that the kernel only supports gzip-compressed initrds and should compress the initrd with gzip instead of zstd.

Similarly for firmware.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.90, NixOS, 25.11 (Xantusia), 25.11.20260518.687f05a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04fzclc8sa1ziv056i3ljnj9qy5kabay-lix-2.93.4/share`
 - nixpkgs: `/nix/store/m1si1cd0dsi7gmf36z90ah09nb3iy447-source`


### Notify maintainers

[This is a guess based on commit history.  Neither `udev.nix` nor `stage-1.nix` has a `meta.maintainers` list.]

@r-vdp @ElvishJerricco @chetgurevitch @jmbaur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523074
