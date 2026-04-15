From: "scriptis" <scriptis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: `font-subset` engine binary is no longer +x on nixos-unstable
Date: Wed, 15 Apr 2026 17:01:06 +0000
Message-ID: <510355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510355
X-GitHub-Login: scriptis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Flutter sometimes tries to execute `$out/bin/cache/artifacts/engine/linux-x64/font-subset`, which seems to have lost +x on unstable, and can no longer be executed.

This is a regression from 3.38.3 (haven't bisected an exact version) and affects both web and mobile builds with font pruning (e.g., for material icons).

### Steps to reproduce

Compare the executable bit `ls -alh $(realpath $(dirname $(which flutter))/cache/artifacts/engine/linux-x64/font-subset)` on `nixos-unstable` versus `nixos-25.11`:

Unstable:

`.r--r--r-- root root 250 KB Thu Jan  1 00:00:01 1970 /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/font-subset`

Stable (25.11):

`.r-xr-xr-x root root 1.7 MB Thu Jan  1 00:00:01 1970 /nix/store/prrz7yzklwvzgdhzmfwdirny5k3qxby8-flutter-artifacts-universal-x86_64-linux/bin/cache/artifacts/engine/linux-x64/font-subset`

### Expected behaviour

`font-subset` is executable. `flutter_tester` should probably also be executable, but I haven't run into a build failure for that yet.

### Screenshots

_No response_

### Relevant log output

```console
Target web_release_bundle failed: ProcessException: Found candidates, but lacked sufficient permissions to execute "/nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/font-subset".
  Command: /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/font-subset
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.17, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/dt/.config/nix/nix.conf:/nix/store/075xpcbkp3005nn1lp9k7hv14jcfjdzb-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/dt/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/dt/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dt/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/dh3ks9g3l0cy6h9iilncx2gnz21kwn9z-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gdxrycycvhnhgg13rqmhmcfv16bbl7s0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/74cc2id747d3rgf9hg4d6ip1xqf6p88h-source`
```

### Notify maintainers

@ericdallo @RossComputerGuy @FlafyDev @hacker1024 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510355
