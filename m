From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prl-tools: Fails to start processes, including clipboard sync
Date: Tue, 25 Aug 2026 02:33:52 +0000
Message-ID: <556291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556291
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I'm missing a few running processes on the NixOS install compared to Fedora:

- prlcc
- prlcp
- prl_fsd
- prl_dnd

Launching some manually, like `prlcp`, makes clipboard paste work while it's broken by default. 
`C-C`'ing out of that did segfault so maybe that's related?

Nevertheless, these processes aren't launched from the prltoolsd daemon in the Nix package, which means guessing from the names all of the following is broken:

- Clipboard Sharing
- File Sharing (fuse)
- Drag and Drop
- Resolution Switching

A broken package might also be causing huge CPU usage on the prlshprint process, though I will open a separate issue if I'm more confident of that being the case.

It is possible that https://github.com/NixOS/nixpkgs/issues/245259 is related, since I do see a prlshcc defunct when running ps as root.

This is the process list from Fedora for reference:
```
ps -A | grep prl
    797 ?        00:00:00 prltoolsd
    809 ?        00:00:00 prlshprint
    810 ?        00:00:00 prltimesync
    980 ?        00:00:00 prl_fsd
   1027 ?        00:00:00 prl_fsd
   1080 ?        00:00:00 prl_fsd
   3063 ?        00:00:01 prlcc
   3103 ?        00:00:00 prldnd
   3105 ?        00:00:00 prlcp
   3106 ?        00:00:00 prlshprof
```


### Steps to reproduce

Install NixOS normally, auto-detection should have added the `hardware.parallels.enable` and unfree toggle.
Try to copy/paste to/from host.
Check running processes: `ps -A | grep prl`.


### Expected behaviour

All guest tool functionality to work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I can't copy and paste and I'm too tired to enable SSH and rebuild, please bare with me ;)
linux 6.18.42, nixos, 26.05, 26.05.6916.04607e1165ac
nix 2.34.8
nixpkgs: same SHA from above

### Notify maintainers

@wegank @codgician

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556291
