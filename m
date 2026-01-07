From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-gtk: 100% cpu usage and no print-dialog shown
Date: Wed, 07 Jan 2026 18:17:05 +0000
Message-ID: <477826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477826
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hi!
I'm using niri as my wayland compositor.
I've configured niri to use xdg-desktop-portal-gtk for printing like this: `config.niri."org.freedesktop.portal.Print" = [ "gtk" ];` but trying the gnome portal the problem persists.

Trying to print from any application that uses xdk-desktop-portal-(gtk, gnome) to show a print dialog makes xdg-desktop-portal-gtk (in my case) use 100% cpu usage and the print dialog isn't shown.

The printer works ok from the command line using i.e. `lpr`.

The `journalctl --user -u xdg-desktop-portal-gtk.service -f` doesn't show any relevant information

### Steps to reproduce

Try to print from any application like `firefox`, `papers`, `geany`, etc...

### Expected behaviour

Show a print dialog and let the user print the document.

### Screenshots

https://github.com/user-attachments/assets/6f0746d8-aa67-4728-b633-42a6c36de6d4

### Relevant log output
```console
journalctl --user -u xdg-desktop-portal-gtk.service -f

ene 07 18:34:56 acb-nixos systemd[2211]: Starting Portal service (GTK/GNOME implementation)...
ene 07 18:34:56 acb-nixos systemd[2211]: Started Portal service (GTK/GNOME implementation).
```
### Additional context

I don't know since this problem is happening as I don't usually print.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 25.11 (Xantusia), 25.11.20260105.3c9db02`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/05zq22ry219543phf7q87d883kxl6ry7-source`

### Notify maintainers

@jtojnar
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
GitHub: https://github.com/NixOS/nixpkgs/issues/477826
