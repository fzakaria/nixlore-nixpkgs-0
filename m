From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/NIXOS_OZONE_WL: NIXOS_OZONE_WL is outdated for newer electron apps
Date: Fri, 14 Nov 2025 16:18:30 +0000
Message-ID: <461622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461622
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

For electron versions newer than 38, it defaults to wayland based on ``XDG_SESSION_TYPE`` mirroring upstream chromium changes. [Breaking change](https://www.electronjs.org/docs/latest/breaking-changes#removed-electron_ozone_platform_hint-environment-variable). Users can still force Xwayland by passing ``--ozone-platform=x11``.
However ``NIXOS_OZONE_WL`` in nixpkgs is achieved by adding the ``--ozone-platform-hint=auto`` in electron app desktop files (if I understand correctly), and this will be ignored going forward. I tested this with slack and vesktop in nixos unstable and they do ignore those variables (using their default electron versions).
For older apps that still rely on older versions of electron, this will still work normally and is necessary for the app to launch natively wayland.
I think this variable should probably be deprecated sooner or later, and all the desktop files for electron apps can delete the relevant parts. Or instead add in ``--ozone-platform=x11`` to have sort of a reverse ``NIXOS_OZONE_WL`` for the people that want a way to launch their electron apps in xwayland in wayland.

### Steps to reproduce

Use an electron app that uses nixpkgs' electron in wayland. It will default start in wayland with ``NIXOS_OZONE_WL`` having no effect set or unset.

### Expected behaviour

NIXOS_OZONE_WL should affect related apps

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The same thing should happen in chromium, but I don't see it having the modified desktop file, so I think this doesn't apply.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`

### Notify maintainers

@TomaSajt 
@yayayayaka 
@teutat3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461622
