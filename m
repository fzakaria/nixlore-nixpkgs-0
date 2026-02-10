From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.qt6ct: KDE theming support missing
Date: Tue, 10 Feb 2026 09:43:02 +0000
Message-ID: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

As mentioned by upstream maintainer in https://github.com/NixOS/nixpkgs/pull/384376#issuecomment-2701697975, the `qt6ct` fork that is being used has KDE theming support. However, it seems that it hasn't been added to the package in Nixpkgs.

Indeed, I'm using Hyprland and I need to add a patch (attached) to fix theming with Dolphin especially.

### Steps to reproduce

With Home Manager (25.11), Hyprland and Dolphin, use:
```nix
home.sessionVariables."QT_QPA_PLATFORMTHEME" = "qt5ct";

qt = {
  enable = true;
  platformTheme.name = "qtct";
  style.name = "kvantum";
 };
```
Open Dolphin: the Qt theme is not rendered correctly (see screenshot)

---

Apply [qt6ct-0.11.patch](https://github.com/user-attachments/files/25205239/qt6ct-0.11.patch) with this instead:
```nix
{ pkgs, ... }:
{
  home.sessionVariables."QT_QPA_PLATFORMTHEME" = "qt5ct";

  home = {
    packages = with pkgs; [
      (kdePackages.qt6ct.overrideAttrs (oldAttrs: {
        patches = (oldAttrs.patches or [ ]) ++ [ /path/to/qt6ct-0.11.patch ];
        name = "qt6ct-kde";
      }))
      kdePackages.qtstyleplugin-kvantum
      libsForQt5.qt5ct
      libsForQt5.qtstyleplugin-kvantum
    ];
  };
}
```
Open Dolphin: the Qt theme is rendered correctly (see screenshot).

### Expected behaviour

`kdePackages.qt6ct` should have KDE theming support

### Screenshots

- Without patch:

https://github.com/user-attachments/assets/98680ae3-8460-4db1-ad62-340fdcd8c454

- With patch:

https://github.com/user-attachments/assets/7a036c33-b26c-4495-b0f7-4b08fc5c859c

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`

### Notify maintainers

@Flakebi @Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489021
