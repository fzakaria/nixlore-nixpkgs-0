From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfsprogs: unpatched python shebang
Date: Sat, 06 Dec 2025 03:08:01 +0000
Message-ID: <468312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468312
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`xfsprogs` includes 2 python scripts, `xfs_scrub_all` and `xfs_protofile`. Those use the unpatched `#!/usr/bin/python3` atm, making them unrunnable if not explicitly run with `python`.

### Steps to reproduce
```shell
$ nix-shell -p xfsprogs --run xfs_scrub_all
/tmp/nix-shell-120929-0/rc: /nix/store/qq0abwbgi87fijkkdbnmy0a32xdb4v7c-xfsprogs-6.17.0-bin/bin/xfs_scrub_all: /usr/bin/python3: bad interpreter: No such file or directory
$ rg '#!.*python' $(nix-build --no-out-link -E '(import <nixpkgs> {}).xfsprogs')
/nix/store/qq0abwbgi87fijkkdbnmy0a32xdb4v7c-xfsprogs-6.17.0-bin/bin/xfs_scrub_all
1:#!/usr/bin/python3

/nix/store/qq0abwbgi87fijkkdbnmy0a32xdb4v7c-xfsprogs-6.17.0-bin/bin/xfs_protofile
1:#!/usr/bin/python3
```
### Expected behaviour

To be able to run `xfs_scrub_all` and `xfs_protofile` with python3 implicitly.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.650.8bb5646e0bed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/multisn8/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/multisn8/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/multisn8/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/multisn8/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/multisn8/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p636id3znckcwk6hyxmibwgp9jl15zn1-lix-2.93.3/share`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@dezgeg @ajs124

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468312
