From: "jakobwerner" <jakobwerner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/flatpak: Open links with flatpak applications doesn't work
Date: Thu, 02 Oct 2025 15:34:33 +0000
Message-ID: <448015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448015
X-GitHub-Login: jakobwerner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I tested this only with the GNOME desktop environment. If there are apps installed via flatpaks, then opening a link with a flatpak application doesn't work.

I also noted that the flatpak apps cannot be chosen as default applications in the GNOME settings menu.

### Steps to reproduce

1. Start with the default GNOME installation of NixOS.
2. enable flatpaks with
```
services.flatpak.enable = true;
```
3. install a few flatpaks. List installed flatpaks:
```
$ flatpak list --app
Name             Application ID                       Version        Branch        Installation
LibreWolf        io.gitlab.librewolf-community        142.0-1        stable        system
Evolution        org.gnome.Evolution                  3.56.2         stable        system
```
The applications appear in the desktop menu and they launch and function properly.
4. Try to open a a `mailto` link from a browser. Flatpak-installed Evolution email client is not available.
5. Evolution is also not available as a default application in the GNOME settings app.

### Expected behaviour

I can choose flatpak applications to open links

### Screenshots

#### try to open mailto link

https://github.com/user-attachments/assets/bd2d9506-e113-4967-bc76-db7650f6de50

#### try to choose evolution as default mail app

note there is no dropdown menu, only preinstalled Geary can be chosen.

https://github.com/user-attachments/assets/475ebd74-6220-4ef1-965b-7a78b56e041c

### Relevant log output
```console

```
### Additional context

I also tried to play with the following options, without success:
```
xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
    xdgOpenUsePortal = true;
  };
```
### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`
```
### Notify maintainers

@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448015
