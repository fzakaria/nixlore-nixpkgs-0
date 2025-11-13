From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyqt6: could not load the Qt platform plugin "wayland"
Date: Thu, 13 Nov 2025 13:59:01 +0000
Message-ID: <461255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461255
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After updating channel 25.05, PyQt6 suddenly fails

### Steps to reproduce

1. use nix-shell
```nix
let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  packages = [

    (pkgs.python3.withPackages (python-pkgs: [
      # select Python packages here
      python-pkgs.pip
      python-pkgs.pyqt6
      python-pkgs.pyqt6-webengine
      python-pkgs.nbconvert
      python-pkgs.ipython
    ]))
  ];
}
```
2. run this file
```python
from PyQt6.QtWidgets import QApplication, QLabel
app = QApplication([])
label = QLabel("Hello from PyQt6 on NixOS!")
label.show()
app.exec()
```
### Expected behaviour

not fail

### Screenshots

_No response_

### Relevant log output
```console
$ nix-shell
this derivation will be built:
  /nix/store/jxr3ahaz830whn44aspf6ygfi1vpr1p3-python3-3.12.11-env.drv
building '/nix/store/jxr3ahaz830whn44aspf6ygfi1vpr1p3-python3-3.12.11-env.drv'...
created 574 symlinks in user environment

[nix-shell:~/$ python test_qt.py 
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: minimalegl, minimal, vnc, xcb, linuxfb, offscreen, eglfs, vkkhrdisplay, wayland-egl, wayland.

Aborted (core dumped)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.812676.c2448301fb85`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/igxxaqzi057by2pjgh4rqsv1xz5hr8np-nixos-25.05/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461255
