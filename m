From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security/tpm2: tssGroup must be a system group
Date: Thu, 12 Feb 2026 10:38:26 +0000
Message-ID: <489756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489756
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Udev refuses to change group of /dev/tpmrm* to tss because it is not a system group

This happens because tss group is created dynamically, so gets GUID>=1000, and udev treats it as non-system and since some version refuses to chgrp to such groups.

The obvious workaround is to create this group with specific GUID manually or explicitly in NixOS configuration. But it seems that this group should have a fixed "system" guid, as many other groups specified [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix)

### Steps to reproduce

Set `security.tpm2.enable = true`
You will see the following message in syslog:
```
фев 11 14:01:28 ynout systemd-udevd[1282]: /etc/udev/rules.d/99-local.rules:24 Group 'tss' is not a system group, ignoring.
```
/dev/tpm* and /dev/tpmrm* is owned by root:root, instead of root:tss


### Expected behaviour

/dev/tpm* and /dev/tpmrm* should be owned by root:tss

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@lschuermann
@scottstephens
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489756
