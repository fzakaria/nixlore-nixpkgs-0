From: "497a" <497a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl: Not using /etc/
Date: Fri, 19 Dec 2025 19:45:48 +0000
Message-ID: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492
X-GitHub-Login: 497a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

openssl does not use the config at `/etc/ssl/openssl.cnf` but instead uses a built in config. This is an issue as soon as one wants to change said config. Though it technically possible through the `conf` override, doing so triggers a mass rebuild that beyond anything that is reasonable or even feasible (for me it was 3000+ packages that take several tens of hours on 8 builders, plus several dependencies failing to build at all).

### Steps to reproduce

```sh
~$ strace openssl list -providers 2>&1 | grep etc

access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/etc/ssl/openssl.cnf", O_RDONLY) = 3
```

### Expected behaviour

Openssl should read `/etc/ssl/openssl.cnf`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251217.af84f9d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/void/.config/nix/nix.conf:/nix/store/lpf46bniz5m04p9w21rcnqdnp170hsqy-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/void/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/void/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/void/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/krhf9igjyi7h8c5mlddxd8fhwv1ljmzm-source`

### Notify maintainers

@thillux @ulrikstrid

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472492
