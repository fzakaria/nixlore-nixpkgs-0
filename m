From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_6_12.system76-io: missing system76-thelio-io.ko module
Date: Sat, 23 Aug 2025 02:20:03 +0000
Message-ID: <436053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436053
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The upstream kernel package at https://github.com/pop-os/system76-io-dkms includes the system76_thelio_io.ko module, which is required for some (newer?) hardware. But the nixos package builds it but doesn't include it in the final derivation. i.e. the install is missing.

This in turn means you cannot see the fan speeds on systems that require it.

I created a custom package to fix this, it works fine.

```
{ pkgs }:
pkgs.linuxPackages.system76-io.overrideAttrs (old: {
  installPhase = ''
    install -D system76-thelio-io.ko $out/lib/modules/${pkgs.linuxPackages.kernel.version}/misc/system76-thelio-io.ko
  '';
})
```

### Steps to reproduce

Try to see fan speed on thelio-mira-b4.1 system.

### Expected behaviour

system76_thelio_io.ko should be installed in package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250724.3ff0e34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source`



### Notify maintainers

@ahoneybun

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436053
