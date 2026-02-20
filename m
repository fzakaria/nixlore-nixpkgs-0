From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.installer.fullDiskEncryption
Date: Fri, 20 Feb 2026 23:04:55 +0000
Message-ID: <492611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492611
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I recommend tuning the timeout value or watching the build logs: the VM created by the test script will otherwise hang at the password prompt.

`nix build --timeout 900 github:NixOS/nixpkgs/0182a361324364ae3f436a63005877674cf45efb#legacyPackages.x86_64-linux.nixosTests.installer.fullDiskEncryption`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/321959042

### Relevant log output

```console
target: starting vm
target: QEMU running (pid 106)
target: waiting for Enter passphrase for to appear on screen
target # BdsDxe: loading Boot0002 "UEFI Misc Device" from PciRoot(0x0)/Pci(0x7,0x0)
target # BdsDxe: starting Boot0002 "UEFI Misc Device" from PciRoot(0x0)/Pci(0x7,0x0)
target: (finished: waiting for Enter passphrase for to appear on screen, in 5.68 seconds)
target: sending keys 'supersecret\n'
target: (finished: sending keys 'supersecret\n', in 0.12 seconds)
target: waiting for unit multi-user.target
target: waiting for the VM to finish booting
target: Guest shell says: b'\x1b[2J\x1b[001;001H\x1b[=3h\x1b[2J\x1b[001;001H\x1b[2J\x1b[001;001H\x1b[8;042;160t\x1b[2J\x1b[001;001H\x1b[2J\x1b[001;001H\x1b[8;050;080t\x1b[2J\x1b[001;001HBdsDxe: loading Boot0002 "UEFI Misc Device" from PciRoot(0x0)/Pci(0x7,0x0)\r\nBdsDxe: starting Boot0002 "UEFI Misc Device" from PciRoot(0x0)/Pci(0x7,0x0)\r\nEnter passphrase for hd0,gpt2 (c0671260-9bb2-4c16-85d3-8437ee410e35): '
target # Enter passphrase for hd0,gpt2 (c0671260-9bb2-4c16-85d3-8437ee410e35):
target # Attempting to decrypt master key...
target: Guest shell says: b'\n\rAttempting to decrypt master key...\n\r'
target # Invalid passphrase.
target: Guest shell says: b'Invalid passphrase.\n\rEnter passphrase for hd0,gpt2 (c0671260-9bb2-4c16-85d3-8437ee410e35): '
timeout reached; test terminating...
```

### Additional context

`git bisect` points to the problem having been introduced in 86b10620297f by #387349.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`


### Notify maintainers

@mjoerg as the maintainer of edk2, which is the package whose version bump seems to have started the failure.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492611
