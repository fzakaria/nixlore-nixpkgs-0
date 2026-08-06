From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `-l:` linker option cannot find an absolute path to a library
Date: Thu, 06 Aug 2026 13:47:19 +0000
Message-ID: <549882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549882
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Using the `-l:` flag to link to a library with an absolute path to it results to linker not being able to find that library.

Output example of using `-l:` on `lld` linker:
```
ld.lld: error: unable to find library -l:/nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-libfoo/lib/libfoo.a
```

### Steps to reproduce

1. Write a simple C code.
2. Link a randomly chosen library with `-l:` option + path to that library.
3. See error

### Expected behaviour

It should compile the code with no problem.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

FYI, that only happens inside a sandbox build. Outside of that the linker seems to just recognize any passed library.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5-cachyos-lto, NixOS, 26.11 (Zokor), 26.11pre1045908.a5cbcfe95479`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/komo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/komo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/komo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/komo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/komo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fsci1i1dy3zz1syfwl6ljpwxhjkfwxny-lix-2.95.2/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/549882
