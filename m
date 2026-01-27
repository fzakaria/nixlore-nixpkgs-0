From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: Fails to render due to broken EGL implementation
Date: Tue, 27 Jan 2026 02:01:15 +0000
Message-ID: <484257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484257
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

FreeCAD does not render any 3D spaces, instead either showing the background image or white

Which are referenced here:
https://github.com/coin3d/coin/issues/548

### Steps to reproduce

I am using  unstable, with nvidia drivers, on Hyprland.

### Expected behaviour

Show 3d

### Screenshots

https://github.com/user-attachments/assets/85851e0f-8e7b-41a5-9334-a4561d02e74c

### Relevant log output
```console
[nix-shell:~/tmp/TestFusion/drive_c/Program Files/Autodesk/webdeploy/production/2b84ec48843dc39cc73fec4274fad44f45968ec2/Autodesk Identity Manager]$ freecad
FreeCAD 1.0.2, Libs: 1.0.2RUnknown
(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

(qt.qpa.services) Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.freecad.FreeCAD'")
Coin warning in cc_glglue_instance(): Error when setting up the GL context. This can happen if there is no current context, or if the context has been set up incorrectly.
libEGL warning: pci id for fd 65: 10de:2204, driver (null)

pci id for fd 66: 10de:2204, driver (null)
pci id for fd 67: 10de:2204, driver (null)
libEGL warning: egl: failed to create dri2 screen
pci id for fd 66: 10de:2204, driver (null)
pci id for fd 67: 10de:2204, driver (null)
libEGL warning: egl: failed to create dri2 screen
Coin warning in SoGLPolygonOffsetElement::updategl(): OpenGL driver doesn't support z-buffer offsetting
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
Coin error in SoGLDisplayList::SoGLDisplayList(): Could not reserve 1 displaylist. Expect flawed rendering.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

FreeCAD: 1.0.2

### Notify maintainers

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484257
