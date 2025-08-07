From: "JeremyJedynak" <JeremyJedynak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Thu, 07 Aug 2025 00:06:03 +0000
Message-ID: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627
X-GitHub-Login: JeremyJedynak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The pkgs.openscad derivation from nixos-unstable **mandatorily requires a nixGL wrapper** to access the host's graphics drivers. However, even with nixGL configured, the application fails to launch a fully functional graphical window when started from a .desktop entry on a non-NixOS system (specifically, Chromebook Crostini using a Wayland compositor, but likely also Gnome and KDE). It crashes with graphics context errors immediately after the initial file dialog. The issue is resolved by explicitly injecting WAYLAND_DISPLAY and XDG_RUNTIME_DIR into the execution environment.

### Steps to reproduce

1. Environment Setup:

- Use a Chromebook with Crostini (Debian VM). The bug likely manifests in other Wayland linux desktop environments, including Gnome and KDE.
- Install Nix with a multi-user daemon. 
- Set up Home Manager with Flakes, defining a flake.nix in the home directory (~).
- Add nixpkgs/nixos-unstable, home-manager/master, and nixgl/main as inputs to flake.nix.
- In the home.nix module, install pkgs.nixgl.nixGLIntel and pkgs.openscad in home.packages.
- Fix cros-garcon.service PATH and XDG_DATA_DIRS to include the Nix profile.
- Run nix --extra-experimental-features "nix-command flakes" run home-manager/master -- switch --flake .

2. Trigger the Bug:

- Click the default "OpenSCAD" icon that appears in the Chromebook menu.
- In the application's initial file dialog, attempt to create a new file or open an existing one.

### Expected behaviour

The OpenSCAD application should launch a fully functional graphical window, allowing the user to begin 3D modeling.

### Screenshots

**Actual Behavior**:

The application displays the initial file dialog correctly. However, upon making any selection (e.g., clicking "New" or "Open"), the application crashes. The main modeling window never appears. When launched from an interactive terminal, the following errors are reported immediately before the crash:

```
qt.qpa.wayland: EGL not available
QOpenGLWidget: Failed to create context
qt.qpa.backingstore: composeAndFlush: QOpenGLContext creation failed
```

### Relevant log output

```console
qt.qpa.wayland: EGL not available
QOpenGLWidget: Failed to create context
qt.qpa.backingstore: composeAndFlush: QOpenGLContext creation failed
```

### Additional context

**Analysis & Proposed Workaround**
The issue is that pkgs.openscad (a Qt application) **requires the nixGL wrapper** to access the host system's graphics drivers. However, even with nixGL in the execution path, the application **requires the WAYLAND_DISPLAY and XDG_RUNTIME_DIR environment variables to be explicitly set** to establish its main graphical context. The default Exec=openscad command, when run via cros-garcon, does not have these variables in its environment, causing the crash.

The workaround that resolved the issue was to create a custom launcher script that explicitly sets these variables before executing nixGLIntel openscad, and then to make a custom .desktop entry point to that script.

**Recommended Upstream Fix:**

The pkgs.openscad derivation should be modified to use lib.wrapProgram to automatically inject the WAYLAND_DISPLAY and XDG_RUNTIME_DIR environment variables into its own executable. This would make the default pkgs.openscad package self-sufficient and compatible with Wayland environments, resolving the issue for all users without requiring custom scripts or .desktop files. See the Nix packages for Inkscape and Gimp, which appear to implement this correctly as they launch correctly.

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/9sxc7v1q8mcw1jfvhsbr95si224cd8bz-nix-info
copying path '/nix/store/9sxc7v1q8mcw1jfvhsbr95si224cd8bz-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76-08096-g300882a0a131, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lhdwxcz2dysbx800rmpd1gzsapjp65z5-nixpkgs/nixpkgs`

### Notify maintainers

@bjornfor @7c6f434c 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431627
