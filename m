From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: blank 3D viewport on Wayland (NVIDIA)
Date: Mon, 09 Mar 2026 19:00:38 +0000
Message-ID: <498311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498311
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

When launching bambu-studio on a Wayland environment (Hyprland) with an NVIDIA RTX 3060 GPU, the application opens, but the 3D viewport/render area in the "Prepare" and "Preview" tabs is completely blank. The side menus and UI elements render correctly, but the build plate is invisible.

### Steps to reproduce

1. Run nix run nixpkgs#bambu-studio on a NixOS machine running Hyprland (Wayland) and an NVIDIA GPU (RTX 3060).
2. Open the application and look at the "Prepare" or "Preview" tab.
3. Observe that the 3D viewport area is completely empty/blank.

### Expected behaviour

The 3D build plate and models should render correctly natively

### Screenshots

_No response_

### Relevant log output

```console
[2026-03-09 21:55:13.280521] [0x00007fcd1c4a69c0] [trace]   Initializing StaticPrintConfigs

(bambu-studio:82539): Gtk-WARNING **: 21:55:13.966: Theme parsing error: gtk.css:1048:16: 'border-spacing' is not a valid property name

(bambu-studio:82539): Gtk-CRITICAL **: 21:55:15.671: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:82539): Gtk-CRITICAL **: 21:55:15.675: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:82539): Gtk-CRITICAL **: 21:55:15.675: gtk_window_resize: assertion 'width > 0' failed
1. lo    : 127.0.0.1
2. eno1  : 192.168.0.106
3. docker0: 172.17.0.1

Error: Failed to open Wayland display, fallback to X11. WAYLAND_DISPLAY='wayland-1' DISPLAY=':0'
1. lo    : 127.0.0.1
2. eno1  : 192.168.0.106
3. docker0: 172.17.0.1
4. tun2  : 10.33.0.2

free(): invalid size
zsh: IOT instruction (core dumped)  nix run nixpkgs#bambu-studio
```

### Additional context

Using the Flatpak version of Bambu Studio on the exact same system works perfectly, which suggests an issue with the Nixpkgs packaging regarding Wayland/OpenGL dependencies or environment variables for NVIDIA.
https://github.com/NixOS/nixpkgs/issues/498307

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

@dsluijk @zhaofengli 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498311
