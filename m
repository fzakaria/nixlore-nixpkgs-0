From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/swap: swapfile created by this module is suboptimal for f2fs.
Date: Sat, 06 Jun 2026 13:10:13 +0000
Message-ID: <528793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528793
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using a swapfile on a f2fs partition, I get this in dmesg:

```
F2FS-fs (mmcblk0p2): Swapfile (118) is not align to section: 1) creat(), 2) ioctl(F2FS_IOC_SET_PIN_FILE), 3) fallocate(2097152 * N)
```

This causes f2fs to migrate unaligned blocks during `swapon`, the end result is `swapon` blocking for a really long time, esp. on slow devices.

Additionally, the `mkswap-*` script uses `dd`, which is also slow. `fallocate` should be used on supported file systems, such as f2fs.

### Steps to reproduce

enable setting `swapDevice` using a swapfile path placed on a f2fs partition.

### Expected behaviour

no f2fs warnings in dmesg

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

26.11

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/528793
