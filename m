From: "coder0x6675" <coder0x6675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vital: OpenGL UI issue on NixOS, wayland, amdgpu on x86_64-linux
Date: Fri, 03 Apr 2026 11:40:56 +0000
Message-ID: <506284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506284
X-GitHub-Login: coder0x6675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The Vital UI is blacked out. Hovering/clicking with the mouse where the supposed buttons should be shows a tool tip, where the text characters are replaced with white rectangles. The issue occurs both when Vital is launched standalone as well as inside of a DAW (tested in Bitwig).

### Steps to reproduce

Install Vital from nixpkgs:
``` nix
environment.systemPackages = with pkgs; [
  vital
];
```
Make sure OpenGL is enabled:
``` nix
hardware.graphics = {
  enable = true;
  enable32Bit = true;
};
```
Start Vital from the terminal:
``` bash
Vital
```
### Expected behaviour

The UI should be shown and work properly.

### Screenshots

Apologies for the large resolution in these screenshots.

Vital starting in standalone mode, showing a blacked out UI with strange tooltips:

https://github.com/user-attachments/assets/1ea5a3be-36a6-4144-93f4-c5699f3fe56a

Vital started in Bitwig, the same issue:

https://github.com/user-attachments/assets/314196bb-5945-443c-ab4a-5f01ca8cf749

Vital started in standalone mode using NixGL makes it work properly:

https://github.com/user-attachments/assets/8f1138e1-2c48-42e4-aa30-a60a3811ac12

Vital started in Bitwig using NixGL makes it work properly:

https://github.com/user-attachments/assets/ed585627-7e02-4017-88f3-d234276b1b7a

### Relevant log output
```console

```
### Additional context

Running Vital via NixGL solves the issue, suggestion the issue might be Vital not recognizing the opengl driver properly.
``` bash
nix run --impure github:nix-community/nixGL -- Vital
```
I've tried fixing the issue with `steam-run` and `nix-ld` as well, but neither of them work.

### System metadata
``` bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`
```
Using amdgpu, NixOS, Wayland, Hyprland.
``` bash
❯ glxinfo -B                               
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: AMD (0x1002)
    Device: AMD Radeon RX 9070 XT (radeonsi, gfx1201, ACO, DRM 3.64, 6.18.13-zen1) (0x7550)
    Version: 26.0.3
    Accelerated: yes
    Video memory: 16384MB
    Unified memory: no
    Preferred profile: core (0x1)
    Max core profile version: 4.6
    Max compat profile version: 4.6
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
Memory info (GL_ATI_meminfo):
    VBO free memory - total: 14821 MB, largest block: 14821 MB
    VBO free aux. memory - total: 31837 MB, largest block: 31837 MB
    Texture free memory - total: 14821 MB, largest block: 14821 MB
    Texture free aux. memory - total: 31837 MB, largest block: 31837 MB
    Renderbuffer free memory - total: 14821 MB, largest block: 14821 MB
    Renderbuffer free aux. memory - total: 31837 MB, largest block: 31837 MB
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 16384 MB
    Total available memory: 48352 MB
    Currently available dedicated video memory: 14821 MB
OpenGL vendor string: AMD
OpenGL renderer string: AMD Radeon RX 9070 XT (radeonsi, gfx1201, ACO, DRM 3.64, 6.18.13-zen1)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 26.0.3
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.6 (Compatibility Profile) Mesa 26.0.3
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.2 Mesa 26.0.3
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```
### Notify maintainers

@PowerUser64 @l1npengtul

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506284
