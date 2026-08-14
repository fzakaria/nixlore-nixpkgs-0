From: "jovarela" <jovarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: microcode-intel: Regression: Instant reboot on Core Ultra (Meteor Lake) with microcode 20260811 (rev 0x2a)
Date: Fri, 14 Aug 2026 08:40:14 +0000
Message-ID: <552588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552588
X-GitHub-Login: jovarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After last upgrade of microcode-intel package on NixOS 26.05 stable release https://github.com/NixOS/nixpkgs/commit/ce8773e2b2b39a5eb104e7d7cea721558e0e732d 

My machine, dell latitude 7450 Ultra 7 165U, just reboot just after the boot menu selection. 

After disabling microcode updates with hardware.cpu.intel.updateMicrocode = false, everything went back to normal. 

Exploring the issue, there is a reported regression to intel that probably the root cause of the problem https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/issues/112

### Steps to reproduce

In a NixOS 26.05 stable
1. Enable hardware.cpu.intel.updateMicrocode = true 
2. Upgrade microcode-intel package to 20260811 version
3. reboot, select the new configuration from the boot menu --> it will hang and reboot (sometimes in my laptop apears a red led near the power connector previous to the reboot)


### Expected behaviour

To don't reboot and start the system

### Screenshots

_No response_

### Relevant log output

```console
No logs are recorded, no messages of error.
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-zen1, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/g7zjvyb4yam5yrjkgf3p6z63rmyqjcmj-source`

### Notify maintainers

@felixsinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552588
