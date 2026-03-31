From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/shells-environment: unsupported type for environment.shells
Date: Tue, 31 Mar 2026 13:43:17 +0000
Message-ID: <505356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505356
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`environment.shells` does not support paths contrary to it's type. That is because [this](https://github.com/NixOS/nixpkgs/blob/8110df5ad7abf5d4c0f6fb0f8f978390e77f9685/nixos/modules/config/shells-environment.nix#L242) will only work with actual packages.

### Steps to reproduce

```
environment.shells [ pkgs.nushell.outPath ]
```
Fails to build

### Expected behaviour

It should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It is necessary to also add paths or have the toShellPath utility generate a exhaustive list of paths from which a binary may be accessed. For nushell It can be:

/nix/store/y8lz9lscwxpsk7gzf9hrxpbsim5b93dp-nushell-0.111.0/bin/nu
/run/current-system/sw/bin/nu
/etc/profiles/per-user/mikilio/bin/nu

And possibly many more.

As for utilities that read this file and actually will compare to the $SHELL variable that would be polkit with pexec.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69-hardened1, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

The module has no maintainer listed, so I'll notify recent contributors:

@nikstur
@chuangzhu
@Stunkymonkey 
@SuperSandro2000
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
GitHub: https://github.com/NixOS/nixpkgs/issues/505356
