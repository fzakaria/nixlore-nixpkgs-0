From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mlocate: incorrectly scans files under /run/media/*
Date: Sun, 05 Oct 2025 18:41:02 +0000
Message-ID: <448927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448927
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I run mlocate with a large USB disk attached the process starts to scan the disk.

I have verified this by changing into /proc/NNN/fd and seeing that it has many files open under that disk. 

### Steps to reproduce

1) install mlocate
2) connect a large USB disk (so you have plenty of time to go into the /proc subdirectory)
3) run updatedb as root and find process with ps (NNN from here)
4) cd /proc/NNN/fd
5) run ls -l


### Expected behaviour

ignore all of /run because it tends to have lots of temporary files

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

1) proposed fix

in /etc/updatedb.conf the following line should probably be changed from 

PRUNEPATHS="/tmp /var/tmp /var/cache /var/lock /var/run /var/spool /nix/store /nix/var/log/nix"

to 

PRUNEPATHS="/tmp /var/tmp /var/cache /var/lock /run /var/run /var/spool /nix/store /nix/var/log/nix"

2) status

Looking at mlocate's source page - https://pagure.io/mlocate/issues?status=Closed  - it looks like the last accepted patch was 8 years ago. Maybe this package should be deleted? 

N.B. zero priority from my side at present because I plan to change to immediately change to plocate. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre868392.e9f00bd89398`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/vwdg21k539naizckqv8z49psbzvz3b8p-nixos/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/448927
