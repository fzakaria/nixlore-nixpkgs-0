From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sssd: sssd-kcm fails to start in 25.11: Invalid option --uid
Date: Sat, 13 Dec 2025 02:36:10 +0000
Message-ID: <470330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470330
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The sssd-kcm.service fails to start after upgrading to Nixos 25.11.

### Steps to reproduce

```
services.sssd.kcm = true;
```

### Expected behaviour

Service should start successfully

### Screenshots

_No response_

### Relevant log output

```console
Starting SSSD Kerberos Cache Manager...
Invalid option --genconf-section=kcm: unknown option
Usage: sssd [-?Di] [-?|--help] [--usage] [-d|--debug-level=INT]
        [--debug-timestamps=INT] [--debug-microseconds=INT]
        [--logger=stderr|files|journald] [-c|--config=STRING] [-D|--daemon]
        [-i|--interactive] [--version]
Started SSSD Kerberos Cache Manager.
Invalid option --uid: unknown option
Usage: sssd_kcm [-?] [-?|--help] [--usage] [-d|--debug-level=INT]
        [--debug-timestamps=INT] [--debug-microseconds=INT]
        [--logger=stderr|files|journald] [-c|--config=STRING]
sssd-kcm.service: Main process exited, code=exited, status=1/FAILURE
sssd-kcm.service: Failed with result 'exit-code'.
```

### Additional context

It seems the --uid and --gid options were not really needed and have been removed upstream:

https://github.com/SSSD/sssd/commit/dd7aaaf2fb41f283b20c3a1a86990367f6141360

The 2.10.0 release notes seem to hint at this change although they do not explicitly mention that these specific command-line options are gone now:

https://sssd.io/release-notes/sssd-2.10.0.html

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.git.b09b12befc47M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/home/dan/nixpkgs`

### Notify maintainers

@bbigras 
 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470330
