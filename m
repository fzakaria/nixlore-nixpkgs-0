From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Tue, 03 Mar 2026 20:31:30 +0000
Message-ID: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Booting into linuxPackages_zen version 6.19.5 on an AMD Ryzen system results in an entirely unbootable state. The boot process hangs indefinitely while flooding the screen with IO_PAGE_FAULT errors.

Currently, the only workaround to successfully boot the machine is to pass amd_iommu=off in the kernel parameters, which severely degrades system security and virtualization capabilities. This severe regression was introduced into unstable via the automated version bump in PR #495984 (https://github.com/NixOS/nixpkgs/pull/495984).

### Steps to reproduce

Configure a system with AMD Ryzen hardware (e.g., Lenovo Legion 5 Pro 16ARH7H).

Set boot.kernelPackages = pkgs.linuxPackages_zen; in configuration.nix.

Update the system against a Nixpkgs commit containing the 6.19.5 version bump.

Run nixos-rebuild switch and reboot.

Observe the system hanging at boot with IOMMU page faults.

### Expected behaviour

The system should boot normally with IOMMU fully enabled and functional, exactly as it did on the 6.18.13 kernel release.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is a known upstream issue currently tracking at zen-kernel/zen-kernel#401.

A patch to resolve this has been submitted to the Linux Kernel Mailing List. Given the severity of this regression for AMD users, please consider either reverting linuxPackages_zen to 6.18.13 or manually injecting the LKML patch into the build until upstream officially merges the fix and releases a new tag.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05.20260302.cf59864`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/s08d9f5avsqs69r1y2gyivxgfwv4a88c-source`

### Notify maintainers

@thiagokokada  , @AxerTheAxe  , and @JerrySM64 



### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496329
