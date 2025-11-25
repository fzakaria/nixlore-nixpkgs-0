From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_gnome-shell_49.1_=E2=86=92_49.2?=
Date: Tue, 25 Nov 2025 18:23:17 +0000
Message-ID: <465014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465014
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Package name

gnome-shell

### Upstream version

49.2

### Nixpkgs version

49.1

### Changelog

https://gitlab.gnome.org/GNOME/gnome-shell/-/tags/49.2

### Additional context

49.2 backported [a fix](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/3939) for changing keyboard layouts with custom hotkey.

Steps to reproduce that issue on 49.1:
1. Use the following setup:
  ```nix
  # default.nix
  let
    pins = import ./npins;
  in (import "${pins.nixpkgs}/nixos/lib/eval-config.nix") {
    modules = [
      ({pkgs, lib, ...}: {
        services.displayManager.gdm.enable = true;
        services.desktopManager.gnome.enable = true;
        environment.systemPackages = [pkgs.gnome-tweaks];
        users.users.test.isNormalUser = true;
        users.users.test.password = "123";
        system.stateVersion = "25.11"; # No comment
      })
    ];
  }
  ```
  and `npins/sources.json`:
  ```json
  {
    "pins": {
      "nixpkgs": {
        "type": "Channel",
        "name": "nixos-25.11-small",
        "url": "https://releases.nixos.org/nixos/25.11-small/nixos-25.11beta5.a320ce8e6e2c/nixexprs.tar.xz",
        "hash": "sha256-SfyIbk0s4Jeb0GFfBHs0tH/0P9OqwMO3Yq7d60m2Few="
      }
    },
    "version": 6
  }
  ```
2. Build VM and run it: `nixos-rebuild build-vm -f . && result/bin/run-nixos-vm`
3. Open settings and add another keyboard layout (e.g. French AZERTY)
4. Open gnome-tweaks, go to Keyboard group, press Additional Layout Options and set Alt+Shift as next layout hotkey
5. Press Alt+Shift to change layout
6. Observe gnome hanging itself

Hotfixed by adding
```nix
nixpkgs.overlays = [
  (final_pkgs: prev_pkgs: {
    gnome-shell = prev_pkgs.gnome-shell.overrideAttrs (final: prev: {
      version = "49.2";
      src = prev_pkgs.fetchurl {
        url = "mirror://gnome/sources/gnome-shell/${lib.versions.major final.version}/gnome-shell-${final.version}.tar.xz";
        hash = "sha256-0TuFXY35nev37M+BC24FT9sK64fvixMZGKbkyRl6Asc=";
      };
    });
  })
];
```

### Notify maintainers

@NixOS/gnome

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465014
