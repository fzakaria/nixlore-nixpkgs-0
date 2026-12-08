From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.vmware: package does not generate the .ko.cer files needed for NixOS 26.11+
Date: Tue, 08 Dec 2026 14:49:06 +0000
Message-ID: <599366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599366
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

NixOS 26.11 now requires kernel modules to produce `.ko.cer` files.

```
error: Cannot build '/nix/store/yifbnxkc6k2vz390ilbi2ydq0zi73ppp-linux-6.18.65-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/8likvra5fhmjhfi6chywb3spqq3pf1c3-linux-6.18.65-modules
       Last 4 log lines:
       > created 291 symlinks in user environment
       > kernel version is 6.18.65
       > cat: misc/vmmon.ko.cer: No such file or directory
       > cat: misc/vmnet.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/yifbnxkc6k2vz390ilbi2ydq0zi73ppp-linux-6.18.65-modules.drv
```

This is generally handled by using `installTargets = [ "modules_install" ];` (see for example https://github.com/NixOS/nixpkgs/pull/597163).

I don't seem to be able to do that fix for `vmaware` (skill issue, undoubtedly: I know very little about kernel dev); I'm opening this so the maintainers get pinged.


### Steps to reproduce

IIUC, just using the kernel module in any post 26.11 config triggers this.

### Minimal reproducer

```nix

```

### Expected behaviour

It should work :) (sorry but the field is mandatory)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

100% irrelevant :) (sorry but the field is mandatory)

### Notify maintainers

@deinferno @vifino 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599366
