From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: ControlPath too lang
Date: Sun, 01 Mar 2026 10:38:15 +0000
Message-ID: <495484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495484
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When doing a `--target-host` build inside a nix shell, ssh will give the error

> ControlPath too long ('/tmp/nix-shell-1kqklgwvzyb463sasqq66q1dg1/build-top-5akhvh2zwhki2f96cbcyh1wlj3/nixos-rebuild.47i6dz8c/ssh-gerd.fricloud.dk' >= 108 bytes)

### Steps to reproduce
```bash
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p jq nixos-anywhere
set -ex

nixos-rebuild \
    --keep-going \
    -I nixos-config=./machines/gerd.nix \
    build --target-host "<username>@<ip>"
```
Use this script, and then observe that the controlpath error is thrown.

### Expected behaviour

I would expect it to copy the closures to the remote host, without erroring out on the controlpath.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

If I call the script with a different TMPDIR it works, ie. `TMPDIR=/tmp ./deploy`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/eyjhb/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/eyjhb/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/eyjhb/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/eyjhb/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - channels(eyjhb): `"nixos"`
 - nixpkgs: `/nix/store/jcx3njmmib7hbxvjpz3lmcj7l2cab8s0-pkgs-unstable-patched`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495484
