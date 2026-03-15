From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Sun, 15 Mar 2026 10:24:11 +0000
Message-ID: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I updated my nixos-25.11 system using `sudo nixos-rebuild boot` as usual, and the program ended without signaling any problem (at least, not in a manner visible to the user). However, trying to reboot the new generation resulted in the error “…-linux-6.12.75-bzImage.efi: unsupported”. The /boot partition has plenty of free space.
```bash
$ df -h .
Filesystem      Size  Used Avail Use% Mounted on
/dev/nvme0n1p1  911M  109M  802M  12% /boot
```

The problem turned out to be that copying the kernel image in the /boot partition went wrong for an unknown reason (note kernel 6.12.75):
```bash
$ cd /boot/EFI/nixos; ll
total 66546
-rwxr-xr-x 1 root root 27825400 Mar  2 14:10 0vz4i6ykbxky5nsr4qpq6ar16w6y3rvx-initrd-linux-6.12.74-initrd.efi
-rwxr-xr-x 1 root root 12493312 Mar  2 14:10 asbw2z87v1m06408vpkwwam0vvwwdr5z-linux-6.12.74-bzImage.efi
-rwxr-xr-x 1 root root        0 Mar  9 10:49 qxsp35yd75xjvxiyyqvj0lpxsx2q58gl-linux-6.12.75-bzImage.efi
-rwxr-xr-x 1 root root 27822822 Mar  9 10:49 sd4034ylmvprc0102nwy865i91ml00qj-initrd-linux-6.12.75-initrd.efi
```

Re-running `sudo nixos-rebuild boot` didn’t rebuild anything and returned success. In spite of this, the 0 kB size kernel in the boot partition remained the same. To fix the problem I had to manually delete the 0 kB file and rerun `nixos-rebuild`.

`nixos-rebuild` should do more checks to verify that the generated kernel is installed correctly. A simple check that the size of the kernel copied in the boot partition matches the one on the store would caught these kind of problems.

This is important because, if old generations are deleted in an excess of confidence, the system becomes unbootable.

### Steps to reproduce

Non reproducible.

### Expected behaviour

`nixos-rebuild` should verify that the installed boot image is installed correctly. For example, by checking its size against the image in the store. If the checks fail, the error should be highlighted to the user.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.75, NixOS, 25.11 (Xantusia), 25.11.7198.71caefce12ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(beffa): `""`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/z9g260zjw29c18xgn57q4yark9is9qfg-nixos-25.11/nixos`
```

### Notify maintainers

@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500035
