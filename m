From: "xenicle" <xenicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwig-studio: Desktops windows when saving or exporting fails to render in wayland
Date: Tue, 03 Mar 2026 09:31:45 +0000
Message-ID: <496155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496155
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When saving, saving as, or exporting audio in bitwig-studio the desktop windows fail to render properly in wayland, get this with Gnome.

### Steps to reproduce

Saving, saving as, or exporting audio in bitwig-studio, click on a folder the gdk desktop windows doesn't refresh/update but you can click on "cancel" for example.

### Expected behaviour

Gdk desktop windows doesn't refresh/update properly in wayland

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

As a workaround I have made a .nix imported in my configuration.nix with this :
```
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> {
    config = config.nixpkgs.config;
  };

  bitwig-wrapped = pkgs.writeShellScriptBin "bitwig-studio" ''
    export BITWIG_WAYLAND=1
    export GDK_BACKEND=wayland
    exec ${unstable.bitwig-studio}/bin/bitwig-studio "$@"
  '';

  bitwig-custom = pkgs.symlinkJoin {
    name = "bitwig-studio";
    paths = [
      bitwig-wrapped
      unstable.bitwig-studio
    ];
  };

in
{
  environment.systemPackages = [
    bitwig-custom
  ];
}
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260225.1267bb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"musnix, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/2fmdx1a2b9hkss7i43az0xfslhkd7hm4-source`

### Notify maintainers

@bfortz @michalrus @mrVanDalo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496155
