From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: wrong scaling on KDE Plasma when NIXOS_OZONE_WL is set
Date: Sat, 06 Sep 2025 02:15:39 +0000
Message-ID: <440567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440567
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The UI is scaling at 4x (window.devicePixelRatio), while the scaling factor is 200% on my KDE Plasma wayland session.

### Steps to reproduce

1. Use KDE Plasma wayland
2. set environment variable `NIXOS_OZONE_WL=1`
3. `nix-shell -p joplin-desktop`

### Expected behaviour

The scaling factor should be 2x, which is the scaling of the wayland session.

### Screenshots

https://github.com/user-attachments/assets/1e43ec29-95d4-46ff-953a-28d0ea1d711d

### Relevant log output
```console
(joplin-desktop:15743): GLib-GIO-CRITICAL **: 10:19:34.564: g_settings_schema_source_lookup: assertion 'source != NULL' failed
```
When I change the scaling manually in the app using ctrl+-, it gives this output.

### Additional context

The problem is first introduced in #417048

### System metadata
```
tb% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250905.ab4e3b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/bn0lln6wkya8f1kk5wp139aq7q5glwc4-source`
```
### Notify maintainers

@fugidev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440567
