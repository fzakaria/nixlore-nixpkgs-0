From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: melonds: not available anymore for aarch64-darwin due to extra-cmake-modules
Date: Wed, 13 May 2026 11:45:09 +0000
Message-ID: <519761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519761
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hello!

I've had the `melonds` package in my packages declaration (shared between a macOS and NixOS machines) for a while, but today, when running an update on my macOS system, it failed due to `extra-make-modules` not being available for any `-darwin` platforms (even though melonds' [package.nix still lists Darwin as a platform](https://github.com/NixOS/nixpkgs/blob/b3da656039dc7a6240f27b2ef8cc6a3ef3bccae7/pkgs/by-name/me/melonds/package.nix#L113)):

Running `nix shell github:NixOS/nixpkgs/nixos-unstable#melonds` also returns this error message.

Thanks in advance!

### Steps to reproduce

1. Run `nix shell github:NixOS/nixpkgs/nixos-unstable#melonds` on a nix-darwin-enabled system.

### Expected behaviour

The build/shell initialization should work.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Refusing to evaluate package 'extra-cmake-modules-6.26.0' in /nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source/pkgs/kde/frameworks/extra-cmake-modules/default.nix:6 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "arc-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "sh4-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
         ]
         package.meta.badPlatforms = [ ]
        (...)
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/bernardo/.config/nix/nix.conf:/Users/bernardo/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bernardo/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9cmd0ndw7ayks01676lav4pbf929c76c-lix-2.94.2/share`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@artemist @benley

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519761
