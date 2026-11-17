From: "TomosLeggett" <TomosLeggett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vial: fails to start, Qt xcb plugin can't load (libgpg-error missing from FHS env)
Date: Tue, 17 Nov 2026 12:35:08 +0000
Message-ID: <589498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589498
X-GitHub-Login: TomosLeggett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`vial` 0.7.5 starts but never shows a window. It fails to load Qt's `xcb` platform plugin because `libgpg-error` is missing from the FHS environment built by `appimageTools.wrapType2`.

Running `Vial` from a terminal prints:

```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

Reinstalling the application may fix this problem.
```

With `QT_DEBUG_PLUGINS=1` the real cause is shown:

```
Cannot load library .../opt/Vial/PyQt5/Qt/plugins/platforms/libqxcb.so: (libgpg-error.so.0: cannot open shared object file: No such file or directory)
```

A fix is to add `extraPkgs = pkgs: [ pkgs.libgpg-error ];` to the `appimageTools.wrapType2` call in `pkgs/by-name/vi/vial/package.nix`. I tested this locally and Vial starts and detects the keyboard.

Running under niri (Wayland) via xwayland-satellite, so Qt uses `xcb`.


### Steps to reproduce

1. On NixOS, add `vial` to `environment.systemPackages` or `home.packages` (or run `nix shell nixpkgs#vial`).
2. Run `Vial` in a graphical session (X11 or XWayland, with `DISPLAY` set).
3. Optionally run `QT_DEBUG_PLUGINS=1 Vial` to see the missing `libgpg-error.so.0`.

### Minimal reproducer

```nix

```

### Expected behaviour

The Vial GUI window opens and detects connected Vial keyboards.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261113.d5cc683`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/zakqk45ps6q9s4fjnjqkvp8hdnhkgd5f-sourc

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/589498
