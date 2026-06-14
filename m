From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: rendering issues
Date: Sun, 14 Jun 2026 16:00:31 +0000
Message-ID: <531703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531703
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

https://github.com/user-attachments/assets/3b77c47c-6f4c-4125-a848-57b96e39defe

Rendering is "interlaced/shredded" with screen noise or static.

### Steps to reproduce

Open qutebrowser

### Expected behaviour

For qutebrowser to open correctly

### Screenshots

_No response_

### Relevant log output
```console
~
❯ qutebrowser -T
18:52:39 WARNING: Disabling GBM support to avoid issues with AMD GPUs on Wayland with Qt 6.11.0
18:52:41 WARNING: QTWEBENGINE_FORCE_USE_GBM environment variable is set and it is for debugging purposes only.
18:52:41 WARNING: GBM support is force disabled.
18:52:41 WARNING: GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
libva error: /run/opengl-driver/lib/dri/nouveau_drv_video.so init failed
```
### Additional context

`QTWEBENGINE_FORCE_USE_GBM="1" qutebrowser` seems to be working

Possibly related: https://github.com/qutebrowser/qutebrowser/issues/8535

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`
```
❯ lspci -k | grep -A3 -E "VGA|3D"
01:00.0 VGA compatible controller: NVIDIA Corporation TU117M [GeForce GTX 1650 Mobile / Max-Q] (rev a1)
        DeviceName: NVIDIA Graphics Device
        Subsystem: Hewlett-Packard Company Device 88eb
        Kernel driver in use: nouveau
--
06:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Cezanne [Radeon Vega Series / Radeon Vega Mobile Series] (rev c6)
        DeviceName:  Onboard IGD
        Subsystem: Hewlett-Packard Company Device 88eb
        Kernel driver in use: amdgpu
```
### Notify maintainers

@rnhmjoj
@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531703
