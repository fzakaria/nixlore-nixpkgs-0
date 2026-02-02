From: "aktau" <aktau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcsx2: pcsx2-qt binary does not take command-line arguments.
Date: Mon, 02 Feb 2026 20:59:47 +0000
Message-ID: <486382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486382
X-GitHub-Login: aktau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I'm using https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pc/pcsx2/package.nix. Thanks, it's amazing.

One thing I'd like though is to start pcsx2 in fullscreen mode (`-fullscreen`) and big picture mode (`-bigpicture`).

However, it appears that the (wrapper?) pcsx2-qt binary doesn't take any flags at all. Even `-help`. See reproduction steps.

Don't worry about the core dump, it's because no display server is running on my remote session. I can get it to run just fine. It just doesn't respect the flags.

### Steps to reproduce

```
$ nix-shell pcsx2
$ pcsx2-qt -help
qt.qpa.xcb: could not connect to display
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, offscreen, minimal, xcb, vnc, linuxfb, vkkhrdisplay, wayland-brcm, wayland-egl, wayland, minimalegl.

zsh: abort (core dumped)  /nix/store/z930k2aacx9jz2xh32clljdx5b4h2irc-pcsx2-2.6.0/bin/pcsx2-qt -help
```

### Expected behaviour

I expected it to accept (and act upon) some of the options detailed in https://wiki.pcsx2.net/index.php?title=Command-line_support

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.3064.64049ca74d63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/vac8x2i4dlw7j7726fbs7ma1g6k9b7rq-nixos-25.11.3064.64049ca74d63/nixos`


### Notify maintainers

@GovanifY @matteo-pacini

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486382
