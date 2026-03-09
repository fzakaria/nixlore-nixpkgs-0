From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unknown(qt related): Segmentation fault from unstable at 25.11
Date: Mon, 09 Mar 2026 01:22:54 +0000
Message-ID: <498087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498087
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rushing writes for searchable/transparency, sorry if misunderstanding.

### Nixpkgs version

- Stable (25.11)

### Describe the bug
I have no idea what happened; Did bump flake, probably nixpkgs `cf59864ef8aa2e178cccedbe2c178185b0365705` `05867c6c37266983faccbcca165fad9d2d4db185`, i was not able to open qt-related app, including `telegram-desktop`, `freecad`.

`QT_QPA_PLATFORMTHEME=dummy <application-name>` works fine, while i don't use KDE plasma.

Removing this option and works normally without overriding `QT_QPA_PLATFORMTHEME`.
```
qt.enable = true;
qt.platformTheme = "qt5ct";
```
Please close this if it is invalid or so. Looks like someone got also affected at nixos matrix.

### Steps to reproduce

Not sure; i've tested with 25.11 iso kde plasma and didnt reproducable. i'm using niri.

1. run 25.11 with KDE plasma target.
2. run `nix --extra-experimental-features "nix-command flakes" run github:nixos/nixpkgs/nixos-unstable#telegram-desktop`
3. see segmentation fault

### Expected behaviour

Not segfault, app should just open normally..

### Screenshots

_No response_

### Relevant log output
```console
https://gist.github.com/ilsubyeega/55f41ff50659d9defdd5dcfa9ab473e5
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498087
