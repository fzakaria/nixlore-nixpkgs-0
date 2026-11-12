From: "nstgc" <nstgc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extest: Is built as a 32b binary, but Steam is now 64b
Date: Thu, 12 Nov 2026 09:35:27 +0000
Message-ID: <587088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587088
X-GitHub-Login: nstgc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Steam can't load extest due to one being 32b and the other 64b. When launched from terminal:
> ERROR: ld.so: object '/nix/store/60crhda2cvknqf31lkizbaxa09f0frzl-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.

This results in Wayland complaining about remote interactions.


### Steps to reproduce

1. Set `programs.steam.extest.enable` to `true` in `configuration.nix`
2. Start steam

### Minimal reproducer

```nix

```

### Expected behaviour

I expect there to not be an error message and I expect to not see a pop up when Steam tries to emulate mouse and keyboard input.

### Screenshots

_No response_

### Relevant log output

```console
ERROR: ld.so: object '/nix/store/60crhda2cvknqf31lkizbaxa09f0frzl-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
```

### Additional context

Steam's had RT3 in the works for a while, but it's now been pushed to the stable branch with no opt out. Extest is already able to build with 
```
cargo build --release --target=x86_64-unknown-linux-gnu
```

 as per https://github.com/Supreeeme/extest/issues/39

### System metadata

this path will be fetched (18.7 KiB download, 59.9 KiB unpacked):
  /nix/store/bds9i60lxg8viivxw59b9l18hl8h1vcd-stdenv-linux
copying path '/nix/store/bds9i60lxg8viivxw59b9l18hl8h1vcd-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.13627.c56a87d8e41c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/9r2w1lv36llxs98gk60a9lw8s6qvgpdr-nixos-26.05/nixos`


### Notify maintainers

@puffnfresh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587088
