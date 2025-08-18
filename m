From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus: ignores configuration in `/usr/share/dbus-1`
Date: Mon, 18 Aug 2025 00:34:22 +0000
Message-ID: <434591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434591
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

dbus ignores any unit files in `/usr/share/dbus-1`.  This means that using nixpkgs dbus outside of NixOS requires awkward contortions to place all the unit files in `/etc`, regardless of where the upstream puts them and regardless of whether they should be located there.

I have not checked dbus-broker but I believe the same applies there.

### Steps to reproduce

Use nixpkgs dbus on a system where system-provided unit files are in `/usr/lib` as per FHS and systemd documentation.  The dbus daemon will not start because it cannot find its configuration file.


### Expected behaviour

Bus daemon starts.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is due to a nixpkgs downstream patch.  The below system metadata is not fully correct as I am actually using Spectrum OS’s pinned nixpkgs and I found the bug on a separate machine.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre844474.fbcf476f790d
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: (long list omitted as they are not relevant and I am having to type this in by hand)
Store directory: /nix/store
State directory: /nix/var/nix:
Data directory: /nix/store/(long hash)-lix-2.91.3/share
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434591
