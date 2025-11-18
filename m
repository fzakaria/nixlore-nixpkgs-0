From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Tue, 18 Nov 2025 16:35:33 +0000
Message-ID: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Follow up to #462864. 

With a recent update to nixos-unstable, orca is enabled by default on graphical desktops and cannot be disabled. Strangely, this is not reflected in the KDE accessibility settings, where all toggles are off. Enabling-and-disabling does nothing. Only temporary solution for the constant screen reader going off was to tell Orca to not read, but it's still running in the background.

I am assuming it has something to do with #461953. Probably affects non-KDE desktops with orca installed as well.

Update: reproducible on COSMIC. It seems some desktops like to start orca themselves, seemingly outside systemd, and expect it to work that way. setting orca to be wantedBy graphical-session.target effectively means no one on other desktops can turn orca off.

Temporary fix is to set ```systemd.user.services.orca.wantedBy = lib.mkForce [];```.

### Steps to reproduce

1. Be on Plasma desktop (could affect other desktops, untested).
2. Update to latest nixos-unstable.
3. Screen reader et al is enabled and reading your screen by default.
4. Accessibility settings in KDE System Settings does nothing.

### Expected behaviour

Screen reader et al should only turn on when I tell them to.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source
 ```

### Notify maintainers

@berce 

@ElvishJerricco (tagging you because you had the last commit)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462935
