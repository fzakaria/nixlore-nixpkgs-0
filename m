From: "dylanplecki" <dylanplecki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot: OverlayFS with multiple lowerdir entries on neededForBoot fails to mount
Date: Tue, 23 Sep 2025 00:16:23 +0000
Message-ID: <445364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445364
X-GitHub-Login: dylanplecki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When defining an OverlayFS filesystem with multiple lowerdir entries, and using the scripted stage1 init, the boot process will fail with an error similar to `mount: mounting overlay on /mnt-root/nix/store failed: No such file or directory`.

For example, in a VM/QEMU guest environment, if multiple read-only nix stores are present, they may be mounted together using an overlayfs and multiple lowerdirs, with an optional tmpfs upperdir for writes.

The offending line of code is here: https://github.com/NixOS/nixpkgs/blob/8e8a7943800de66a7e23052514dcb42ac4463546/nixos/modules/system/boot/stage-1-init.sh#L395C105-L395C114

It prepends the `lowerdir` with `/mnt-root`, but fails to account for multiple colon-delimited values to prepend.

### Steps to reproduce

Define a new NixOS test using the following filesystems:

```nix
      fileSystems."/nix/.rb-store" = {
        device = "nix-store";
        fsType = "9p";
        neededForBoot = true;
        options = [
          "trans=virtio"
          "version=9p2000.L"
          "cache=loose"
        ];
      };

      fileSystems."/nix/.ro-store" = {
        fsType = "squashfs";
        device = "../nix-store.squashfs";
        options = [
          "loop"
        ]
        ++ lib.optional (config.boot.kernelPackages.kernel.kernelAtLeast "6.2") "threads=multi";
        neededForBoot = true;
      };

      fileSystems."/nix/.rw-store" = {
        fsType = "tmpfs";
        options = [ "mode=0755" ];
        neededForBoot = true;
      };

      fileSystems."/nix/store" = {
        overlay = {
          lowerdir = [ "/nix/.ro-store" "/nix/.rb-store" ];
          upperdir = "/nix/.rw-store/store";
          workdir = "/nix/.rw-store/work";
        };
        neededForBoot = true;
      };

```

(change `lowerdir = [ "/nix/.ro-store" "/nix/.rb-store" ];` to `lowerdir = [ "/nix/.ro-store" "/mnt-root/nix/.rb-store" ];` and see that it works)

### Expected behaviour

The system should boot with /nix/store overlay between rw:ro:ro

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.05 (Warbler), 25.05test`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `not found`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445364
