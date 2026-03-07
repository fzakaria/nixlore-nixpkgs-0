From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-buildx: docker cannot locate docker-buildx binary
Date: Sat, 07 Mar 2026 17:26:40 +0000
Message-ID: <497647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497647
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `docker-buildx` binary is now a requirement in order to run ddev (see: https://ddev.com/blog/docker-buildx-requirement-v1-25-1/). 

However, even when explicitly installed, docker cannot find the binary. 

Docker's own documentation for buildx indicates that the binary needs to be located within the home directory (https://github.com/docker/buildx?tab=readme-ov-file#linux-packages)

In particular, the binary needs to be callable from `~/.docker/cli-plugins/docker-buildx`

In my experience, a simple symlink from `.docker/cli-plugins` up to the package source solves the issue, but it would be great if the package build took care of this out of the box, or at least made note of this requirement somewhere.

### Steps to reproduce

Download ddev, docker-credential-helpers, and docker-buildx and attempt to start a new ddev project.

Docker will fail, complaining that it cannot find the buildx binary. It will direct users to the buildx documentation, which describes where the binary needs to be found.

### Expected behaviour

Docker should be able to find the buildx binary where it expects it in the $HOME directory

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260303.8c809a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/abenbow/.config/nix/nix.conf:/nix/store/z3zvr36x97hxd9csmy0a92n4a5raq04n-kglobalacceld-6.6.2/etc/xdg/nix/nix.conf:/home/abenbow/.config/kdedefaults/nix/nix.conf:/nix/store/cfdhl8pv8prran9gcz6irxwky0zfj5il-plasma-workspace-6.6.2/etc/xdg/nix/nix.conf:/nix/store/qq7hh1pnbzrwcls8imznbw7j3r1z9725-baloo-6.23.0/etc/xdg/nix/nix.conf:/home/abenbow/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/abenbow/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/abenbow/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/abenbow/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/abenbow/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/abenbow/.nix-defexpr/channels/nixpkgs`


### Notify maintainers

@developer-guy 
@bobrik 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497647
