From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: All applications can't work with EGL since some update
Date: Sun, 24 Aug 2025 10:50:17 +0000
Message-ID: <436438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436438
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I decided to update nixpkgs to latest, and on my system this lead to:
- Niri compositor can't find EGL extensions (`error binding wl-display in EGL: EglExtensionNotSupported(["EGL_WL_bind_wayland_display"])`)
- WezTerm can't open due to EGL error (`failed to load libEGL.so.1` or `failed to get display: SUCCESS`)
- Firefox can't find EGL too (leads to errors about multi-GPU or `failed to get display` too)

### Steps to reproduce

- Use nixpkgs snapshot since July 26th for NixOS build
- Try to open EGL applications

### Expected behaviour

All applications that depend on EGL should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- I have multi-GPU setup (AMD Radeon RX 5700 XT + Intel ARC A380)
- I'm using Wayland and Niri as a compositor (the same version of Niri is used in different system builds)
- I analyzed at what day breaking change was made:
  - Nixpkgs snapshot of Jule 25 (I used c687b753ee1f6c18b53fe5302cdcbba085049498 snapshot) works fine
  - Nixpkgs snapshot of Jule 26 (I used 46976b51b3f361529724049857ae31012f8b93e1 snapshot) doesn't work as expected
- There is already one related issue, but it is limited with one EGL-dependent package: #435453

### System metadata

This is nix-info made on Jule 25 snapshot (no bug is seen).
Linux kernel can be from later NixOS builds as I switched them on the fly for more reliable results.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250725.c687b75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/55qd0d5sikp8v3kg8psv9806si1l57h9-source`

### Notify maintainers
@K900 @vcunat 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436438
