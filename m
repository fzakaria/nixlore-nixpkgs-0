From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: emacsclient.desktop is broken when run with no file (ie from launcher)
Date: Tue, 08 Sep 2026 15:19:32 +0000
Message-ID: <561300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561300
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When launching emacs client from a launcher, or via `gtk-launch`, without a filename argument, nothing happens.

### Steps to reproduce

1. In `nix-shell -p gtk3`, run `gtk-launch emacsclient.desktop`
2. Nothing happens

### Expected behaviour

A new emacs frame.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Happened somewhere in range f13ff45afd1bb73e640eaa08a7066dbed07e3238..=c043004d1c6985732bcc1cbc5a9c9aecbbb4e0f0

There seems to have been some change to the `.desktop` file, although I can't see one upstream so I'm not sure why:
```
$ diff /nix/var/nix/profiles/system-142-link/sw/share/applications/emacsclient.desktop /nix/var/nix/profiles/system/sw/share/applications/emacsclient.desktop
6c6
< Exec=sh -c "if [ -n \\"\\$*\\" ]; then exec /nix/store/6yr4nyks2f81bp9jprimi2wd2vc4gl63-emacs-nodesktop-/bin/emacsclient --alternate-editor= --reuse-frame \\"\\$@\\"; else exec emacsclient --alternate-editor= --create-frame; fi" sh %F
---
> Exec=sh -c "if [ -n \\"\\$*\\" ]; then exec /nix/store/mm854576h7gylklffxrbjcbx23warnl5-emacs-nodesktop-/bin/emacsclient --alternate-editor= --create-frame; fi" sh %F
18c18
< Exec=/nix/store/6yr4nyks2f81bp9jprimi2wd2vc4gl63-emacs-nodesktop-/bin/emacsclient --alternate-editor= --create-frame %F
---
> Exec=/nix/store/mm854576h7gylklffxrbjcbx23warnl5-emacs-nodesktop-/bin/emacsclient --alternate-editor= --create-frame %F
22c22
< Exec=/nix/store/6yr4nyks2f81bp9jprimi2wd2vc4gl63-emacs-nodesktop-/bin/emacs %F
---
> Exec=/nix/store/mm854576h7gylklffxrbjcbx23warnl5-emacs-nodesktop-/bin/emacs %F
```
### System metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.108, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aria/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aria/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aria/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aria/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8sg28drxkav5yl3na1w98xz4g238vysa-lix-2.95.2/share`
 - nixpkgs: `/nix/store/igrbwnqkyn9z88d3kvwhgfrwh6firl0w-source`
```
### Notify maintainers

@AndersonTorres @adisbladis @jwiegley @jian-lin @panchoh

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561300
