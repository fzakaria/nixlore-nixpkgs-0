From: "pablomartan" <pablomartan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client: error loading library zvbi; fails to start
Date: Sat, 23 Aug 2025 10:23:14 +0000
Message-ID: <436153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436153
X-GitHub-Login: pablomartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The program `nextcloud` provided by the package `nextcloud-client` doesn't start, yielding this error:

```sh
nextcloud: error while loading shared libraries: /nix/store/96z9wd4p0ivjy2jl8pvgm29rhjhw1v3i-zvbi-0.2.44/lib/libzvbi.so.0: file too short
```

This file is in fact empty.

I couldn't find where it is a dependency, as it doesn't error on 24.11, and none of the new dependencies added on 25.05 has `zbvi` as a dependency.

### Steps to reproduce

1. Create a shell with `nextcloud-client` (I did it using flakes):

```sh
nix shell github:nixos/nixpkgs/nixos-25.05#nextcloud-client
```

2. Run `nextcloud`



### Expected behaviour

The `zvbi`should not be empty, and running `nextcloud` should work.

### Screenshots

_No response_

### Relevant log output

```console
nextcloud: error while loading shared libraries: /nix/store/96z9wd4p0ivjy2jl8pvgm29rhjhw1v3i-zvbi-0.2.44/lib/libzvbi.so.0: file too short
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6-zen1, NixOS, 24.11 (Vicuna), 24.11.718051.9b5ac7ad4529`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Kranzes @SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436153
