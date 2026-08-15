From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbluray: Should depend on an older version of Java
Date: Sat, 15 Aug 2026 06:43:25 +0000
Message-ID: <552898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552898
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Due to various hardening and deprecations over the years, a lot of BD-J disc menus don't work very well or at all with recent Java versions. Some of these are issues that libbluray could theoretically fix, others are the disc's BD-J code trying to do things that are no longer allowed. It seems the common consensus is that Java 8 works the best. (Easier for libbluray to hook, more compatible with the actual code found on discs).

### Steps to reproduce

1. Witness several BD-J discs failing to initiate playback on vlc as built by default.
2. Build a version using Java 8: `nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.vlc.override { libbluray-full = pkgs.libbluray.override { withJava = true; withAACS = true; withBDplus = true; jdk21 = pkgs.jdk8; jre21_minimal = pkgs.jre8_headless // { override = _: pkgs.jre8_headless; }; }; }' -o vlc_jre8`
3. See that those same discs play back fine with this version.

### Expected behaviour

libbluray-full should be built with the most-compatible version by default.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.4937.8eeec934ae0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rkjnsn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rkjnsn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rkjnsn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rkjnsn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04485vjl95k8lpdpl9jzmyvkj3gjbyh3-lix-2.94.2/share`
 - channels(root): `""`
 - channels(rkjnsn): `""`
 - nixpkgs: `/var/lib/nix-channels/nixpkgs`

### Notify maintainers

@amarshall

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552898
