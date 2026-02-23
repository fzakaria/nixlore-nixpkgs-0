From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: Fibocom 350-GL modem issues
Date: Mon, 23 Feb 2026 21:13:25 +0000
Message-ID: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In https://github.com/NixOS/nixpkgs/pull/476425 we discussed issues and work arounds getting the Fibocom 350-GL modem working correctly. But wasn't really appropriate with the bug report. In fact, probably more issues with the kernel then modemmanager. So have created a new bug report against linux.

These issues might be due to unsolvable issues in the mtk_t7xx firmware.

There are two issues:

* IPv6 support does not work.
* Suspend/resume does not work.

The suspend/resume is the more important issue IMHO. In a recent message, it was suggested that this would help suspend/resume:

```
powerManagement.powerDownCommands = "systemctl stop ModemManager";
powerManagement.powerUpCommands = "systemctl start ModemManager";
```

I found this to be very inconsistent. Right now the computer freezes for a while instead of suspending.


### Steps to reproduce

Try to suspend computer with modem driver loaded and selectable in network manager. Connection not actually required.

### Expected behaviour

suspend/resume should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/493446
