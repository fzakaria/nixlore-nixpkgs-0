From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk: pkgsi686Linux.openjdk is impossible to build without cache
Date: Thu, 05 Nov 2026 16:36:32 +0000
Message-ID: <583680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583680
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since `pkgsi686Linux` set sets the `build` platform (for a reason unknown to me), it fails to evaluate `openjdk`, since it required `temurin-bin` with the build platform which is not available. `pkgsi686Linux.openjdk` is used, in particular, by ALSA 32bit support.

### Steps to reproduce

1. disable the nix cache
2. try building `pkgsi686Linux.openjdk`

### Minimal reproducer

```nix

```

### Expected behaviour

The packages should build.

### Screenshots

_No response_

### Relevant log output

```console
error: Refusing to evaluate package 'temurin-bin-unsupported' in /persist/home/nixer/nixpkgs/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix:164 because it is not available on the requested hostPlatform:
  hostPlatform.system = "i686-linux"
  package.meta.platforms = [
    "aarch64-linux"
    "powerpc64le-linux"
    "riscv64-linux"
    "x86_64-linux"
  ]
```

### Additional context

Why does `pkgsi686Linux` set build platform anyway?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

I am building this on a checkout of https://github.com/highghlow/nixpkgs (master branch) Now changes relating to these packages were done there, so the failure is not unique to it

*Update:* after many attempts I managed to make `pkgsi686Linux` *not* set the build platform, fixed all the broken packages, and now 32-bit pipewire builds on my fork. You should checkout the upstream master instead.

### Notify maintainers

@K900 (pipewire module) @Infinidoge (openjdk)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583680
