From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libqmi: 1.38.0 add 121 MiB closure size due to 72 MB unbundled documentation in share/doc
Date: Tue, 26 May 2026 07:51:25 +0000
Message-ID: <524355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524355
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

Upgrading libqmi from 1.36.0 to 1.38.0 adds **+121 MiB** to the NixOS system closure.

```
$ nix store diff-closures /nix/store/rga6ni3v8yi4m0nlc5pvwidhjpfk5hsw-nixos-system-foo-25.11.20260522.b77b3de /nix/store/lgjc9dbh6znrlh3i2xmym2nj764rw151-nixos-system-foo-26.05.20260524.705e992 | grep libqmi
libqmi: 1.36.0 → 1.38.0, +124031.1 KiB
```

libqmi 1.38.0 now ships a large `share/doc/` directory (72 MB) that was not present in 1.36.0:

```
1.36.0:
  8.0K  share/bash-completion
   16K  share/man

1.38.0:
  8.0K  share/bash-completion
   72M  share/doc          ← new, unbundled
   16K  share/man
```

The nixpkgs expression does not split documentation into a separate `doc` output, so every system that depends on libqmi pays this cost in its closure.


### Steps to reproduce

```
$ nix build github:NixOS/nixpkgs/nixos-26.05#libqmi
$ du -sh result/share/*
8.0K	result/share/bash-completion
72M	result/share/doc
16K	result/share/man
```

### Expected behaviour

The closure size of libqmi 1.38.0 should be close to 1.36.0

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260524.705e992`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/nmcl84605abyizaviws06rwzcvkgpn52-source`

### Notify maintainers

CC @trofi for the bump #497370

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524355
