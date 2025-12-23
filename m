From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreboot-toolchain: fails to build and it relies on hydra caching
Date: Tue, 23 Dec 2025 12:07:38 +0000
Message-ID: <473559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473559
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

```
error: output '/nix/store/bviw1w1ga0xiag1d8h74g3jlcq7sqiyr-coreboot' is not allowed to refer to the following paths:
         /nix/store/bviw1w1ga0xiag1d8h74g3jlcq7sqiyr-coreboot
error: Cannot build '/nix/store/kyjcdjvpg00pg3pgslvdj37dq7lsj7vk-coreboot-toolchain-i386-25.09.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f1j59jbyp6nvr4b8qjrzd11ph07r73h0-coreboot-toolchain-i386-25.09
```

No matter what you do, if you try to build (without hydra doing the caching) this happens.

### Steps to reproduce

Try to build coreboot-toolchain without caching.

In my case, I did: `nix build .#coreboot-toolchain.i386 --offline`

### Expected behaviour

No eval failure.

### Screenshots

_No response_

### Relevant log output

```console
error: output '/nix/store/bviw1w1ga0xiag1d8h74g3jlcq7sqiyr-coreboot' is not allowed to refer to the following paths:
         /nix/store/bviw1w1ga0xiag1d8h74g3jlcq7sqiyr-coreboot
error: Cannot build '/nix/store/kyjcdjvpg00pg3pgslvdj37dq7lsj7vk-coreboot-toolchain-i386-25.09.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f1j59jbyp6nvr4b8qjrzd11ph07r73h0-coreboot-toolchain-i386-25.09
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473559
