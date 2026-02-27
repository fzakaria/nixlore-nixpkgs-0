From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa: missing gsettings schema wrapping
Date: Fri, 27 Feb 2026 08:07:40 +0000
Message-ID: <494628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494628
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Depending on the environment it is launched from, opening a file chooser from a firefox pwa makes it crash.

### Steps to reproduce

- Install a pwa which has a file chooser (for me it was the gomuks matrix client)
- launch it: `firefoxpwa site launch [...]` from a terminal
- attempt to open the file chooser (file attachment button)

### Expected behaviour

The file chooser should appear

### Screenshots

_No response_

### Relevant log output

```console

[Parent 1361311, Main Thread] ###!!! ASSERTION: No GSettings schemas are installed on the system: 'glib assertion', file /build/firefox-148.0/toolkit/xre/nsSigHandlers.cpp:198

(FFPWA-00000000000000000000000001:1361311): GLib-GIO-ERROR **: 13:08:54.270: No GSettings schemas are installed on the system
ExceptionHandler::GenerateDump attempting to generate:/home/yuka/.local/share/firefoxpwa/profiles/00000000000000000000000001/minidumps/146d0c42-c5f5-32e4-6af5-8678a6ce1951.dmp
ExceptionHandler::GenerateDump cloned child 1361652
ExceptionHandler::SendContinueSignalToChild sent continue signal to child
ExceptionHandler::WaitForContinueSignal waiting for continue signal...
ExceptionHandler::GenerateDump minidump generation succeeded

(crashreporter:1361653): Gtk-WARNING **: 13:08:54.529: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.

```

### Additional context

The firefoxpwa package copies over files from firefox-unwrapped. It then attempts to wrap the firefoxpwa executable with the GTK_PATH etc., but this wrapping seems to be incomplete compared to the normal firefox wrapper. Maybe it would be a good idea to wrap firefoxpwa entirely using wrapFirefox.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260226.459f477`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260225-dev_c090a9d
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bl8dz52lax5sng1g67b7hd67mga1vanf-lix-2.95.0-pre20260225-dev_c090a9d/share`
 - nixpkgs: `/nix/store/dpacygabgk3ncysjhsfnmb4ah58l74bh-source`

### Notify maintainers

@camillemndn 
@pasqui23 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494628
