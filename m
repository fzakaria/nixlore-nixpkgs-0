From: "PukPukov" <PukPukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-init: boot time regression (1s slower)
Date: Thu, 09 Jul 2026 07:23:36 +0000
Message-ID: <539843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539843
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

-1.5s in kernel, +2.5s in initrd

25.11:
root@pukov /home/system/data/user > systemd-analyze
Startup finished in 6.007s (firmware) + 469ms (loader) + 2.108s (kernel) + 10.134s (userspace) = 18.718s
extras.target reached after 10.133s in userspace.
root@pukov /home/system/data/user > systemd-analyze
Startup finished in 5.994s (firmware) + 451ms (loader) + 2.090s (kernel) + 10.145s (userspace) = 18.682s
extras.target reached after 10.145s in userspace.
root@pukov /home/system/data/user > systemd-analyze
Startup finished in 5.994s (firmware) + 482ms (loader) + 2.090s (kernel) + 9.871s (userspace) = 18.439s
extras.target reached after 9.871s in userspace.

26.05:
root@pukov /home/system/data/user > systemd-analyze
Startup finished in 6.008s (firmware) + 484ms (loader) + 546ms (kernel) + 2.551s (initrd) + 9.931s (userspace) = 19.523s
extras.target reached after 9.930s in userspace.
root@pukov /home/system/data/user > systemd-analyze
Startup finished in 5.991s (firmware) + 469ms (loader) + 543ms (kernel) + 2.549s (initrd) + 9.846s (userspace) = 19.399s
extras.target reached after 9.846s in userspace.

### Steps to reproduce

Reboot

### Expected behaviour

Same or better time

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

root@pukov /home/system/data/user > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260707.0ad6f47`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zjb8mxcc5aj7bhd5zn25bjgmafwzf1ws-7blcfay1hap81n2bc9j4d8b1cxrvng50-source`

### Notify maintainers

@nikstur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539843
