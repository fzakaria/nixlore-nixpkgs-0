From: "soup6020" <soup6020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: retroarch: vulkan video backend broken under wayland
Date: Tue, 26 Aug 2025 20:37:35 +0000
Message-ID: <437261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437261
X-GitHub-Login: soup6020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using the vulkan video driver on retroarch, extreme slowdowns and freezes may occur both within the menu and with a core loaded under certain wayland compositors (KDE and Hyprland confirmed). This does not occur using the gl driver. 

### Steps to reproduce

- Open retroarch on an affected compositor
- Switch to the settings tab
- Find the "Drivers" section and change "Video" to "vulkan" and restart the application
- Load a core and content (I used bsnes)
- Attempt to play the content, or open the quick menu

Alternatively, set `video_driver=vulkan` in ~/.config/retroarch/retroarch.cfg and skip to step 4.

### Expected behaviour

Core should function as normal

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Upstream is aware of the issue, and it has been [patched in master](https://github.com/libretro/RetroArch/pull/18161). There has not been a new release with this change yet. The current commit used in nixpkgs is too old to have this change. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`

### Notify maintainers

@matthewbauer @kolbycrouch @aanderse @edwtjo @hrdinka @thiagokokada @aanderse @edwtjo @hrdinka @thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437261
