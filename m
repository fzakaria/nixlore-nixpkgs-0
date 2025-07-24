From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_6_12: update 6.12.34 to 6.12.25 on nixos-24.11
Date: Thu, 24 Jul 2025 10:29:51 +0000
Message-ID: <428013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428013
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Linux kernel version 6.12.34 introduced bug with /dev/ptp* devices with commit https://github.com/torvalds/linux/commit/87f7ce260a3c838b49e1dc1ceedf1006795157a2 and 6.12.35 contains fix for this degradation: https://github.com/torvalds/linux/commit/5ab73b010cad294851e558f1d4714a85c6f206c7. This bug leads to broken ptp4l and phc2sys daemon to fail with following message:

```
ptp4l[2416]: ptp4l[9.263]: selected /dev/ptp1 as PTP clock
ptp4l[2416]: ptp4l[9.270]: Failed to open /dev/ptp1: Device or resource busy
ptp4l[2416]: failed to create a clock
```
and this error in dmesg:
```
ptp: physical clock is free running
```

I've tried to create PR with this update: https://github.com/NixOS/nixpkgs/pull/427797 but got a vague comment from that this PR is not cherry-picked correctly (wat?).


### Steps to reproduce

On any system with the network card that supporting hardware timestamping start linux kernel 6.12.34 and then ptp4l daemon and see how it cannot start.

### Expected behaviour

ptp4l daemon starts.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.34, NixOS, 24.11 (Vicuna), 24.11.20250619.d883b62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/s7036ii6v68y4zywd0czrjdmw6zp4q7r-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/428013
