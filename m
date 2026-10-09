From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libepoxy: disabling `x11Support` is breaking `gtk3` build
Date: Fri, 09 Oct 2026 14:40:34 +0000
Message-ID: <572150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572150
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Attempting to build `gtk3` with `x11Support` set to false results in a build failure.

### Steps to reproduce

1. Attempt to build `gtk3` with `x11Support = false;`.

### Expected behaviour

`gtk3` builds without X11 support.

### Screenshots

_No response_

### Relevant log output
```console
In file included from ../gdk/wayland/gdkprivate-wayland.h:35,
                 from ../gdk/wayland/gdkdnd-wayland.c:25:
../gdk/wayland/gdkdisplay-wayland.h:53:10: fatal error: epoxy/egl.h: No such file or directory
   53 | #include <epoxy/egl.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
...
In file included from ../gdk/wayland/gdkprivate-wayland.h:35,
                 from ../gdk/wayland/gdkapplaunchcontext-wayland.c:27:
../gdk/wayland/gdkdisplay-wayland.h:53:10: fatal error: epoxy/egl.h: No such file or directory
   53 | #include <epoxy/egl.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
...
In file included from ../gdk/wayland/gdkdisplay-wayland.c:36:
../gdk/wayland/gdkdisplay-wayland.h:53:10: fatal error: epoxy/egl.h: No such file or directory
   53 | #include <epoxy/egl.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
...
```
### Additional context

I label this a `libepoxy` issue because the `x11Support` is propagated to it from `gtk3`. Setting that parameter to false disables both EGL and GLX build flags, as well as prevents `libGL` from being added to build inputs (see below for snippets).
```Nix
mesonFlags = [
    "-Degl=${lib.boolToYesNo (x11Support && !stdenv.hostPlatform.isDarwin)}"
    "-Dglx=${lib.boolToYesNo x11Support}"
    ...
  ];
...
propagatedBuildInputs =
    lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
      libGL
    ]
    ++ lib.optionals x11Support [
      libx11
    ];
```
This has the unintended consequence of removing the ability to build `gtk3` without X11 support. The result is seen in snippets from build log above.

In other words, the fix has to come from properly configuring `libepoxy` package.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, finix, rolling, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/0r7xswpqa49y26bl05lydybpw86sywmq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572150
