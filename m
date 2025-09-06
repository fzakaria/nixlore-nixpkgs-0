From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manim-slides: presentation not working
Date: Sat, 06 Sep 2025 19:59:33 +0000
Message-ID: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

(Also e-mailed to benedikt.peetz@b-peetz.de.)

Thanks for packaging manim-slides, much appreciated! Just to let you know, I've been struggling getting presentations working.

I tried many different packages, both Python 3.13 and 3.12, but nothing seemed to work. Also tried using pip and virtual environments, but that became a mess and couldn't figure it out 😉

From the .nix source I found out that there is a parameter, withGui, but unfortunately I am not a Nix wizard that knows how to change it 😉 I did try writing the following shell.nix:
```
{ pkgs ? import <nixpkgs> {} }:
let manim-slides-gui = pkgs.manim-slides.override { withGui = true; };
in pkgs.mkShell {
  name = "xyz";
  buildInputs = with pkgs; [
    ffmpeg manim manim-slides-gui python312Packages.pyqt6
  ];
}
```
but to no avail. Manually adding the pyqt6 package did not work either. It seems the Nix-specific manim-slides documentation is now out-of-date:

https://github.com/jeertmans/manim-slides/blob/main/docs/source/installation.md

Maybe you know a way to solve this issue? Hope you'd be willing to help!

### Steps to reproduce

First, I open a shell:
```
> nix-shell -p manim-slides
```
Then I render the example (from the manim slides website [0]):
```
> manim-slides render slides.py BasicExample
```
This work! Next, I wish to open the presentation:
```
> manim-slides BasicExample
```
This however crashes with the following:
```
...
  File "nix/store/vlzf0bzpbm3fad22la329mrm095bzj2h-python3.12-manim-slides-5.5.1/lib/python3.12/site-packages/manim_slides/present__init__.py", line 300, in present
    from .player import Player
  File "/nix/store/vlzf0bzpbm3fad22la329mrm095bzj2h-python3.12-manim-slides-5.5.1/lib/python3.12/site-packages/manim_slides/present/player.py", line 8, in <module>
    from qtpy.QtMultimediaWidgets import QVideoWidget
  File "/nix/store/l70mb7h0vqwq12a61zxhpxpnbqll43y0-python3.12-qtpy-2.4.3/lib/python3.12/site-packages/qtpy/QtMultimediaWidgets.py", line 15, in <module>
    from PyQt6.QtMultimediaWidgets import *
ModuleNotFoundError: No module named 'PyQt6.QtMultimediaWidgets'
```
[0] https://manim-slides.eertmans.be/latest/quickstart.html

### Expected behaviour

The presentation to launch in a window.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.809451.fe83bbdde2cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/6x02pxisqq5dmg7jcbqwbrp68jcj14rw-nixos-25.05/nixos`

### Notify maintainers

@bpeetz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440756
